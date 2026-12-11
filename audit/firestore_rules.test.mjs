import test from 'node:test';
import assert from 'node:assert/strict';

// Local emulator only. Tokens live only in memory and are never logged.
const project='demo-soccerflow-audit';
const firestorePort=process.env.AUDIT_FIRESTORE_PORT??'8080';
const authPort=process.env.AUDIT_AUTH_PORT??'9099';
if(!['8080','8081'].includes(firestorePort)||!['9099','9098'].includes(authPort)) throw Error('Only local audit emulator ports allowed');
const base='http://127.0.0.1:'+firestorePort+'/v1/projects/'+project+'/databases/(default)/documents/';
let user;
async function request(path, method='GET', fields, admin=false) {
 return fetch(base+path, {
   method,
   headers:{'Content-Type':'application/json',Authorization:'Bearer '+(admin?'owner':user.idToken)},
   ...(fields?{body:JSON.stringify({fields})}:{}),
 });
}
test.before(async()=>{
 const response=await fetch('http://127.0.0.1:'+authPort+'/identitytoolkit.googleapis.com/v1/accounts:signUp?key=demo-api-key',{
   method:'POST',headers:{'Content-Type':'application/json'},
   body:JSON.stringify({email:'rules-'+Date.now()+'@example.test',password:'AuditTest123!',returnSecureToken:true}),
 });
 user=await response.json();
 assert.ok(user.localId,'Auth emulator creates test user');
});
test('new user can read own missing profile before Create User Document',async()=>{
 const r=await request('users/'+user.localId);
 assert.equal(r.status,404,'Missing own profile must be readable as not found, not permission denied');
});
test('owner can create and read profile with matching UID',async()=>{
 let r=await request('users/'+user.localId,'PATCH',{
  uid:{stringValue:user.localId},email:{stringValue:user.email},
  display_name:{stringValue:'Prueba local'},phone_number:{stringValue:'88888888'},
 });
 assert.equal(r.status,200);
 r=await request('users/'+user.localId);assert.equal(r.status,200);
});
test('user cannot promote own role to admin',async()=>{
 const r=await request('users/'+user.localId+'?updateMask.fieldPaths=rol','PATCH',{rol:{stringValue:'admin'}});
 assert.equal(r.status,403,'Profile permissions must protect privileged fields');
});

test('account creation can initialize jugador once without granting role escalation',async()=>{
 await request('users/'+user.localId,'PATCH',{uid:{stringValue:user.localId},display_name:{stringValue:'Prueba local'},phone_number:{stringValue:'88888888'}},true);
 let r=await request('users/'+user.localId+'?updateMask.fieldPaths=rol','PATCH',{rol:{stringValue:'jugador'}});
 assert.equal(r.status,200,'FlutterFlow Create Account retains this native initialization');
 r=await request('users/'+user.localId+'?updateMask.fieldPaths=rol','PATCH',{rol:{stringValue:'admin'}});
 assert.equal(r.status,403,'Initialization must never allow promotion to admin');
});

test('user can complete own name and phone without changing identity',async()=>{
 const r=await request('users/'+user.localId+'?updateMask.fieldPaths=display_name&updateMask.fieldPaths=phone_number','PATCH',{
  display_name:{stringValue:'Perfil completo local'},phone_number:{stringValue:'89999999'},
 });
 assert.equal(r.status,200);
});
test('cannot read another user private profile',async()=>{
 await request('users/other-test-user','PATCH',{uid:{stringValue:'other-test-user'},display_name:{stringValue:'Private'}},true);
 assert.equal((await request('users/other-test-user')).status,403);
});
test('owner can update same team document',async()=>{
 const path='equipos/'+user.localId;
 let r=await request(path,'PATCH',{ownerId:{stringValue:user.localId},nombre:{stringValue:'Equipo local'},cantidadMiembros:{integerValue:'12'}});
 assert.equal(r.status,200);
 r=await request(path+'?updateMask.fieldPaths=nombre','PATCH',{nombre:{stringValue:'Equipo editado'}});
 assert.equal(r.status,200,'Owner update is part of the existing edit flow');
});
test('regular user cannot create official matches',async()=>{
 // Remove the test role with admin bypass so this case is independent of the escalation defect.
 await request('users/'+user.localId,'PATCH',{uid:{stringValue:user.localId},rol:{stringValue:'user'}},true);
 const r=await request('partidos/rules-test-'+user.localId,'PATCH',{estado:{stringValue:'finalizado'}});
 assert.equal(r.status,403);
});
test('regular user cannot delete gallery images',async()=>{
 const path='galeria/rules-test-'+user.localId;
 await request(path,'PATCH',{titulo:{stringValue:'Solo emulador'}},true);
 assert.equal((await request(path,'DELETE')).status,403);
});
test('reservation writes remain blocked while exclusivity is unimplemented',async()=>{
 const r=await request('reservas/rules-test-'+user.localId,'PATCH',{userId:{stringValue:user.localId}});
 assert.equal(r.status,403);
});
