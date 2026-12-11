import fs from 'node:fs';
const port=process.argv[2];
const targets=await (await fetch('http://localhost:'+port+'/json/list')).json();
const target=targets.find(t=>t.title==='Flutter Test Browser Host')??targets.find(t=>t.type==='page'&&t.url.startsWith('http://localhost'));
if(!target) throw new Error('No audit browser target');
const ws=new WebSocket(target.webSocketDebuggerUrl);
await new Promise(r=>ws.addEventListener('open',r,{once:true}));
let id=0;
const messages=[];
const pending=new Map();
ws.addEventListener('message',event=>{
 const data=JSON.parse(event.data);
 if(data.id) {pending.get(data.id)?.(data);pending.delete(data.id);}
 else if(data.method==='Runtime.exceptionThrown') console.log((data.params.exceptionDetails.exception?.description??data.params.exceptionDetails.text).slice(0,1200));
 else if(data.method==='Runtime.consoleAPICalled') messages.push(data.params.args.map(a=>a.value??a.description??'').join(' '));
});
function send(method,params={}) {return new Promise(resolve=>{const i=++id;pending.set(i,resolve);ws.send(JSON.stringify({id:i,method,params}));});}
await send('Runtime.enable');
const result=await send('Runtime.evaluate',{expression:"JSON.stringify({text:document.body.innerText,iframes:[...document.querySelectorAll('iframe')].map(x=>({src:x.src,text:x.contentDocument?.body?.innerText?.slice(0,600),scripts:[...(x.contentDocument?.scripts??[])].map(s=>s.src).filter(s=>s.includes('firebase')),resources:x.contentWindow?.performance.getEntriesByType('resource').slice(-5).map(r=>({url:r.name,duration:r.duration}))}))})",returnByValue:true});
console.log(result.result?.result?.value);
if(process.argv[3]) {
 const shot=await send('Page.captureScreenshot',{format:'png'});
 if(shot.result?.data) fs.writeFileSync(process.argv[3],Buffer.from(shot.result.data,'base64'));
}
await new Promise(r=>setTimeout(r,5000));
if(process.argv[3]) fs.writeFileSync(process.argv[3]+'.console.txt',messages.join('\n'));
console.log('Console messages captured: '+messages.length);
ws.close();
