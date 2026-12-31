// Biblioteki Luau i zaślepki Robloxa potrzebne grze poza Studiem.
import {performance} from 'node:perf_hooks'
export class MR{constructor(a){this.a=a}}
export function T(){this.ΩA=[];this.ΩH=null;this.ΩM=null}
T.prototype=Object.create(null)
const czyT=o=>o instanceof T
export const one=r=>r instanceof MR?r.a[0]:r
export const mu=r=>r instanceof MR?r.a:r===undefined?[]:[r]
export const tr=x=>x!==undefined&&x!==false&&x!==null
export class LuaBlad extends Error{constructor(v){super(typeof v==='string'?v:'(tabela)');this.v=v}}
export const typ=x=>x===undefined||x===null?'nil':typeof x==='number'?'number':typeof x==='string'?'string':typeof x==='boolean'?'boolean':typeof x==='function'?'function':x instanceof T?'table':x instanceof Buf?'buffer':'userdata'
function zleL(x){if(typeof x==='string'&&x.trim()!==''&&!isNaN(+x))return +x;throw new Error(`działanie na wartości: ${typ(x)}${typeof x==='string'?' "'+x+'"':''}`)}
export const num=x=>typeof x==='number'?x:zleL(x)
export function ts(x){
  if(typeof x==='string')return x
  if(typeof x==='number'){if(x===Infinity)return 'inf';if(x===-Infinity)return '-inf';if(x!==x)return 'nan';if(Object.is(x,-0))return '-0';return String(x)}
  if(x===undefined||x===null)return 'nil';if(typeof x==='boolean')return String(x)
  if(typeof x==='function')return 'function: 0x'+id(x);if(x instanceof T)return 'table: 0x'+id(x)
  return x.$ts?x.$ts():String(x.Name??'userdata')
}
const IDY=new WeakMap();let ido=4096;const id=x=>{if(!IDY.has(x))IDY.set(x,ido++);return IDY.get(x).toString(16)}
export const cs=x=>typeof x==='string'?x:typeof x==='number'?ts(x):(()=>{throw new Error(`łączenie napisu z wartością: ${typ(x)}`)})()
export function gi(o,k){
  if(typeof k==='number'){
    if(o instanceof T){const a=o.ΩA;if(k>0&&k<=a.length&&(k|0)===k)return a[k-1];const v=o.ΩH===null?undefined:o.ΩH.get(k);return v===undefined&&o.ΩM&&tr(o.ΩM.__index)?(typeof o.ΩM.__index==='function'?one(o.ΩM.__index(o,k)):gi(o.ΩM.__index,k)):v}
  }else if(typeof k==='string')return o[k]
  else if(o instanceof T)return k===undefined||o.ΩH===null?undefined:o.ΩH.get(k)
  if(o===undefined||o===null)throw new Error(`czytanie [${ts(k)}] z nil`)
  if(o instanceof T)return undefined
  return o[k]
}
export function si(o,k,v){
  if(typeof k==='string'){o[k]=v;return}
  if(!(o instanceof T))throw new Error(`zapis [${ts(k)}] do ${typ(o)}`)
  if(o.ΩZ)throw new Error('zapis do zamrożonej tabeli')
  if(typeof k==='number'){
    const a=o.ΩA,n=a.length
    if((k|0)===k&&k>0){
      if(k<=n){a[k-1]=v;if(v===undefined&&k===n){a.pop();while(a.length&&a[a.length-1]===undefined)a.pop()}return}
      if(k===n+1){if(v===undefined){if(o.ΩH)o.ΩH.delete(k);return}a.push(v);if(o.ΩH&&o.ΩH.size){o.ΩH.delete(k);let q=k+1;while(o.ΩH.has(q)){a.push(o.ΩH.get(q));o.ΩH.delete(q);q++}}return}
    }
    if(k!==k)throw new Error('klucz NaN')
  }else if(k===undefined||k===null)throw new Error('zapis pod kluczem nil')
  if(v===undefined){if(o.ΩH)o.ΩH.delete(k);return}
  if(o.ΩH===null)o.ΩH=new Map();o.ΩH.set(k,v)
}
export function mt(a){while(a.length&&a[a.length-1]===undefined)a.pop();const t=new T();t.ΩA=a;return t}
export const mod=(a,b)=>{const r=a%b;return r!==0&&(r<0)!==(b<0)?r+b:r}
const por=(a,b)=>{throw new Error(`porównanie ${typ(a)} z ${typ(b)}`)}
export const lt=(a,b)=>typeof a===typeof b&&(typeof a==='number'||typeof a==='string')?a<b:por(a,b)
export const le=(a,b)=>typeof a===typeof b&&(typeof a==='number'||typeof a==='string')?a<=b:por(a,b)
export const dl=x=>typeof x==='string'?x.length:x instanceof T?x.ΩA.length:(()=>{throw new Error('długość wartości: '+typ(x))})()
const WEW=new Set(['ΩA','ΩH','ΩM','ΩZ'])
const klucze=o=>Object.keys(o).filter(k=>!WEW.has(k))
class ItT{
  constructor(t){this.t=t;this.i=0;this.f=0;this.k=undefined;this.v=undefined}
  dalej(){
    const t=this.t
    if(this.f===0){const a=t.ΩA;while(this.i<a.length){const v=a[this.i++];if(v!==undefined){this.k=this.i;this.v=v;return true}}this.f=1;this.l=klucze(t);this.i=0}
    if(this.f===1){while(this.i<this.l.length){const k=this.l[this.i++],v=t[k];if(v!==undefined){this.k=k;this.v=v;return true}}if(t.ΩH===null)return false;this.f=2;this.l=t.ΩH.entries()}
    for(;;){const n=this.l.next();if(n.done)return false;if(n.value[1]!==undefined){this.k=n.value[0];this.v=n.value[1];return true}}
  }
}
class ItF{constructor(f,s,c){this.f=f;this.s=s;this.c=c;this.r=null}dalej(){const r=mu(this.f(this.s,this.c));this.r=r;this.k=this.c=r[0];this.v=r[1];return this.k!==undefined}}
export function it(a,b,c){if(a instanceof T)return new ItT(a);if(a instanceof ItT)return a;if(typeof a==='function')return new ItF(a,b,c);throw new Error('pętla po wartości: '+typ(a))}
export function me(o,n,...a){if(typeof o==='string')return ST[n](o,...a);if(o===undefined)throw new Error(`:${n}() na nil`);return o[n](o,...a)}
// ---------- wzorce napisów ----------
function dopasuj(s,p,si_,anch){
  const L=s.length,P=p.length,cap=[]
  const kl=(c,k)=>{const x=k.toLowerCase();let r;const C=c.charCodeAt(0)
    switch(x){case 'a':r=/[A-Za-z]/.test(c);break;case 'd':r=C>=48&&C<=57;break;case 'l':r=/[a-z]/.test(c);break;case 'u':r=/[A-Z]/.test(c);break;case 's':r=/\s/.test(c);break;case 'w':r=/[A-Za-z0-9]/.test(c);break;case 'x':r=/[0-9A-Fa-f]/.test(c);break;case 'p':r=/[!-\/:-@\[-`{-~]/.test(c);break;case 'c':r=C<32||C===127;break;case 'g':r=C>32&&C<127;break;default:return k===c}
    return k!==x?!r:r}
  const kon=i=>{if(p[i]==='%')return i+2;if(p[i]==='['){let j=i+1;if(p[j]==='^')j++;do{if(p[j]==='%')j++;j++}while(p[j]!==']');return j+1}return i+1}
  const pas=(i,j,e)=>{if(i>=L)return false;const c=s[i];if(p[j]==='.')return true;if(p[j]==='%')return kl(c,p[j+1]);if(p[j]==='['){let q=j+1,neg=false;if(p[q]==='^'){neg=true;q++}let r=false;while(q<e-1){if(p[q]==='%'){if(kl(c,p[q+1]))r=true;q+=2}else if(p[q+1]==='-'&&q+2<e-1){if(p[q]<=c&&c<=p[q+2])r=true;q+=3}else{if(p[q]===c)r=true;q++}}return r!==neg}return p[j]===c}
  function m(i,j){
    for(;;){
      if(j>=P)return i
      if(p[j]==='('){if(p[j+1]===')'){cap.push({p:i+1});const r=m(i,j+2);if(r<0)cap.pop();return r}cap.push({s:i,e:-1});const r=m(i,j+1);if(r<0)cap.pop();return r}
      if(p[j]===')'){let q=cap.length-1;while(q>=0&&(cap[q].e!==-1||cap[q].p))q--;cap[q].e=i;const r=m(i,j+1);if(r<0)cap[q].e=-1;return r}
      if(p[j]==='$'&&j+1===P)return i===L?i:-1
      if(p[j]==='%'&&p[j+1]==='b'){const a=p[j+2],b=p[j+3];if(s[i]!==a)return -1;let g=1,q=i+1;while(q<L){if(s[q]===b){if(--g===0)break}else if(s[q]===a)g++;q++}if(q>=L)return -1;i=q+1;j+=4;continue}
      if(p[j]==='%'&&/\d/.test(p[j+1]||'')){const c=cap[+p[j+1]-1];const t=s.slice(c.s,c.e);if(s.startsWith(t,i)){i+=t.length;j+=2;continue}return -1}
      const e=kon(j),x=p[e]
      if(x==='?'){if(pas(i,j,e)){const r=m(i+1,e+1);if(r>=0)return r}j=e+1;continue}
      if(x==='*'||x==='+'){let n=0;while(pas(i+n,j,e))n++;const mi=x==='+'?1:0;while(n>=mi){const r=m(i+n,e+1);if(r>=0)return r;n--}return -1}
      if(x==='-'){for(;;){const r=m(i,e+1);if(r>=0)return r;if(pas(i,j,e))i++;else return -1}}
      if(!pas(i,j,e))return -1
      i++;j=e
    }
  }
  const j0=p[0]==='^'?1:0
  for(let i=si_;i<=L;i++){cap.length=0;const e=m(i,j0);if(e>=0)return {i,e,cap:cap.map(c=>c.p?c.p:s.slice(c.s,c.e))};if(j0)break}
  return null
}
const poz=(s,i,d)=>{i=i===undefined?d:i;return i<0?Math.max(s.length+i+1,1):i===0?1:i}
export const ST={
  sub:(s,i,j)=>{let a=i===undefined?1:i,b=j===undefined?-1:j;a=Math.trunc(a);b=Math.trunc(b);if(a<0)a=Math.max(s.length+a+1,1);else if(a===0)a=1;if(b<0)b=s.length+b+1;return a>b?'':s.slice(a-1,b)},
  upper:s=>s.toUpperCase(),lower:s=>s.toLowerCase(),len:s=>s.length,rep:(s,n,sep)=>n<=0?'':sep?Array(n).fill(s).join(sep):s.repeat(n),reverse:s=>[...s].reverse().join(''),
  byte:(s,i,j)=>{const a=poz(s,i,1),b=j===undefined?a:j<0?s.length+j+1:j;const r=[];for(let q=a;q<=b&&q<=s.length;q++)r.push(s.charCodeAt(q-1));return r.length===1?r[0]:new MR(r)},
  char:(...a)=>String.fromCharCode(...a),
  split:(s,q)=>mt(s.split(q===undefined?',':q)),
  find:(s,p,i,pl)=>{const a=poz(s,i,1)-1;if(tr(pl)){const r=s.indexOf(p,a);return r<0?undefined:new MR([r+1,r+p.length])}const m=dopasuj(s,p,a);return m?new MR([m.i+1,m.e,...m.cap]):undefined},
  match:(s,p,i)=>{const m=dopasuj(s,p,poz(s,i,1)-1);return !m?undefined:m.cap.length===1?m.cap[0]:m.cap.length?new MR(m.cap):s.slice(m.i,m.e)},
  gmatch:(s,p)=>{let i=0;return ()=>{if(i>s.length)return undefined;const m=dopasuj(s,p,i);if(!m)return undefined;i=m.e>m.i?m.e:m.e+1;return m.cap.length?new MR(m.cap.slice()):s.slice(m.i,m.e)}},
  gsub:(s,p,r,n)=>{let i=0,o='',k=0;const max=n===undefined?Infinity:n;while(k<max){const m=dopasuj(s,p,i);if(!m)break;k++;o+=s.slice(i,m.i);const c=s.slice(m.i,m.e),c1=m.cap.length?m.cap[0]:c;let v;if(typeof r==='string')v=r.replace(/%(.)/g,(_,q)=>q==='0'?c:/\d/.test(q)?String(q==='1'?c1:m.cap[+q-1]):q);else if(typeof r==='function')v=one(r(...(m.cap.length?m.cap:[c])));else v=gi(r,c1);o+=v===undefined||v===false?c:cs(v);if(m.e>m.i)i=m.e;else{o+=s[m.i]??'';i=m.e+1}if(i>s.length||p[0]==='^')break}return new MR([o+s.slice(i),k])},
  format:(f,...a)=>{let q=0;return f.replace(/%([-+ #0]*)(\d*)(?:\.(\d+))?([diouxXeEfgGcsq%*])/g,(_,fl,w,pr,t)=>{if(t==='%')return '%';let x=a[q++],o;switch(t){case 'd':case 'i':o=String(Math.trunc(num(x)));if(pr)o=o.padStart(+pr,'0');break;case 'u':o=String(Math.trunc(num(x)));break;case 'x':o=(num(x)>>>0).toString(16);break;case 'X':o=(num(x)>>>0).toString(16).toUpperCase();break;case 'o':o=num(x).toString(8);break;case 'f':o=num(x).toFixed(pr===undefined?6:+pr);break;case 'e':o=num(x).toExponential(pr===undefined?6:+pr);break;case 'g':o=String(+num(x).toPrecision(pr===undefined?6:+pr||1));break;case 'c':o=String.fromCharCode(x);break;case 'q':o=JSON.stringify(x);break;default:o=ts(x);if(pr!==undefined)o=o.slice(0,+pr)}
    if(fl.includes('+')&&typeof x==='number'&&x>=0&&t!=='s')o='+'+o;const W=+w||0;return fl.includes('-')?o.padEnd(W):fl.includes('0')&&t!=='s'?(o[0]==='-'?'-'+o.slice(1).padStart(W-1,'0'):o.padStart(W,'0')):o.padStart(W)})},
}
// ---------- bufory ----------
export class Buf{constructor(u){this.u=u;this.d=new DataView(u.buffer,u.byteOffset,u.byteLength)}}
const poza=()=>{throw new Error('bufor: poza zakresem')}
const b8=(b,o)=>{o=Math.trunc(o);const v=b.u[o];return v===undefined?poza():v}
const BU={
  create:n=>new Buf(new Uint8Array(n)),len:b=>b.u.length,
  readu8:b8,readi8:(b,o)=>b.d.getInt8(o),readu16:(b,o)=>b.d.getUint16(o,true),readi16:(b,o)=>b.d.getInt16(o,true),readu32:(b,o)=>b.d.getUint32(o,true),readi32:(b,o)=>b.d.getInt32(o,true),readf32:(b,o)=>b.d.getFloat32(o,true),readf64:(b,o)=>b.d.getFloat64(o,true),
  writeu8:(b,o,v)=>{o=Math.trunc(o);if(o<0||o>=b.u.length||o!==o)poza();b.u[o]=num(v)},writei8:(b,o,v)=>b.d.setInt8(o,num(v)),writeu16:(b,o,v)=>b.d.setUint16(o,num(v),true),writei16:(b,o,v)=>b.d.setInt16(o,num(v),true),writeu32:(b,o,v)=>b.d.setUint32(o,num(v),true),writei32:(b,o,v)=>b.d.setInt32(o,num(v),true),writef32:(b,o,v)=>b.d.setFloat32(o,num(v),true),writef64:(b,o,v)=>b.d.setFloat64(o,num(v),true),
  copy:(a,ao,b,bo,n)=>{ao=Math.trunc(ao);bo=bo===undefined?0:Math.trunc(bo);n=n===undefined?b.u.length-bo:Math.trunc(n);if(n<0||ao<0||bo<0||ao+n>a.u.length||bo+n>b.u.length)poza();if(a.u.buffer===b.u.buffer)a.u.copyWithin(ao,bo,bo+n);else a.u.set(b.u.subarray(bo,bo+n),ao)},
  fill:(b,o,v,n)=>{n=n===undefined?b.u.length-o:n;if(o<0||o+n>b.u.length)poza();b.u.fill(v,o,o+n)},
  tostring:b=>Buffer.from(b.u.buffer,b.u.byteOffset,b.u.length).toString('latin1'),fromstring:s=>new Buf(new Uint8Array(Buffer.from(s,'latin1'))),
  readstring:(b,o,n)=>Buffer.from(b.u.subarray(o,o+n)).toString('latin1'),writestring:(b,o,s)=>{b.u.set(Buffer.from(s,'latin1'),o)},
}
const jt=o=>{const t=new T();for(const k in o)t[k]=o[k];return t}
// ---------- los ----------
export let ZIARNO={v:12345}
class Los{constructor(s){this.s=(s===undefined?(ZIARNO.v=(ZIARNO.v*1103515245+12345)>>>0):Math.floor(s)*2654435761>>>0)||1}
  n(){let t=this.s=(this.s+0x6D2B79F5)>>>0;t=Math.imul(t^t>>>15,t|1);t^=t+Math.imul(t^t>>>7,t|61);return ((t^t>>>14)>>>0)/4294967296}}
Los.prototype.NextNumber=(o,a,b)=>a===undefined?o.n():a+(b-a)*o.n()
Los.prototype.NextInteger=(o,a,b)=>{if(b<a)throw new Error(`NextInteger(${a}, ${b}): zły zakres`);return a+Math.floor(o.n()*(b-a+1))}
Los.prototype.Clone=o=>{const q=new Los(1);q.s=o.s;return q}
Los.prototype.Shuffle=(o,t)=>{const a=t.ΩA;for(let i=a.length-1;i>0;i--){const j=Math.floor(o.n()*(i+1));[a[i],a[j]]=[a[j],a[i]]}}
// wektory i układy współrzędnych: tyle, ile trzeba do modeli
export class V3{constructor(x,y,z){this.X=x;this.Y=y;this.Z=z}get x(){return this.X}get y(){return this.Y}get z(){return this.Z}get Magnitude(){return Math.hypot(this.X,this.Y,this.Z||0)}get Unit(){const m=this.Magnitude;return new V3(this.X/m,this.Y/m,this.Z/m)}$ts(){return [this.X,this.Y,this.Z].filter(q=>q!==undefined).join(', ')}}
V3.prototype.Dot=(a,b)=>a.X*b.X+a.Y*b.Y+a.Z*b.Z
V3.prototype.Cross=(a,b)=>new V3(a.Y*b.Z-a.Z*b.Y,a.Z*b.X-a.X*b.Z,a.X*b.Y-a.Y*b.X)
const wek=(X=0,Y=0,Z)=>new V3(X,Y,Z)
export class CF{constructor(p,r){this.p=p;this.r=r}
  get Position(){return new V3(...this.p)}get X(){return this.p[0]}get Y(){return this.p[1]}get Z(){return this.p[2]}
  get RightVector(){const r=this.r;return new V3(r[0],r[3],r[6])}get UpVector(){const r=this.r;return new V3(r[1],r[4],r[7])}get LookVector(){const r=this.r;return new V3(-r[2],-r[5],-r[8])}get XVector(){return this.RightVector}get YVector(){return this.UpVector}get ZVector(){const r=this.r;return new V3(r[2],r[5],r[8])}get Rotation(){return new CF([0,0,0],this.r)}}
const obr=(r,x,y,z)=>[r[0]*x+r[1]*y+r[2]*z,r[3]*x+r[4]*y+r[5]*z,r[6]*x+r[7]*y+r[8]*z]
const zl=(a,b)=>{const o=[];for(let i=0;i<3;i++)for(let j=0;j<3;j++)o.push(a[i*3]*b[j]+a[i*3+1]*b[3+j]+a[i*3+2]*b[6+j]);return o}
const tra=r=>[r[0],r[3],r[6],r[1],r[4],r[7],r[2],r[5],r[8]],JED=[1,0,0,0,1,0,0,0,1]
CF.prototype.Inverse=c=>{const r=tra(c.r);return new CF(obr(r,-c.p[0],-c.p[1],-c.p[2]),r)}
CF.prototype.PointToObjectSpace=(c,v)=>new V3(...obr(tra(c.r),v.X-c.p[0],v.Y-c.p[1],v.Z-c.p[2]))
CF.prototype.PointToWorldSpace=(c,v)=>razy(c,v)
CF.prototype.VectorToWorldSpace=(c,v)=>new V3(...obr(c.r,v.X,v.Y,v.Z))
CF.prototype.VectorToObjectSpace=(c,v)=>new V3(...obr(tra(c.r),v.X,v.Y,v.Z))
CF.prototype.GetComponents=c=>new MR([...c.p,...c.r]);CF.prototype.components=CF.prototype.GetComponents
const razy=(c,v)=>{const q=obr(c.r,v.X,v.Y,v.Z);return new V3(q[0]+c.p[0],q[1]+c.p[1],q[2]+c.p[2])}
const osK=(x,y,z,a)=>{const m=Math.hypot(x,y,z);x/=m;y/=m;z/=m;const c=Math.cos(a),s=Math.sin(a),t=1-c;return [t*x*x+c,t*x*y-s*z,t*x*z+s*y,t*x*y+s*z,t*y*y+c,t*y*z-s*x,t*x*z-s*y,t*y*z+s*x,t*z*z+c]}
const Kat=(a,b,c)=>new CF([0,0,0],zl(zl(osK(1,0,0,a),osK(0,1,0,b)),osK(0,0,1,c)))
CF.prototype.Lerp=(a,b,t)=>{ // obrót wokół jednej osi, jak w Robloxie
  const d=zl(tra(a.r),b.r),c=Math.max(-1,Math.min(1,(d[0]+d[4]+d[8]-1)/2)),k=Math.acos(c),p=a.p.map((v,i)=>v+(b.p[i]-v)*t);let x=d[7]-d[5],y=d[2]-d[6],z=d[3]-d[1]
  return new CF(p,k<1e-6||Math.hypot(x,y,z)<1e-9?(t<1?a.r:b.r):zl(a.r,osK(x,y,z,k*t)))}
V3.prototype.Lerp=(a,b,t)=>new V3(a.X+(b.X-a.X)*t,a.Y+(b.Y-a.Y)*t,a.Z+(b.Z-a.Z)*t)
const CFR={new:(x=0,y=0,z=0,...r)=>x instanceof V3?new CF([x.X,x.Y,x.Z],JED):new CF([x,y,z],r.length===9?r:JED),Angles:Kat,fromEulerAnglesXYZ:Kat,fromAxisAngle:(v,a)=>new CF([0,0,0],osK(v.X,v.Y,v.Z,a)),identity:new CF([0,0,0],JED)}
export function wekD(a,b,o){
  if(typeof a==='number'&&typeof b==='number')return o==='+'?a+b:o==='-'?a-b:o==='*'?a*b:a/b
  if(a instanceof CF){if(o==='*')return b instanceof CF?new CF((q=>[q.X,q.Y,q.Z])(razy(a,b.Position)),zl(a.r,b.r)):razy(a,b);const s=o==='+'?1:-1;return new CF([a.p[0]+s*b.X,a.p[1]+s*b.Y,a.p[2]+s*b.Z],a.r)}
  if(a instanceof V3||b instanceof V3){const f=o==='+'?(x,y)=>x+y:o==='-'?(x,y)=>x-y:o==='*'?(x,y)=>x*y:(x,y)=>x/y;const g=(q,k)=>typeof q==='number'?q:q[k];return new V3(f(g(a,'X'),g(b,'X')),f(g(a,'Y'),g(b,'Y')),f(g(a,'Z'),g(b,'Z')))}
  return wekD(num(a),num(b),o)
}
// zaślepka: na wszystko odpowiada i nic nie robi
export function nic(nazwa='nic',dod={}){
  const f=function(){return undefined}
  return new Proxy(f,{get:(t,k)=>{if(k in dod)return dod[k];if(typeof k==='symbol')return undefined;if(k==='$ts')return ()=>nazwa;if(k==='Name')return nazwa;if(k==='Connect'||k==='Once')return ()=>nic();if(k==='Magnitude'||k==='X'||k==='Y'||k==='AbsolutePosition'&&0)return 0;return dod[k]=nic(nazwa+'.'+String(k))},set:(t,k,v)=>{dod[k]=v;return true},apply:()=>nic()})
}
export const RT={T,MR,one,mu,num,tr,ts,cs,gi,si,mt,me,mod,lt,le,dl,it,ST,wek:wekD}
const tabl={
  insert:(t,a,b)=>{if(!(t instanceof T))throw new Error('table.insert do '+typ(t));if(b===undefined){if(a!==undefined)si(t,t.ΩA.length+1,a)}else t.ΩA.splice(a-1,0,b)},
  remove:(t,i)=>{const a=t.ΩA;if(i===undefined)i=a.length;if(i<1||i>a.length)return undefined;const v=a.splice(i-1,1)[0];while(a.length&&a[a.length-1]===undefined)a.pop();return v},
  concat:(t,s,i,j)=>{const a=t.ΩA.slice((i??1)-1,j);for(const x of a)if(typeof x!=='string'&&typeof x!=='number')throw new Error('table.concat: '+typ(x));return a.map(ts).join(s??'')},
  sort:(t,f)=>{t.ΩA.sort(f?(a,b)=>tr(one(f(a,b)))?-1:tr(one(f(b,a)))?1:0:(a,b)=>lt(a,b)?-1:lt(b,a)?1:0)},
  clear:t=>{t.ΩA.length=0;t.ΩH=null;for(const k of klucze(t))delete t[k]},
  clone:t=>{const q=new T();q.ΩA=t.ΩA.slice();q.ΩH=t.ΩH?new Map(t.ΩH):null;for(const k of klucze(t))q[k]=t[k];if(t.ΩM)G_.setmetatable(q,t.ΩM);return q},
  find:(t,v,i)=>{const r=t.ΩA.indexOf(v,(i??1)-1);return r<0?undefined:r+1},
  create:(n,v)=>{const t=new T();if(v!==undefined)t.ΩA=Array(n).fill(v);return t},
  unpack:(t,i,j)=>new MR(i===undefined&&j===undefined?t.ΩA.slice():Array.from({length:(j??t.ΩA.length)-(i??1)+1},(_,q)=>gi(t,(i??1)+q))),
  pack:(...a)=>{const t=mt(a.slice());t.n=a.length;return t},
  freeze:t=>{t.ΩZ=true;return t},isfrozen:t=>!!t.ΩZ,
  move:(a,f,e,t,b)=>{b=b??a;const l=[];for(let i=f;i<=e;i++)l.push(gi(a,i));l.forEach((v,i)=>si(b,t+i,v));return b},maxn:t=>t.ΩA.length,
}
const next_=(t,k)=>{const i=new ItT(t);if(k===undefined)return i.dalej()?new MR([i.k,i.v]):undefined;while(i.dalej())if(i.k===k)return i.dalej()?new MR([i.k,i.v]):undefined;return undefined}
export const G_={}
export function swiat(){ // nowy zestaw globali
  const M=Math
  Object.assign(G_,{
    math:{floor:M.floor,ceil:M.ceil,abs:M.abs,sin:M.sin,cos:M.cos,tan:M.tan,asin:M.asin,acos:M.acos,atan:M.atan,atan2:M.atan2,sqrt:M.sqrt,exp:M.exp,max:(a,...b)=>{let m=num(a);for(const x of b)if(num(x)>m)m=x;return m},min:(a,...b)=>{let m=num(a);for(const x of b)if(num(x)<m)m=x;return m},pow:M.pow,log:(x,b)=>b===undefined?M.log(x):M.log(x)/M.log(b),rad:x=>num(x)*M.PI/180,deg:x=>num(x)*180/M.PI,pi:M.PI,huge:Infinity,
      clamp:(x,a,b)=>{if(num(a)>num(b))throw new Error(`math.clamp: ${a} > ${b}`);return num(x)<a?a:x>b?b:x},sign:x=>M.sign(num(x)),round:x=>x<0?-M.round(-x):M.round(x),fmod:(a,b)=>a%b,modf:x=>new MR([M.trunc(x),x-M.trunc(x)]),random:(a,b)=>{const r=los0.n();return a===undefined?r:b===undefined?1+M.floor(r*a):a+M.floor(r*(b-a+1))},randomseed:()=>{},noise:(x,y,z)=>M.sin(x*2.3+(y||0)*1.7+(z||0))*.5},
    buffer:BU,string:ST,table:tabl,
    bit32:{band:(...a)=>a.reduce((x,y)=>x&y,-1)>>>0,bor:(...a)=>a.reduce((x,y)=>x|y,0)>>>0,bxor:(...a)=>a.reduce((x,y)=>x^y,0)>>>0,bnot:x=>~x>>>0,btest:(...a)=>a.reduce((x,y)=>x&y,-1)!==0,lshift:(x,n)=>n>31?0:x<<n>>>0,rshift:(x,n)=>n>31?0:x>>>n,arshift:(x,n)=>x>>n>>>0,extract:(x,f,w=1)=>x>>>f&(w>31?-1:(1<<w)-1),replace:(x,v,f,w=1)=>{const m=(1<<w)-1;return (x&~(m<<f)|(v&m)<<f)>>>0},byteswap:x=>((x&255)<<24|(x&65280)<<8|x>>>8&65280|x>>>24)>>>0},
    os:{clock:()=>performance.now()/1000,time:()=>M.floor(Date.now()/1000),date:()=>'2026-01-01'},tick:()=>Date.now()/1000,gcinfo:()=>0,time:()=>performance.now()/1000,
    type:typ,typeof:typ,tostring:ts,tonumber:(x,b)=>{if(b!==undefined){const v=parseInt(x,b);return isNaN(v)?undefined:v}if(typeof x==='number')return x;if(typeof x!=='string'||x.trim()==='')return undefined;const v=+x;return isNaN(v)?undefined:v},
    print:(...a)=>console.log(a.map(ts).join(' ')),warn:(...a)=>console.log('[warn]',a.map(ts).join(' ')),
    error:v=>{throw new LuaBlad(v)},assert:(v,m,...r)=>{if(!tr(v))throw new LuaBlad(m===undefined?'assertion failed!':m);return new MR([v,m,...r])},
    pcall:(f,...a)=>{try{return new MR([true,...mu(f(...a))])}catch(e){return new MR([false,e instanceof LuaBlad?e.v:e.message])}},
    xpcall:(f,h,...a)=>{try{return new MR([true,...mu(f(...a))])}catch(e){G_.OSTATNI=e;return new MR([false,...mu(h(e instanceof LuaBlad?e.v:e.message))])}},
    select:(n,...a)=>n==='#'?a.length:new MR(a.slice(n<0?a.length+n:n-1)),unpack:tabl.unpack,next:next_,pairs:t=>{if(!(t instanceof T))throw new Error('pairs('+typ(t)+')');return new ItT(t)},ipairs:t=>new MR([(q,i)=>{const v=gi(q,i+1);return v===undefined?undefined:new MR([i+1,v])},t,0]),
    rawget:gi,rawset:(t,k,v)=>{Object.defineProperty(t,k,{value:v,writable:true,enumerable:true,configurable:true});return t},rawequal:(a,b)=>a===b,rawlen:dl,
    setmetatable:(t,m)=>{t.ΩM=m;const ix=m.__index,ni=m.__newindex
      if(typeof ix==='function'||tr(ni)){Object.setPrototypeOf(t,new Proxy(T.prototype,{getPrototypeOf:()=>T.prototype,get:(_,k)=>typeof k==='symbol'?T.prototype[k]:typeof ix==='function'?one(ix(t,k)):tr(ix)?ix[k]:undefined,set:(_,k,v,r)=>{if(tr(ni)&&!WEW.has(k)){if(typeof ni==='function')ni(t,k,v);else ni[k]=v}else Object.defineProperty(r,k,{value:v,writable:true,enumerable:true,configurable:true});return true}}))}
      else if(tr(ix))Object.setPrototypeOf(t,ix);return t},getmetatable:t=>t.ΩM??undefined,
    debug:{traceback:m=>`${m===undefined?'':ts(m)}\n${(G_.OSTATNI||new Error()).stack}`,profilebegin:()=>{},profileend:()=>{},info:()=>'?'},
    coroutine:{wrap:()=>{throw new Error('coroutine: nieobsługiwane')},create:f=>({f}),resume:(c,...a)=>{c.m=1;return new MR([true,...mu(c.f(...a))])},status:c=>c.m?'dead':'suspended',yield:()=>undefined,running:()=>undefined},
    Random:{new:s=>new Los(s)},Vector2:{new:(a=0,b=0)=>wek(a,b),zero:wek(0,0),one:wek(1,1)},Vector3:{new:(a=0,b=0,c=0)=>wek(a,b,c),zero:wek(0,0,0)},Rect:{new:(a,b,c,d)=>({Min:wek(a,b),Max:wek(c,d),Width:c-a,Height:d-b})},
    UDim2:{fromOffset:wek,new:wek,fromScale:wek},UDim:{new:wek},Color3:{new:(R,G,B)=>({R,G,B}),fromRGB:(R,G,B)=>({R:R/255,G:G/255,B:B/255}),fromHex:()=>({})},CFrame:CFR,TweenInfo:{new:()=>({})},Content:{fromObject:x=>x},
    Enum:nic('Enum'),Instance:{new:k=>nic(k)},utf8:{char:(...a)=>Buffer.from(String.fromCodePoint(...a)).toString('latin1')},
    task:{wait:()=>0,spawn:(f,...a)=>{f(...a)},defer:(f,...a)=>{f(...a)},delay:()=>{},cancel:()=>{}},
  })
  G_._G=G_;return G_
}
const los0=new Los(7)
