// Windows SDK workaround for Flutter's browser-test asset handler.
// Supplies the installed SDK's CanvasKit files through CDP; never edits the app or SDK.
import fs from 'node:fs';
import path from 'node:path';
const port=process.argv[2], sdk=process.argv[3];
const targets=await (await fetch('http://localhost:'+port+'/json/list')).json();
const target=targets.find(t=>t.title==='Flutter Test Browser Host');
if(!target) throw new Error('Audit test browser not found');
const ws=new WebSocket(target.webSocketDebuggerUrl);
await new Promise(r=>ws.addEventListener('open',r,{once:true}));
let id=0; const pending=new Map();
function send(method,params={}) {return new Promise(resolve=>{const i=++id;pending.set(i,resolve);ws.send(JSON.stringify({id:i,method,params}));});}
ws.addEventListener('message',async event=>{
 const data=JSON.parse(event.data);
 if(data.id) {pending.get(data.id)?.(data);pending.delete(data.id);return;}
 if(data.method==='Runtime.consoleAPICalled' && process.argv[4]) {
   fs.appendFileSync(process.argv[4],data.params.args.map(a=>a.value??a.description??'').join(' ')+'\n');
 }
 if(data.method!=='Fetch.requestPaused')return;
 const p=data.params;
 const relative=new URL(p.request.url).pathname.split('/canvaskit/')[1];
 if(!relative || relative.includes('..')) {await send('Fetch.continueRequest',{requestId:p.requestId});return;}
 const file=path.join(sdk,'bin/cache/flutter_web_sdk/canvaskit',relative);
 if(!fs.existsSync(file)) {await send('Fetch.continueRequest',{requestId:p.requestId});return;}
 await send('Fetch.fulfillRequest',{
   requestId:p.requestId,responseCode:200,
   responseHeaders:[{name:'Content-Type',value:file.endsWith('.wasm')?'application/wasm':'text/javascript'},{name:'Access-Control-Allow-Origin',value:'*'}],
   body:fs.readFileSync(file).toString('base64'),
 });
 console.log('Served SDK CanvasKit '+relative);
});
await send('Fetch.enable',{patterns:[{urlPattern:'*canvaskit/*',requestStage:'Request'}]});
await send('Runtime.enable');
await send('Runtime.evaluate',{expression:"document.querySelector('iframe')?.contentWindow.location.reload()"});
console.log('CanvasKit bridge active for audit browser only');
await new Promise(resolve=>ws.addEventListener('close',resolve));
