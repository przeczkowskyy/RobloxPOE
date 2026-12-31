// Tłumacz Luau -> JavaScript: tyle języka, ile używa gra. Numery wierszy zostają te same, więc błąd wskazuje prawdziwe miejsce w pliku .luau.
const SLOWA=new Set('and break do else elseif end false for function if in local nil not or repeat return then true until while'.split(' '))
export function tokeny(s,plik){
  const t=[];let i=0,w=1;const n=s.length
  const blad=m=>{throw new Error(`${plik}:${w}: ${m}`)}
  const cyf=c=>c>='0'&&c<='9',lit=c=>c>='a'&&c<='z'||c>='A'&&c<='Z'||c==='_'
  function dlugi(){ // [==[ ... ]==]
    let j=i+1,k=0;while(s[j]==='='){j++;k++}
    if(s[j]!=='[')return null
    const kon=']'+'='.repeat(k)+']';let p=j+1;const e=s.indexOf(kon,p);if(e<0)blad('niezamknięty napis')
    if(s[p]==='\r')p++;if(s[p]==='\n')p++
    const v=s.slice(p,e);for(let q=i;q<e;q++)if(s[q]==='\n')w++
    i=e+kon.length;return v
  }
  function uciecz(){ // po ukośniku
    const c=s[i++];const M={n:'\n',t:'\t',r:'\r',a:'\x07',b:'\b',f:'\f',v:'\v','\\':'\\','"':'"',"'":"'",'`':'`','{':'{','}':'}'}
    if(c in M)return M[c]
    if(c==='\n'){w++;return '\n'}
    if(c==='x'){const h=s.slice(i,i+2);i+=2;return String.fromCharCode(parseInt(h,16))}
    if(c==='z'){while(/\s/.test(s[i])){if(s[i]==='\n')w++;i++}return ''}
    if(cyf(c)){let d=c;while(d.length<3&&cyf(s[i]))d+=s[i++];return String.fromCharCode(+d)}
    if(c==='u'){const e=s.indexOf('}',i);const v=Buffer.from(String.fromCodePoint(parseInt(s.slice(i+1,e),16)),'utf8').toString('latin1');i=e+1;return v}
    blad('zła ucieczka \\'+c)
  }
  while(i<n){
    const c=s[i]
    if(c==='\n'){w++;i++;continue}
    if(c===' '||c==='\t'||c==='\r'){i++;continue}
    if(c==='-'&&s[i+1]==='-'){
      i+=2;if(s[i]==='['){const z=i,zw=w;if(dlugi()!==null)continue;i=z;w=zw}
      while(i<n&&s[i]!=='\n')i++;continue
    }
    if(lit(c)){let j=i;while(j<n&&(lit(s[j])||cyf(s[j])))j++;const v=s.slice(i,j);i=j;t.push({t:SLOWA.has(v)?v:'nazwa',v,w});continue}
    if(cyf(c)||c==='.'&&cyf(s[i+1])){
      const m=/^(0[xX][0-9a-fA-F_]+|0[bB][01_]+|(\d[\d_]*)?(\.[\d_]*)?([eE][+-]?\d+)?)/.exec(s.slice(i,i+64));i+=m[0].length
      t.push({t:'liczba',v:Number(m[0].replace(/_/g,'')),w});continue
    }
    if(c==='"'||c==="'"){let v='';i++;while(s[i]!==c){if(i>=n||s[i]==='\n')blad('niezamknięty napis');if(s[i]==='\\'){i++;v+=uciecz()}else v+=s[i++]}i++;t.push({t:'napis',v,w});continue}
    if(c==='`'){
      const cz=[];let v='';i++;const w0=w
      while(s[i]!=='`'){
        if(i>=n)blad('niezamknięty napis `')
        if(s[i]==='\\'){i++;v+=uciecz()}
        else if(s[i]==='{'){
          let g=1,j=i+1;while(g>0){if(j>=n)blad('niezamknięte { w napisie');const q=s[j];if(q==='{')g++;else if(q==='}')g--;else if(q==='"'||q==="'"||q==='`'){j++;while(s[j]!==q){if(s[j]==='\\')j++;j++}}j++}
          cz.push(v);v='';cz.push(tokeny(s.slice(i+1,j-1),plik).map(q=>({...q,w:w+q.w-1})));i=j
        }else{if(s[i]==='\n')w++;v+=s[i++]}
      }
      i++;cz.push(v);t.push({t:'wstaw',v:cz,w:w0});continue
    }
    if(c==='['&&(s[i+1]==='['||s[i+1]==='=')){const w0=w,v=dlugi();if(v!==null){t.push({t:'napis',v,w:w0});continue}}
    const o3=s.slice(i,i+3),o2=s.slice(i,i+2)
    if(o3==='...'||o3==='..='||o3==='//='){t.push({t:o3,w});i+=3;continue}
    if(['==','~=','<=','>=','..','//','+=','-=','*=','/=','%=','^=','::','->'].includes(o2)){t.push({t:o2,w});i+=2;continue}
    if('+-*/%^#<>=(){}[];:,.'.includes(c)){t.push({t:c,w});i++;continue}
    blad('nieznany znak '+c)
  }
  t.push({t:'koniec',w});return t
}
const PRI={or:[1,1],and:[2,2],'<':[3,3],'>':[3,3],'<=':[3,3],'>=':[3,3],'~=':[3,3],'==':[3,3],'..':[5,4],'+':[6,6],'-':[6,6],'*':[7,7],'/':[7,7],'//':[7,7],'%':[7,7],'^':[10,9]}
const ZLO=new Set('ceil floor abs sin cos tan asin acos atan atan2 sqrt max min pow exp log rad deg clamp sign round random noise fmod'.split(' '))
const NAP=new Set('sub upper lower len rep reverse byte split find match gmatch gsub format'.split(' '))
const ZAR=new Set('arguments await break case catch class const continue debugger default delete do else enum eval export extends finally for function if implements import in instanceof interface let new package private protected public return static super switch this throw try typeof var void while with yield null undefined NaN Infinity'.split(' '))
export function tlumacz(zr,plik){
  const T=tokeny(zr,plik);let p=0,nr=0;const WEK=/CFrame|Vector3/.test(zr)
  const blad=(m,q=T[p])=>{throw new Error(`${plik}:${q.w}: ${m}`)}
  const jest=x=>T[p].t===x
  const bierz=x=>{if(T[p].t!==x)blad(`oczekiwano '${x}', jest '${T[p].v??T[p].t}'`);return T[p++]}
  const moze=x=>T[p].t===x?(p++,true):false
  // funkcja: zmienne pomocnicze i liczba żywych zmiennych lokalnych (Luau pozwala na 200)
  let F=null,Z=null
  function nowaF(){F={g:F,tmp:0,lok:0,naj:0,gora:new Set(),powt:0};return F}
  const tmp=()=>'$'+(++F.tmp)
  function nowyZ(){Z={g:Z,m:new Map(),f:F,n:0}}
  function konZ(){F.lok-=Z.n;Z=Z.g}
  function lok(n,dod={}){const id=(ZAR.has(n)?'_'+n:n)+'$'+(++nr);Z.m.set(n,{id,f:F,...dod});Z.n++;F.lok++;if(F.lok>F.naj)F.naj=F.lok;if(F.lok>200)blad(`za dużo zmiennych lokalnych w funkcji (${n})`);return id}
  function szukaj(n){for(let z=Z;z;z=z.g){const v=z.m.get(n);if(v){if(v.f!==F)for(let f=F;f&&f!==v.f;f=f.g){f.gora.add(v.id);if(f.gora.size>200)blad(`za dużo zmiennych z zewnątrz w funkcji (${n})`)}return v}}return null}
  const mk=(w,s)=>`\x01${w}\x02${s}`
  // wyrażenie: {s: tekst, k: rodzaj (num, bool, str, tab, fn, null), wiel: wywołanie zwracające wiele, pro: prosta nazwa lub stała}
  const jeden=e=>e.wiel?(e.poj?e.s:`one(${e.s})`):e.s
  const licz=e=>e.k==='num'?e.s:`num(${jeden(e)})`
  const praw=e=>e.k==='bool'?e.s:e.k==='num'||e.k==='str'||e.k==='tab'||e.k==='fn'?`(${e.s},true)`:e.s==='undefined'?'false':`tr(${jeden(e)})`
  const klucz=s=>/^[A-Za-z_][A-Za-z0-9_]*$/.test(s)
  function funkcja(met){ // po słowie function i nazwie
    nowaF();nowyZ();const par=[]
    if(met)par.push(lok('self'))
    bierz('(');let va=false
    if(!jest(')'))do{if(moze('...')){va=true;break}par.push(lok(bierz('nazwa').v))}while(moze(','))
    bierz(')');F.va=va;const b=blok(['end']);bierz('end');konZ()
    const f=F;F=F.g
    let d='';if(f.tmp){d='let ';for(let i=1;i<=f.tmp;i++)d+=(i>1?',':'')+'$'+i;d+=';'}
    return {s:`(function(${par.concat(va?['...$va']:[]).join(',')}){${d}${b}})`,k:'fn'}
  }
  function lista(){const l=[wyr()];while(moze(','))l.push(wyr());return l}
  const argi=l=>l.map((e,i)=>i===l.length-1&&e.wiel&&!e.poj?`...mu(${e.s})`:e.s==='$va[0]'&&e.va?(i===l.length-1?'...$va':'$va[0]'):jeden(e)).join(',')
  function tabela(){
    const w=bierz('{').w;const poz=[],kl=[];
    while(!jest('}')){
      if(jest('[')){p++;const k=wyr();bierz(']');bierz('=');kl.push([k,wyr()])}
      else if(jest('nazwa')&&T[p+1].t==='='){const k=T[p].v;p+=2;kl.push([k,wyr()])}
      else poz.push(wyr())
      if(!moze(',')&&!moze(';'))break
    }
    bierz('}')
    const a=poz.length?`mt([${argi(poz)}])`:'new T()'
    if(!kl.length)return {s:a,k:'tab'}
    const t=tmp();
    // w środku mogą być kolejne tabele i wywołania tej samej funkcji, ale mają własne zmienne pomocnicze
    return {s:`(${t}=${a},${kl.map(([k,v])=>typeof k==='string'?`${t}${kr(k)}=${jeden(v)}`:`si(${t},${jeden(k)},${jeden(v)})`).join(',')},${t})`,k:'tab',petla:true}
  }
  const kr=k=>klucz(k)?'.'+k:`[${JSON.stringify(k)}]`
  function wolaj(f,l){ // f = tekst funkcji
    const o=l[l.length-1]
    return `${f}(${argi(l)})`
  }
  function argW(){
    if(jest('napis')){const v=T[p++].v;return [{s:JSON.stringify(v),k:'str'}]}
    if(jest('{'))return [tabela()]
    bierz('(');const l=jest(')')?[]:lista();bierz(')');return l
  }
  function przyr(){ // nazwa lub nawias z przyrostkami
    let e;const q=T[p]
    if(moze('(')){const x=wyr();bierz(')');e={s:`(${jeden(x)})`,k:x.k}}
    else{const n=bierz('nazwa').v;const v=szukaj(n);e=v?{s:v.id,lv:'lok',v,k:v.k,pro:true}:{s:`G.${n}`,glob:n,lv:'glob',pro:true}}
    for(;;){
      const c=T[p]
      if(moze('.')){const n=T[p++].v;const poj=e.glob==='math'&&ZLO.has(n)?'M':e.glob==='buffer'?(/^read|^len/.test(n)?'num':'any'):e.glob==='bit32'?'num':null;e={s:`${jeden(e)}.${n}`,lv:'pole',a:e,n,pro:e.pro,poj}}
      else if(moze('[')){const k=wyr();bierz(']');e=k.k==='str'&&k.st!==undefined?{s:`${jeden(e)}${kr(k.st)}`,lv:'pole',a:e,n:k.st}:{s:`gi(${jeden(e)},${jeden(k)})`,lv:'ind',a:e,i:k}}
      else if(moze(':')){const n=bierz('nazwa').v;const l=argW();e=NAP.has(n)||!e.pro?{s:`me(${jeden(e)},${JSON.stringify(n)}${l.length?','+argi(l):''})`,wiel:true}:{s:`${e.s}.${n}(${e.s}${l.length?','+argi(l):''})`,wiel:true}}
      else if(jest('(')&&(T[p].w===T[p-1].w||true)||jest('{')||jest('napis')){
        const l=argW();const f=jeden(e);const pj=e.poj||e.lv==='lok'&&e.v.poj
        e={s:`${f}(${pj==='M'&&!l.some(x=>x.wiel&&!x.poj||x.va)?l.map(licz).join(','):argi(l)})`,wiel:true,poj:!!pj,k:pj==='num'||pj==='M'?'num':undefined}
      }else return e
      void c
    }
  }
  function prosty(){
    const q=T[p]
    switch(q.t){
      case 'liczba':p++;return {s:q.v===Infinity?'Infinity':String(q.v),k:'num',pro:true}
      case 'napis':p++;return {s:JSON.stringify(q.v),k:'str',st:q.v,pro:true}
      case 'wstaw':{p++;const cz=q.v.map((x,i)=>{if(i%2===0)return x===''&&q.v.length>1&&i>0?null:JSON.stringify(x);const T0=T.splice(0,T.length,...x,{t:'koniec',w:q.w}),p0=p;p=0;const e=wyr();if(!jest('koniec'))blad('zły napis `');T.splice(0,T.length,...T0);p=p0;return e.k==='str'?e.s:`ts(${jeden(e)})`}).filter(x=>x!==null);return {s:`(${cz.join('+')})`,k:'str'}}
      case 'nil':p++;return {s:'undefined',pro:true}
      case 'true':p++;return {s:'true',k:'bool'}
      case 'false':p++;return {s:'false',k:'bool'}
      case '...':p++;return {s:'$va[0]',va:true}
      case 'function':p++;return funkcja(false)
      case '{':return tabela()
      case 'if':{p++;const c=wyr();bierz('then');const a=wyr();let s;if(jest('elseif')){T[p].t='if';const b=prosty();s=`(${praw(c)}?${jeden(a)}:${jeden(b)})`;return {s,k:a.k===b.k?a.k:undefined}}bierz('else');const b=wyr();return {s:`(${praw(c)}?${jeden(a)}:${jeden(b)})`,k:a.k===b.k?a.k:undefined}}
    }
    return przyr()
  }
  function dwa(o,a,b){
    switch(o){
      case '+':case '-':case '*':case '/':if(WEK&&!(a.k==='num'&&b.k==='num'))return {s:`wek(${jeden(a)},${jeden(b)},'${o}')`};return {s:`(${licz(a)}${o}${licz(b)})`,k:'num'}
      case '%':return {s:`mod(${licz(a)},${licz(b)})`,k:'num'}
      case '//':return {s:`Math.floor(${licz(a)}/${licz(b)})`,k:'num'}
      case '^':return {s:`Math.pow(${licz(a)},${licz(b)})`,k:'num'}
      case '..':return {s:`(${a.k==='str'?a.s:`cs(${jeden(a)})`}+${b.k==='str'?b.s:`cs(${jeden(b)})`})`,k:'str'}
      case '==':return {s:`(${jeden(a)}===${jeden(b)})`,k:'bool'}
      case '~=':return {s:`(${jeden(a)}!==${jeden(b)})`,k:'bool'}
      case '<':case '>':case '<=':case '>=':
        if(a.k==='num'||b.k==='num')return {s:`(${licz(a)}${o}${licz(b)})`,k:'bool'}
        return {s:o==='<'?`lt(${jeden(a)},${jeden(b)})`:o==='>'?`lt(${jeden(b)},${jeden(a)})`:o==='<='?`le(${jeden(a)},${jeden(b)})`:`le(${jeden(b)},${jeden(a)})`,k:'bool'}
      case 'and':
        if(a.k==='bool'&&b.k==='bool')return {s:`(${a.s}&&${b.s})`,k:'bool'}
        {const pr=b.k==='num'||b.k==='str'||b.k==='tab'||b.k==='fn';
        if(a.k==='bool')return {s:`(${a.s}?${jeden(b)}:false)`,pr:pr?{c:a.s,b}:null}
        const t=tmp();return {s:`(tr(${t}=${jeden(a)})?${jeden(b)}:${t})`,pr:pr?{c:praw(a),b}:null}}
      case 'or':
        if(a.k==='bool'&&b.k==='bool')return {s:`(${a.s}||${b.s})`,k:'bool'}
        if(a.pr)return {s:`(${a.pr.c}?${jeden(a.pr.b)}:${jeden(b)})`,k:a.pr.b.k===b.k?b.k:undefined}
        {const t=tmp();return {s:`(tr(${t}=${jeden(a)})?${t}:${jeden(b)})`}}
    }
  }
  function wyr(l=0){
    let a;const q=T[p]
    if(moze('not')){const e=wyr(8);a={s:`!${praw(e)}`,k:'bool'}}
    else if(moze('-')){const e=wyr(8);a=WEK&&e.k!=='num'?{s:`wek(0,${jeden(e)},'-')`}:{s:`(-${licz(e)})`,k:'num'}}
    else if(moze('#')){const e=wyr(8);a={s:`dl(${jeden(e)})`,k:'num'}}
    else a=prosty()
    for(;;){
      const o=T[p].t,r=PRI[o];if(!r||r[0]<=l)return a
      p++;const b=wyr(r[1]);a=dwa(o,a,b)
    }
  }
  function zapisz(e,v){ // e = cel z przyr()
    if(e.lv==='lok'){return `${e.s}=${v}`}
    if(e.lv==='glob')return `G.${e.glob}=${v}`
    if(e.lv==='pole')return `${jeden(e.a)}${kr(e.n)}=${v}`
    if(e.lv==='ind')return `si(${jeden(e.a)},${jeden(e.i)},${v})`
    blad('nie da się przypisać')
  }
  function blok(kon,bezZ){
    if(!bezZ)nowyZ();let s=''
    while(!kon.includes(T[p].t)&&!jest('koniec')){
      if(moze(';'))continue
      const w=T[p].w;const r=instr();s+=mk(w,r.s);if(r.kon){moze(';');break}
    }
    if(!kon.includes(T[p].t))blad(`oczekiwano ${kon.join('/')}, jest '${T[p].v??T[p].t}'`)
    if(!bezZ)konZ();return s
  }
  function petla(kon,przed=''){F.powt_=(F.powt_||[]);F.powt_.push('p');const b=blok(kon);F.powt_.pop();return przed+b}
  function instr(){
    const q=T[p]
    switch(q.t){
      case 'local':{
        p++
        if(moze('function')){const n=bierz('nazwa').v;const id=lok(n);const f=funkcja(false);return {s:`let ${id}=${f.s};`}}
        const n=[];do n.push(bierz('nazwa').v);while(moze(','))
        if(!moze('=')){return {s:`let ${n.map(x=>lok(x)).join(',')};`}}
        const l=lista()
        if(n.length===1&&l.length===1){const e=l[0];return {s:`let ${lok(n[0],{poj:e.poj&&!e.wiel?e.poj:undefined})}=${jeden(e)};`}}
        if(l.length>=n.length||!(l[l.length-1].wiel&&!l[l.length-1].poj||l[l.length-1].va)){
          // bez rozpakowywania; wartości liczą się przed wejściem nowych nazw
          const v=l.map(jeden);const ids=n.map((x,i)=>lok(x,{poj:l[i]&&l[i].poj&&!l[i].wiel?l[i].poj:undefined}))
          return {s:`let ${ids.map((x,i)=>`${x}=${v[i]??'undefined'}`).join(',')};${v.slice(n.length).map(x=>x+';').join('')}`}
        }
        const v=argi(l);return {s:`let [${n.map(x=>lok(x)).join(',')}]=[${v}];`}
      }
      case 'function':{
        p++;const n=bierz('nazwa').v;const v=szukaj(n);let e=v?{s:v.id,lv:'lok',v}:{s:'G.'+n,lv:'glob',glob:n},met=false
        while(jest('.')||jest(':')){met=T[p].t===':';p++;const k=T[p++].v;e={s:`${e.s}.${k}`,lv:'pole',a:e,n:k};if(met)break}
        const f=funkcja(met);return {s:zapisz(e,f.s)+';'}
      }
      case 'if':{
        p++;let s=`if(${praw(wyr())}){`;bierz('then');s+=blok(['elseif','else','end'])+'}'
        while(jest('elseif')){const w=T[p].w;p++;s+=mk(w,'else if(')+praw(wyr())+'){';bierz('then');s+=blok(['elseif','else','end'])+'}'}
        if(moze('else'))s+='else{'+blok(['end'])+'}'
        bierz('end');return {s}
      }
      case 'while':{p++;const c=wyr();bierz('do');const b=petla(['end']);bierz('end');return {s:`while(${praw(c)}){${b}}`}}
      case 'do':{p++;const b=blok(['end']);bierz('end');return {s:`{${b}}`}}
      case 'repeat':{
        p++;nowyZ();(F.powt_=F.powt_||[]).push('r');const b=blok(['until'],true);F.powt_.pop();bierz('until');const c=wyr();konZ();return {s:`do{${b}if(${praw(c)})break;}while(true);`}
      }
      case 'for':{
        p++;const n=[bierz('nazwa').v]
        if(moze('=')){
          const a=wyr();bierz(',');const b=wyr();const kk=moze(',')?wyr():null;bierz('do')
          const as=licz(a),bs=licz(b),ks=kk?licz(kk):'1';nowyZ();const id=lok(n[0],{k:'num'});const i='i'+id,e='e'+id,st='s'+id
          const body=petla(['end']);bierz('end');konZ()
          const stal=kk?/^\(?-?[\d.]+\)?$/.test(ks)?Number(ks.replace(/[()]/g,'')):null:1
          return {s:`for(let ${i}=${as},${e}=${bs}${stal===null?`,${st}=${ks}`:''};${stal===null?`${st}>0?${i}<=${e}:${i}>=${e}`:stal>0?`${i}<=${e}`:`${i}>=${e}`};${i}+=${stal===null?st:stal}){let ${id}=${i};${body}}`}
        }
        while(moze(','))n.push(bierz('nazwa').v);bierz('in');const l=lista();bierz('do')
        const v=l.length===1&&!(l[0].wiel&&!l[0].poj)?`it(${l[0].s})`:`it(${argi(l)})`
        nowyZ();const id=n.map(x=>lok(x));const t='t'+(++nr);const b=petla(['end']);bierz('end');konZ()
        return {s:`{const ${t}=${v};while(${t}.dalej()){let ${id[0]}=${t}.k${id[1]?`,${id[1]}=${t}.v`:''}${id.slice(2).map((x,i)=>`,${x}=${t}.r?${t}.r[${i+2}]:undefined`).join('')};${b}}}`}
      }
      case 'return':{
        p++;if(['end','else','elseif','until','koniec',';'].includes(T[p].t))return {s:'return;',kon:true}
        const l=lista();const o=l[l.length-1]
        if(l.length===1)return {s:o.va?'return new MR($va);':`return ${o.s};`,kon:true}
        return {s:`return new MR([${argi(l)}]);`,kon:true}
      }
      case 'break':p++;return {s:'break;',kon:true}
      case 'nazwa':if(q.v==='continue'&&!['=','.','(','[',':',',','+=','-='].includes(T[p+1].t)){p++;if(F.powt_[F.powt_.length-1]==='r')blad('continue w repeat: nieobsługiwane przez tłumacza');return {s:'continue;',kon:true}}
    }
    // przypisanie albo wywołanie
    const e=przyr()
    if(e.wiel&&!jest('=')&&!jest(','))return {s:e.s+';'}
    const o=T[p].t
    if(['+=','-=','*=','/=','%=','^=','//=','..='].includes(o)){
      p++;const v=wyr();const op=o.slice(0,-1)
      if(e.lv==='lok'||e.lv==='glob'||e.lv==='pole'&&(e.a.pro)){return {s:zapisz(e,dwa(op,{s:e.s,k:undefined},v).s)+';'}}
      if(e.lv==='pole'){const t=tmp();return {s:`${t}=${jeden(e.a)};${t}${kr(e.n)}=${dwa(op,{s:t+kr(e.n)},v).s};`}}
      const t=tmp(),k=tmp();return {s:`${t}=${jeden(e.a)};${k}=${jeden(e.i)};si(${t},${k},${dwa(op,{s:`gi(${t},${k})`},v).s});`}
    }
    const c=[e];while(moze(','))c.push(przyr());bierz('=');const l=lista()
    if(c.length===1&&l.length===1)return {s:zapisz(e,jeden(l[0]))+';'}
    const o_=l[l.length-1]
    if(l.length<c.length&&(o_.wiel&&!o_.poj||o_.va)){const t=tmp();return {s:`${t}=[${argi(l)}];${c.map((x,i)=>zapisz(x,`${t}[${i}]`)+';').join('')}`}}
    const t=l.map(()=>tmp());return {s:l.map((x,i)=>`${t[i]}=${jeden(x)};`).join('')+c.map((x,i)=>zapisz(x,t[i]??'undefined')+';').join('')}
  }
  nowaF();F.va=true;const b=blok(['koniec']);
  const d=F.tmp?'let '+Array.from({length:F.tmp},(_,i)=>'$'+(i+1)).join(',')+';':''
  let w=1,wyn=`"use strict";(function(RT,G,...$va){const {T,MR,one,mu,num,tr,ts,cs,gi,si,mt,me,mod,lt,le,dl,it,ST,wek}=RT;${d}`
  for(const c of b.split('\x01')){const k=c.indexOf('\x02');if(k<0){wyn+=c;continue}const n=+c.slice(0,k);if(n>w){wyn+='\n'.repeat(n-w);w=n}wyn+=c.slice(k+1)}
  return wyn+'\n})'
}
