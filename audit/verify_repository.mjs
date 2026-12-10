// Read-only secret/inventory scan; normalizes evidence text encoding only.
import fs from 'node:fs';
import {execFileSync} from 'node:child_process';
const files=[...new Set(execFileSync('git',['ls-files','-co','--exclude-standard'],{encoding:'utf8'}).trim().split('\n'))];
const findings=[]; let publicClientKeys=0;
const patterns=[
  ['private key',/-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----/],
  ['GitHub token',/(?:gh[pousr]_[a-zA-Z0-9]{25,}|github_pat_[a-zA-Z0-9_]{30,})/],
  ['service account',/"type"\s*:\s*"service_account"/],
  ['private key JSON',/"private_key"\s*:\s*"[^"\n]+/],
];
for(const file of files) {
  if(!fs.existsSync(file)||!fs.statSync(file).isFile())continue;
  const buffer=fs.readFileSync(file);
  if(buffer.length>10_000_000 || /\.(png|jpg|jpeg|gif|ttf|otf|ico|jar|pdf|zip)$/i.test(file))continue;
  let text=buffer[0]===255&&buffer[1]===254?buffer.subarray(2).toString('utf16le'):buffer.toString('utf8');
  if(file.startsWith('audit/evidence/') && file.endsWith('.txt') && buffer[0]===255&&buffer[1]===254) {
    try { fs.writeFileSync(file,text,'utf8'); } catch(error) { if(error.code!=='EBUSY')throw error; }
  }
  for(const [kind,regex] of patterns)if(regex.test(text))findings.push({file,kind});
  if(/AIza[0-9A-Za-z_-]{35}/.test(text))publicClientKeys++;
}
const manifest=JSON.parse(fs.readFileSync('.flutterflow/export_manifest.json','utf8'));
const missing=manifest.files.filter(f=>!fs.existsSync(f));
console.log(JSON.stringify({filesScanned:files.length,privateSecretFindings:findings,filesWithPublicFirebaseClientKeys:publicClientKeys,manifestProject:manifest.project,manifestFiles:manifest.files.length,missingManifestFiles:missing},null,2));
if(findings.length||missing.length)process.exitCode=1;
