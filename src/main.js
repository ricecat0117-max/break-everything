import * as THREE from 'three';

/* ぜんぶ壊せる！ v2 — 歩き回れる広大なボクセル世界
   地面も海も山も街も全部壊せる。子供用スコップ → 惑星破壊ドリル → 地球完壊 */

const $=id=>document.getElementById(id);
const fmt=n=>'¥'+Math.floor(n).toLocaleString('ja-JP');
const clamp=(v,a,b)=>Math.max(a,Math.min(b,v));
const rand=(a,b)=>a+Math.random()*(b-a);
const key3=(x,y,z)=>x+','+y+','+z;

const TOOLS=[
 {name:'子供用スコップ',icon:'🪣',cost:0,radius:.75,range:5,interval:360,desc:'砂を掘るのが精一杯。でも世界は全部壊せる。'},
 {name:'木のシャベル',icon:'🥄',cost:100,radius:1.05,range:5.5,interval:330,desc:'土も木も掘れるようになる。'},
 {name:'鉄のつるはし',icon:'⛏️',cost:450,radius:1.45,range:6,interval:300,desc:'岩もレンガも砕く。家を壊しに行こう。'},
 {name:'大ハンマー',icon:'🔨',cost:1800,radius:2.05,range:6.5,interval:320,desc:'壁が一撃で吹き飛ぶ。'},
 {name:'油圧ブレーカー',icon:'🏗️',cost:7000,radius:2.85,range:7,interval:210,desc:'ダダダダッ！ビル解体の相棒。'},
 {name:'ダイナマイト束',icon:'🧨',cost:26000,radius:4.3,range:14,interval:640,desc:'投げた先がクレーターになる爆風。'},
 {name:'レーザーカッター',icon:'🔦',cost:95000,radius:3.4,range:20,interval:140,desc:'街を真っ二つに焼き切る光線。'},
 {name:'地震発生装置',icon:'🌋',cost:360000,radius:6.6,range:12,interval:880,desc:'地面ごと揺らして崩す。'},
 {name:'軌道砲',icon:'🛰️',cost:1400000,radius:8.2,range:46,interval:680,desc:'宇宙から狙撃する破壊光線。'},
 {name:'惑星破壊ドリル',icon:'🌀',cost:5000000,radius:11.5,range:36,interval:240,desc:'地殻を貫く最終兵器。地球を壊せる。'},
];
const SKILLS=[
 {id:'drone',name:'破壊ドローン',icon:'🤖',base:600,growth:2.4,max:8,desc:lv=>`自動で狙った先を壊し続ける（Lv.${lv}）`},
 {id:'blast',name:'爆風アップ',icon:'💥',base:500,growth:2.4,max:10,desc:lv=>`破壊範囲 +${lv*14}%`},
 {id:'money',name:'破片の売却価格',icon:'💰',base:450,growth:2.35,max:10,desc:lv=>`もらえるお金 +${lv*30}%`},
 {id:'crit',name:'弱点を見抜く目',icon:'🎯',base:700,growth:2.5,max:8,desc:lv=>`クリティカル率 ${lv*5}%（範囲×1.9・収入×3）`},
 {id:'jet',name:'ジェットパック',icon:'🚀',base:3000,growth:2.6,max:5,desc:lv=>`ジャンプ長押しで飛べる（推進力 Lv.${lv}）`},
 {id:'boots',name:'疾走ブーツ',icon:'👟',base:400,growth:2.2,max:6,desc:lv=>`移動速度 +${lv*16}%`},
 {id:'rope',name:'ロープランチャー',icon:'🪢',base:2500,growth:2.5,max:5,desc:lv=>`Fキー／ロープボタンで狙った場所へ引っ張られる（射程 ${10+lv*6}m）`},
 {id:'lamp',name:'ヘッドランプ',icon:'🔦',base:15000,growth:2.4,max:5,desc:lv=>lv?`地下を照らす（明るさ Lv${lv}）`:'中盤の明かり。序盤は安い松明で地下を照らそう'},
];
const TORCH_PRICE=10,TORCH_BUNDLE=10,LAMP_UNLOCK_TOOL=4; /* torch ¥10 each; headlamp is mid-game (oil breaker era) */
const MILESTONES=[
 [0,'砂場の王者'],[300,'穴掘り名人'],[1500,'村を壊せる男'],[6000,'町を壊せる男'],
 [25000,'都市を壊せる男'],[90000,'島を壊せる男'],[300000,'大陸を壊せる男'],[1000000,'惑星を壊せる男'],
];
const VALUE={sand:1,grass:2,dirt:2,leaves:1,wood:6,planks:7,brick:11,concrete:16,glass:9,steel:34,stone:7,snow:1,roof:13,asphalt:8,gold:120,bedrock:60,barrel:25,flower:3,chest:600,coal:15,iron:45,goldOre:140,diamond:450,emerald:320,lava:5,ruin:20,rubble:1};

/* ---------- save ---------- */
let S={money:0,tool:0,owned:[0],skills:{drone:0,blast:0,money:0,crit:0,jet:0,boots:0,rope:0,lamp:0},
 destroyed:0,ng:0,sound:true,removed:[],pos:null,earthDone:false,torches:12,placedTorches:[]};
try{const raw=localStorage.getItem('break-everything-v3');
 if(raw)S={...S,...JSON.parse(raw)};
 else{const old=JSON.parse(localStorage.getItem('break-everything-v2')||'{}');
  /* world got deeper: keep progress, reset dug-out voxels and position */
  if(old.money!==undefined){S.money=old.money;S.tool=old.tool;S.skills={...S.skills,...old.skills};
   S.destroyed=old.destroyed;S.ng=old.ng;S.earthDone=old.earthDone;S.sound=old.sound;}}
}catch(e){}
if(S.torches==null)S.torches=12; /* starter torches so the first cave is not pitch black */
if(!Array.isArray(S.placedTorches))S.placedTorches=[];
const removed=new Set(S.removed||[]);
const removedByChunk=new Map();
function indexRemoved(k){
 const [x,,z]=k.split(',').map(Number);
 const ck=Math.floor(x/16)+','+Math.floor(z/16);
 if(!removedByChunk.has(ck))removedByChunk.set(ck,new Set());
 removedByChunk.get(ck).add(k);
}
removed.forEach(indexRemoved);
function addRemoved(x,y,z){const k=key3(x,y,z);removed.add(k);indexRemoved(k);}
let saveTimer=0;
function save(){S.removed=[...removed].slice(-60000);
 try{localStorage.setItem('break-everything-v3',JSON.stringify(S));}catch(e){}}
function saveSoon(){if(!saveTimer)saveTimer=setTimeout(()=>{saveTimer=0;save();},1200);}

/* ---------- deterministic noise / rng ---------- */
function hash2(x,z){let h=Math.imul(x|0,374761393)+Math.imul(z|0,668265263);h=Math.imul(h^(h>>>13),1274126177);return((h^(h>>>16))>>>0)/4294967295;}
function vnoise(x,z){const xi=Math.floor(x),zi=Math.floor(z),xf=x-xi,zf=z-zi;
 const u=xf*xf*(3-2*xf),v=zf*zf*(3-2*zf);
 return hash2(xi,zi)*(1-u)*(1-v)+hash2(xi+1,zi)*u*(1-v)+hash2(xi,zi+1)*(1-u)*v+hash2(xi+1,zi+1)*u*v;}
function fbm(x,z,oct=4){let a=.5,f=1,s=0,n=0;for(let i=0;i<oct;i++){s+=vnoise(x*f,z*f)*a;n+=a;a*=.5;f*=2.03;}return s/n;}
function rng(seed){let t=seed>>>0;return()=>{t+=0x6D2B79F5;let r=Math.imul(t^(t>>>15),1|t);r^=r+Math.imul(r^(r>>>7),61|r);return((r^(r>>>14))>>>0)/4294967296;};}

/* ---------- world shape ---------- */
const CHUNK=16,RENDER_R=4,SEA=38; /* deep underground below */
function heightAt(x,z){
 const continent=fbm(x*.0035+10,z*.0035+10,3);          /* 大陸と海 */
 const hills=fbm(x*.018,z*.018,4);
 const ridge=Math.pow(Math.max(0,fbm(x*.006+50,z*.006+50,3)-.42)/.58,2.2);
 let h=26+continent*22+hills*6+ridge*30;
 return clamp(Math.floor(h),31,72);
}
const moistureAt=(x,z)=>fbm(x*.004+90,z*.004+90,3);
const cityAt=(x,z)=>fbm(x*.0016+200,z*.0016+200,3);
function biomeAt(x,z,h){
 if(h<=SEA)return'海';
 const m=moistureAt(x,z);
 if(h>=59)return'雪山';
 if(h>=52)return'岩山';
 if(m<.30&&h<47)return'砂漠';
 if(cityAt(x,z)>.63&&h>SEA+1)return'都市';
 if(cityAt(x,z)>.55&&h>SEA+1)return'村';
 return m>.58?'森':'草原';
}
function terrainKind(x,y,z,h){
 if(y<=2)return'bedrock';
 const depth=h-y;
 if(depth>=4)return'stone';
 if(depth>=1)return h<=SEA+1?'sand':'dirt';
 if(h<=SEA+1)return'sand';
 if(h>=59)return'snow';
 if(h>=52)return'stone';
 const m=moistureAt(x,z);
 if(m<.30&&h<17)return'sand';
 if(cityAt(x,z)>.63&&((x%CHUNK+CHUNK)%CHUNK<2||(z%CHUNK+CHUNK)%CHUNK<2))return'asphalt';
 return'grass';
}
const KIND_COLOR={sand:0xe6cf96,grass:0x62b34e,dirt:0x8a5a36,leaves:0x2e8b47,wood:0x7a4f28,
 planks:0xb98a52,brick:0xb5523c,concrete:0xb9bec6,glass:0x9fd8ef,steel:0x8d99a8,stone:0x7d7d84,
 snow:0xffffff,roof:0x8a3b46,asphalt:0x3c4148,gold:0xffd23f,bedrock:0x33333d,barrel:0xd92b2b,flower:0xff6b9d,chest:0x8a5a1e,coal:0x2b2b30,iron:0xc9a689,goldOre:0xffd23f,diamond:0x6ff2e8,emerald:0x2ee66b,lava:0xff5a00,ruin:0x6f7a72,rubble:0x8a8578};

/* ---------- structures (per chunk, deterministic) ---------- */
/* ---------- underground empire (rare) ---------- */
const EMPIRE_FIXED={x:320,z:-256};
function empireCentersNear(cx,cz){
 const centers=[EMPIRE_FIXED];
 const R=384;
 for(let rx=-1;rx<=1;rx++)for(let rz=-1;rz<=1;rz++){
  const gx=Math.floor(cx*CHUNK/R)+rx,gz=Math.floor(cz*CHUNK/R)+rz;
  if(hash2(gx*7+31,gz*7+17)<.20)
   centers.push({x:gx*R+120+hash2(gx,gz)*140|0,z:gz*R+120+hash2(gz,gx)*140|0});
 }
 return centers;
}
function genEmpireSlice(cx,cz,put,air){
 const ox=cx*CHUNK,oz=cz*CHUNK;
 const inChunk=(x,z)=>x>=ox&&x<ox+CHUNK&&z>=oz&&z<oz+CHUNK;
 for(const c of empireCentersNear(cx,cz)){
  const W=34,D=26,FLOOR=11,H=15; /* hall 68 x 52, floor y=5 */
  if(Math.abs(ox+8-c.x)>W+40||Math.abs(oz+8-c.z)>D+40)continue;
  const eput=(x,y,z,kind,color)=>{if(inChunk(x,z))put(x,y,z,kind,color);};
  const eair=(x,y,z)=>{if(inChunk(x,z)&&y>2)air.add(key3(x,y,z));};
  for(let x=c.x-W;x<=c.x+W;x++)for(let z=c.z-D;z<=c.z+D;z++){
   if(!inChunk(x,z))continue;
   const edge=Math.abs(x-c.x)===W||Math.abs(z-c.z)===D;
   eput(x,FLOOR,z,(x+z)%7===0?'gold':'ruin',(x+z)%7===0?undefined:0x7d8a80);
   for(let y=FLOOR+1;y<FLOOR+H;y++){
    if(edge)eput(x,y,z,'ruin',0x5f6a62);
    else eair(x,y,z);
   }
   eput(x,FLOOR+H,z,'ruin',0x4a544e);
   /* pillars */
   if((x-c.x)%11===0&&(z-c.z)%11===0&&Math.abs(x-c.x)<W-4&&Math.abs(z-c.z)<D-4)
    for(let y=FLOOR+1;y<FLOOR+H;y++)eput(x,y,z,'ruin',0x9aa89c);
   /* lava moat just inside the walls */
   if(Math.abs(x-c.x)===W-2||Math.abs(z-c.z)===D-2)
    if((x+z)%3!==0)eput(x,FLOOR+1,z,'lava');
  }
  /* houses of the empire */
  for(const [hx,hz] of [[-24,-14],[-24,8],[16,-14],[16,8],[-8,14],[6,-18]]){
   const bx=c.x+hx,bz=c.z+hz;
   for(let dx=0;dx<7;dx++)for(let dz=0;dz<6;dz++)for(let dy=1;dy<=4;dy++){
    const edge=dx===0||dx===6||dz===0||dz===5;
    if(edge&&!(dz===5&&dx===3&&dy<=2))
     eput(bx+dx,FLOOR+dy,bz+dz,(dx+dz)%3===0?'glass':'ruin',0xa89880);
   }
   for(let i=0;i<3;i++)for(let dx=-i;dx<7+i;dx++)for(let dz=-i;dz<6+i;dz++)
    if(dx===-i||dx===6+i||dz===-i||dz===5+i)eput(bx+dx,FLOOR+5+i,bz+dz,'roof',0x6a3a8a);
   eput(bx+3,FLOOR+1,bz+2,'chest');
  }
  /* castle keep at the centre */
  for(let dx=-6;dx<=6;dx++)for(let dz=-5;dz<=5;dz++)for(let dy=1;dy<=11;dy++){
   const edge=Math.abs(dx)===6||Math.abs(dz)===5;
   if(edge&&!(dz===5&&dx===0&&dy<=3))
    eput(c.x+dx,FLOOR+dy,c.z+dz,(dx+dy)%4===0?'glass':'ruin',0xb8b0a0);
   else if(dy===11)eput(c.x+dx,FLOOR+dy,c.z+dz,'ruin',0x8a8272);
  }
  for(const [tx,tz] of [[-7,-6],[7,-6],[-7,6],[7,6]])
   for(let dy=1;dy<=14;dy++)eput(c.x+tx,FLOOR+dy,c.z+tz,'ruin',0x9a9282);
  eput(c.x,FLOOR+13,c.z,'gold');eput(c.x,FLOOR+1,c.z,'chest');
  eput(c.x+2,FLOOR+1,c.z,'diamond');eput(c.x-2,FLOOR+1,c.z,'diamond');
  eput(c.x,FLOOR+1,c.z+2,'gold');eput(c.x,FLOOR+1,c.z-2,'gold');
  /* secret passage: shrine on the surface -> stairs down to the hall */
  const sx=c.x+W+18,sz=c.z;
  const steps=26;
  for(let i=0;i<=steps;i++){
   const x=Math.round(sx-(sx-(c.x+W-1))*i/steps);
   const surfY=heightAt(sx,sz);
   const y=Math.round((surfY-1)*(1-i/steps)+(FLOOR+1)*(i/steps));
   for(let dy=0;dy<3;dy++)eair(x,y+dy,sz);
   eair(x,y+1,sz+1);eair(x,y+1,sz-1);
  }
  /* surface shrine marking the secret entrance */
  const gy=heightAt(sx,sz);
  for(const [dx,dz] of [[-2,-2],[2,-2],[-2,2],[2,2]])
   for(let dy=1;dy<=4;dy++)eput(sx+dx,gy+dy,sz+dz,'ruin',0x9aa89c);
  for(let dx=-3;dx<=3;dx++)for(let dz=-3;dz<=3;dz++)
   if(Math.abs(dx)===3||Math.abs(dz)===3)eput(sx+dx,gy+5,sz+dz,'roof',0x6a3a8a);
  eput(sx,gy+6,sz,'gold');
 }
}

function genStructures(cx,cz){
 const R=rng(Math.imul(cx,73856093)^Math.imul(cz,19349663)^0x9e3779b9);
 const vox=new Map();
 const air=new Set();
 const put=(x,y,z,kind,color)=>{if(y>0&&y<90)vox.set(key3(x,y,z),{x,y,z,kind,color:color??KIND_COLOR[kind]});};
 const ox=cx*CHUNK,oz=cz*CHUNK;
 const centerH=heightAt(ox+8,oz+8),city=cityAt(ox+8,oz+8);
 const groundY=(x,z)=>heightAt(x,z);
 const tree=(x,z,pine=false)=>{
  const g=groundY(x,z);if(g<=SEA)return;
  const th=pine?5+(R()*3|0):3+(R()*2|0);
  for(let i=1;i<=th;i++)put(x,g+i,z,'wood');
  const r=pine?1:2;
  for(let dx=-r;dx<=r;dx++)for(let dz=-r;dz<=r;dz++)for(let dy=0;dy<3;dy++){
   if(Math.abs(dx)===r&&Math.abs(dz)===r&&R()<.6)continue;
   if(pine&&dy===2&&(dx||dz))continue;
   put(x+dx,g+th+dy,z+dz,'leaves',pine?0x1f6b3a:0x2e8b47);
  }
 };
 const house=(hx,hz,w,d,wall,roofKind)=>{
  const g=Math.max(...[groundY(hx,hz),groundY(hx+w,hz),groundY(hx,hz+d),groundY(hx+w,hz+d)]);
  const hh=4;
  for(let x=hx;x<hx+w;x++)for(let z=hz;z<hz+d;z++)for(let y=g+1;y<=g+hh;y++){
   const edge=x===hx||x===hx+w-1||z===hz||z===hz+d-1;if(!edge)continue;
   if(z===hz+d-1&&x===hx+(w>>1)&&y<=g+2)continue;                 /* door */
   const win=(x+z)%3===0&&y===g+3;
   put(x,y,z,win?'glass':wall,win?undefined:wall==='planks'?0xc9a06a:undefined);
  }
  for(let i=0;i<Math.ceil(Math.min(w,d)/2);i++)
   for(let x=hx-i;x<hx+w+i;x++)for(let z=hz-i;z<hz+d+i;z++){
    if(x>hx-i&&x<hx+w+i-1&&z>hz-i&&z<hz+d+i-1&&i>0)continue;
    if(i===0&&x>hx&&x<hx+w-1&&z>hz&&z<hz+d-1)continue;
    put(x,g+hh+1+i,z,roofKind);
   }
  put(hx+w-2,g+hh+3,hz+1,'brick');
 };
 const building=(bx,bz,w,d,hgt)=>{
  const g=heightAt(bx+(w>>1),bz+(d>>1));
  const palette=[0xc9d4dd,0xe8c39a,0xa8c6e0,0xdba7a7,0xb7d7b0,0xd8d3c3,0x9fb4c8];
  const wall=palette[R()*palette.length|0];
  for(let x=bx;x<bx+w;x++)for(let z=bz;z<bz+d;z++)for(let y=g+1;y<=g+hgt;y++){
   const edge=x===bx||x===bx+w-1||z===bz||z===bz+d-1;
   if(!edge){if(y===g+hgt)put(x,y,z,'concrete',0x8f959e);continue;}
   if(z===bz+d-1&&Math.abs(x-(bx+w/2))<1&&y<=g+3)continue;
   const win=((x+z)%2===0)&&y>g+2;
   put(x,y,z,win?'glass':'concrete',win?0x9fd8ef:wall);
  }
  if(R()<.5)put(bx+(w>>1),g+hgt+1,bz+(d>>1),'steel');
  if(R()<.25)for(let i=1;i<=4;i++)put(bx+1,g+hgt+i,bz+1,'steel');
 };
 const tower=(tx,tz)=>{
  const g=groundY(tx,tz);
  for(let y=1;y<=26;y++){
   const w=Math.max(1,Math.round(5*(1-y/30)));
   for(let dx=-w;dx<=w;dx++)for(let dz=-w;dz<=w;dz++){
    if(Math.abs(dx)<w&&Math.abs(dz)<w)continue;
    if((dx+dz+y)%2)continue;
    put(tx+dx,g+y,tz+dz,'steel',Math.floor(y/4)%2?0xf4f1ea:0xe4572e);
   }
  }
  put(tx,g+27,tz,'gold');
 };
 const pyramid=(px,pz)=>{
  const g=groundY(px,pz);
  for(let i=0;i<7;i++){const r=7-i;
   for(let dx=-r;dx<=r;dx++)for(let dz=-r;dz<=r;dz++){
    if(Math.abs(dx)<r&&Math.abs(dz)<r)continue;
    put(px+dx,g+1+i,pz+dz,'sand',0xdcc084);
   }}
  put(px,g+8,pz,'gold');
 };
 const lighthouse=(lx,lz)=>{
  const g=groundY(lx,lz);
  for(let y=1;y<=13;y++)for(let dx=-1;dx<=1;dx++)for(let dz=-1;dz<=1;dz++){
   if(Math.abs(dx)===1&&Math.abs(dz)===1)continue;
   put(lx+dx,g+y,lz+dz,'concrete',Math.floor(y/3)%2?0xe4572e:0xffffff);
  }
  put(lx,g+14,lz,'gold');put(lx,g+15,lz,'steel');
 };

 if(centerH>SEA+1&&city>.63){
  /* 都市：1チャンクに1〜2棟＋街路樹 */
  building(ox+2+(R()*3|0),oz+2+(R()*3|0),8+(R()*5|0),8+(R()*5|0),9+(R()*26|0));
  if(R()<.45)building(ox+9,oz+9,5,5,6+(R()*14|0));
  if(R()<.06)tower(ox+8,oz+8);
  for(let i=0;i<3;i++){const bx=ox+1+(R()*14|0),bz=oz+1+(R()*14|0);
   put(bx,groundY(bx,bz)+1,bz,'barrel');if(R()<.4)put(bx,groundY(bx,bz)+2,bz,'barrel');}
  if(R()<.35)put(ox+8,groundY(ox+8,oz+8)+1,oz+8,'chest');
  for(let i=0;i<3;i++)tree(ox+1+(R()*14|0),oz+1+(R()*14|0));
 }else if(centerH>SEA+1&&city>.55){
  /* 村 */
  house(ox+2,oz+2,6,5,'planks','roof');
  if(R()<.7)house(ox+9,oz+9,5,5,'brick','roof');
  for(let i=0;i<5;i++)tree(ox+(R()*16|0),oz+(R()*16|0));
  put(ox+8,groundY(ox+8,oz+8)+1,oz+3,'barrel');
  if(R()<.5){ /* secret basement: hidden shaft + treasure room */
   const bx=ox+4,bz=oz+4,by=Math.max(8,groundY(bx,bz)-11);
   for(let y=by+3;y<groundY(bx,bz);y++)air.add(key3(bx,y,bz));
   for(let dx=-2;dx<=2;dx++)for(let dz=-2;dz<=2;dz++)for(let dy=0;dy<3;dy++){
    const edge=Math.abs(dx)===2||Math.abs(dz)===2;
    if(edge)put(bx+dx,by+dy,bz+dz,'ruin');
    else air.add(key3(bx+dx,by+dy,bz+dz));
   }
   put(bx,by,bz,'chest');put(bx+1,by,bz,'gold');
  }
  if(R()<.4)put(ox+4,groundY(ox+4,oz+4)+1,oz+4,'chest');
 }else if(centerH>SEA){
  const m=moistureAt(ox+8,oz+8);
  if(m<.30&&centerH<17){
   if(R()<.10)pyramid(ox+8,oz+8);
   for(let i=0;i<4;i++){const x=ox+(R()*16|0),z=oz+(R()*16|0),g=groundY(x,z);
    if(g>SEA)for(let y=1;y<=3;y++)put(x,g+y,z,'leaves',0x2f9e5f);}
  }else{
   const n=m>.58?11:5;
   for(let i=0;i<n;i++)tree(ox+(R()*16|0),oz+(R()*16|0),centerH>=50);
   if(R()<.5)for(let i=0;i<3;i++){const x=ox+(R()*16|0),z=oz+(R()*16|0);
    put(x,groundY(x,z)+1,z,'stone');}
   const flowerCols=[0xff6b9d,0xffd23f,0xb388ff,0xff8a5e,0xffffff];
   for(let i=0;i<9;i++){const x=ox+(R()*16|0),z=oz+(R()*16|0),g=groundY(x,z);
    if(g>SEA)put(x,g+1,z,'flower',flowerCols[R()*flowerCols.length|0]);}
  }
  if(centerH<=SEA+2&&R()<.10)lighthouse(ox+8,oz+8);
 }
 /* 金鉱脈：地下にたまに金 */
 for(let i=0;i<3;i++){const x=ox+(R()*16|0),z=oz+(R()*16|0),y=4+(R()*22|0);
  if(y<heightAt(x,z)-2)put(x,y,z,'gold');}

 /* ---------- underground: caves, ores, lava, ruins ---------- */
 const carve=(x,y,z,r=1)=>{
  for(let dx=-r;dx<=r;dx++)for(let dy=0;dy<=2;dy++)for(let dz=-r;dz<=r;dz++){
   const vx=x+dx,vy=y+dy,vz=z+dz;
   if(vy>2&&vy<heightAt(vx,vz))air.add(key3(vx,vy,vz));
  }
 };
 if(centerH>SEA&&R()<.78){
  /* entrance sinkhole + descending tunnel */
  let x=ox+3+(R()*10|0),z=oz+3+(R()*10|0),y=heightAt(x,z)-1;
  const targetY=[8,14,20,26][R()*4|0]+(R()*5|0); /* layered depths */
  let guard=0;
  while(y>targetY&&guard++<220){
   carve(x,y,z,R()<.3?1:0);
   if(R()<.55)y--;
   x=clamp(x+(R()<.5?-1:1)*(R()<.6?1:0),ox+1,ox+14);
   z=clamp(z+(R()<.5?-1:1)*(R()<.6?1:0),oz+1,oz+14);
  }
  /* horizontal branches + rooms */
  for(let b=0;b<3;b++){
   let bx=x,bz=z,by=clamp(y+(R()*5|0)-2,5,34);
   const dir=[1,0,-1,0][b%4],dirz=[0,1,0,-1][b%4];
   const len=6+(R()*9|0);
   for(let i=0;i<len;i++){
    carve(bx,by,bz,R()<.35?1:0);
    bx=clamp(bx+dir+(R()<.3?(R()<.5?1:-1):0),ox+1,ox+14);
    bz=clamp(bz+dirz+(R()<.3?(R()<.5?1:-1):0),oz+1,oz+14);
    if(R()<.25)by=clamp(by+(R()<.5?1:-1),5,36);
   }
   if(R()<.6){ /* room */
    for(let dx=-3;dx<=3;dx++)for(let dz=-3;dz<=3;dz++)for(let dy=0;dy<4;dy++)
     if(Math.abs(dx)+Math.abs(dz)<5)carve(bx+dx,by+dy,bz+dz,0);
    if(R()<.5)put(bx,by,bz,'chest');
    if(R()<.4){put(bx+2,by,bz+1,'barrel');put(bx+2,by+1,bz+1,'barrel');}
   }
  }
  /* grand cavern */
  if(R()<.38){
   const gx=ox+4+(R()*8|0),gz=oz+4+(R()*8|0),gy=6+(R()*20|0);
   for(let dx=-5;dx<=5;dx++)for(let dz=-5;dz<=5;dz++)for(let dy=0;dy<6;dy++)
    if((dx*dx)/25+(dz*dz)/25+((dy-2.5)**2)/9<1)carve(gx+dx,gy+dy,gz+dz,0);
   if(R()<.5)put(gx,gy,gz,'chest');
  }
  /* lava pool at the bottom */
  if(R()<.32){
   const lx=clamp(x+(R()*5|0)-2,ox+2,ox+13),lz=clamp(z+(R()*5|0)-2,oz+2,oz+13);
   for(let dx=-2;dx<=2;dx++)for(let dz=-2;dz<=2;dz++)
    if(Math.abs(dx)+Math.abs(dz)<4)put(lx+dx,Math.max(3,targetY-1),lz+dz,'lava');
  }
  /* ores embedded in cave walls */
  const oreKinds=['coal','coal','iron','iron','goldOre','emerald','diamond'];
  for(const k of [...air]){
   if(R()>.055)continue;
   const [vx,vy,vz]=k.split(',').map(Number);
   let kind=oreKinds[R()*oreKinds.length|0];
   if(kind==='diamond'&&vy>16)kind='iron';
   if(kind==='emerald'&&vy>24)kind='coal';
   put(vx+(R()<.5?1:-1),vy+(R()*3|0),vz,kind);
  }
 }
 /* underground ruins */
 if(centerH>SEA&&R()<.09){
  const rx=ox+4,rz=oz+4,ry=7+(R()*16|0);
  for(let dx=0;dx<8;dx++)for(let dz=0;dz<8;dz++)for(let dy=0;dy<5;dy++){
   const edge=dx===0||dx===7||dz===0||dz===7||dy===0||dy===4;
   if(edge){if(!(dz===7&&dx===4&&dy<3))put(rx+dx,ry+dy,rz+dz,'ruin');}
   else air.add(key3(rx+dx,ry+dy,rz+dz));
  }
  put(rx+3,ry+1,rz+3,'chest');put(rx+4,ry+1,rz+3,'gold');
  put(rx+5,ry+1,rz+5,'barrel');put(rx+2,ry+1,rz+5,'diamond');
 }
 genEmpireSlice(cx,cz,put,air);
 return{vox,air};
}

/* ---------- three ---------- */
const canvas=$('game');
const isTouch=matchMedia('(hover:none)').matches;
const renderer=new THREE.WebGLRenderer({canvas,antialias:true});
renderer.setPixelRatio(Math.min(devicePixelRatio,isTouch?1.6:2));
renderer.shadowMap.enabled=true;renderer.shadowMap.type=THREE.PCFSoftShadowMap;
renderer.outputColorSpace=THREE.SRGBColorSpace;
/* Unreal-style filmic rendering: ACES tone mapping + exposure */
renderer.toneMapping=THREE.ACESFilmicToneMapping;
renderer.toneMappingExposure=1.12;
const scene=new THREE.Scene();
scene.background=new THREE.Color(0x8fd3f4);
scene.fog=new THREE.FogExp2(0x8fd3f4,.0048); /* aerial perspective */
const camera=new THREE.PerspectiveCamera(72,1,.1,500);
const sun=new THREE.DirectionalLight(0xffffff,2.7);
sun.castShadow=true;sun.shadow.mapSize.set(isTouch?1024:2048,isTouch?1024:2048);
Object.assign(sun.shadow.camera,{left:-70,right:70,top:70,bottom:-70,near:1,far:220});
sun.shadow.bias=-0.0004;sun.shadow.normalBias=.6;sun.shadow.radius=4;
const hemiLight=new THREE.HemisphereLight(0xcfe8ff,0x6a5138,1.1);
scene.add(sun,sun.target,hemiLight);
/* gradient sky dome (zenith -> horizon), follows the player */
const skyDome=new THREE.Mesh(new THREE.SphereGeometry(420,24,14),
 new THREE.ShaderMaterial({side:THREE.BackSide,depthWrite:false,fog:false,
  uniforms:{top:{value:new THREE.Color(0x2f7fd0)},bottom:{value:new THREE.Color(0xcfe8f7)}},
  vertexShader:'varying vec3 vP;void main(){vP=position;gl_Position=projectionMatrix*modelViewMatrix*vec4(position,1.0);}',
  fragmentShader:'uniform vec3 top;uniform vec3 bottom;varying vec3 vP;'+
   'void main(){float h=normalize(vP).y;float t=pow(max(h,0.0),0.55);'+
   'gl_FragColor=vec4(mix(bottom,top,t),1.0);}'}));
scene.add(skyDome);

function noiseTex(){
 const c=document.createElement('canvas');c.width=c.height=64;const x=c.getContext('2d');
 x.fillStyle='#f4f4f4';x.fillRect(0,0,64,64);
 for(let i=0;i<900;i++){const g=170+Math.random()*80|0;
  x.fillStyle=`rgba(${g},${g},${g},.5)`;x.fillRect(Math.random()*64,Math.random()*64,2,2);}
 x.strokeStyle='rgba(0,0,0,.18)';x.strokeRect(0,0,64,64);
 const t=new THREE.CanvasTexture(c);t.colorSpace=THREE.SRGBColorSpace;return t;
}
const boxGeo=new THREE.BoxGeometry(1,1,1);
const rockGeo=new THREE.IcosahedronGeometry(.55,0); /* irregular rock fragment, not a cube */
const voxMat=new THREE.MeshStandardMaterial({map:noiseTex(),roughness:.93});
const worldGroup=new THREE.Group();scene.add(worldGroup);

/* water: only where the land is naturally below sea level (oceans/lakes).
   Digging inland must NOT flood — underground is caves, bedrock, magma. */
const waterMat=new THREE.MeshStandardMaterial({color:0x1d7fd4,transparent:true,opacity:.72,roughness:.25,metalness:.1});

/* clouds */
const clouds=new THREE.InstancedMesh(new THREE.SphereGeometry(1,10,7),
 new THREE.MeshStandardMaterial({color:0xffffff,transparent:true,opacity:.85,roughness:1}),90);
{const m=new THREE.Matrix4(),q=new THREE.Quaternion(),s=new THREE.Vector3(),p=new THREE.Vector3();
 for(let i=0;i<90;i++){p.set(rand(-220,220),rand(52,68),rand(-220,220));
  s.set(rand(9,26),rand(1.4,2.6),rand(6,15));m.compose(p,q,s);clouds.setMatrixAt(i,m);}}
scene.add(clouds);

/* stars (night) */
const starGeo=new THREE.BufferGeometry();
{const pts=[];for(let i=0;i<900;i++){
 const a=rand(0,6.28),e=Math.acos(rand(0,1)),r=380;
 pts.push(Math.cos(a)*Math.sin(e)*r,Math.cos(e)*r,Math.sin(a)*Math.sin(e)*r);}
 starGeo.setAttribute('position',new THREE.Float32BufferAttribute(pts,3));}
const stars=new THREE.Points(starGeo,new THREE.PointsMaterial(
 {color:0xffffff,size:1.6,sizeAttenuation:false,transparent:true,opacity:0}));
stars.frustumCulled=false;scene.add(stars);


/* ---------- chunks ---------- */
const chunks=new Map();           /* "cx,cz" -> {cx,cz,vox,mesh} */
const chunkKey=(cx,cz)=>cx+','+cz;
const chunkOf=(x,z)=>[Math.floor(x/CHUNK),Math.floor(z/CHUNK)];

function topYAt(x,z){
 let y=heightAt(x,z);
 while(y>0&&removed.has(key3(x,y,z)))y--;
 return y;
}
function voxelAt(x,y,z){
 if(y<0||removed.has(key3(x,y,z)))return null;
 const [cx,cz]=chunkOf(x,z),ch=chunks.get(chunkKey(cx,cz));
 if(ch){if(ch.air.has(key3(x,y,z))&&!ch.vox.has(key3(x,y,z)))return null;
  const v=ch.vox.get(key3(x,y,z));if(v)return v;}
 const h=heightAt(x,z);
 if(y<=h)return{x,y,z,kind:terrainKind(x,y,z,h)};
 return null;
}
const isSolid=(x,y,z)=>!!voxelAt(x,y,z);

/* ---------- baked per-voxel lighting ----------
   Darkness is a property of each place, not of the whole screen:
   under a tree is mild shade, inside a house is dim, deep rock is near black,
   and the surface seen from a cave mouth stays bright. */
const lightCache=new Map();
function lightAt(x,y,z){
 const k=key3(x,y,z),hit=lightCache.get(k);
 if(hit)return hit;
 let level;
 const top=topYAt(x,z);
 if(y>=top)level=1;
 else{
  let cover=0;
  for(let yy=y+1;yy<=Math.min(top+4,y+10);yy++){ /* cover beyond 10m is darkness anyway */
   const v=voxelAt(x,yy,z);
   if(!v)continue;
   cover+=v.kind==='leaves'?.35:v.kind==='glass'?.15:1;
   if(cover>6)break;
  }
  level=Math.max(.035,Math.pow(.42,cover));
 }
 let warm=0;
 for(const [tx,ty,tz] of S.placedTorches){
   const d=Math.hypot(tx-x,ty-y,tz-z);
   if(d<13){const add=(1-d/13)*.95;level=Math.min(1.15,level+add);warm=Math.max(warm,add);}
  }
 const out=[level,Math.min(1,warm)];
 if(lightCache.size>60000)lightCache.clear();
 lightCache.set(k,out);
 return out;
}
/* smooth terrain: continuous heightfield surface with smooth normals.
   The world is not made of cubes; only the destruction logic uses a grid. */
function smoothTopY(x,z){
 let sum=0,w=0;
 for(let dx=-1;dx<=1;dx++)for(let dz=-1;dz<=1;dz++){
  const weight=(dx===0&&dz===0)?4:(dx===0||dz===0)?2:1;
  sum+=(topYAt(x+dx,z+dz)+1)*weight;w+=weight;
 }
 return sum/w;
}
const terrainMat=new THREE.MeshStandardMaterial({vertexColors:true,roughness:.95,metalness:0});
function buildTerrainMesh(ch){
 if(ch.terrainMesh){worldGroup.remove(ch.terrainMesh);
  ch.terrainMesh.geometry.dispose();ch.terrainMesh=null;}
 const ox=ch.cx*CHUNK,oz=ch.cz*CHUNK,N=CHUNK;
 const pos=[],col=[],idx=[];
 const c=new THREE.Color();
 for(let iz=0;iz<=N;iz++)for(let ix=0;ix<=N;ix++){
  const x=ox+ix,z=oz+iz;
  const y=smoothTopY(x,z);
  pos.push(x,y,z);
  const h=heightAt(x,z),top=topYAt(x,z);
  const kind=terrainKind(x,top,z,h);
  const slope=Math.abs(smoothTopY(x+1,z)-smoothTopY(x-1,z))
             +Math.abs(smoothTopY(x,z+1)-smoothTopY(x,z-1));
  c.set(slope>1.6?KIND_COLOR.stone:KIND_COLOR[kind]);
  const lv=lightAt(x,top,z)[0];
  c.multiplyScalar((.9+hash2(x*3,z*3)*.16)*Math.max(.1,lv));
  col.push(c.r,c.g,c.b);
 }
 for(let iz=0;iz<N;iz++)for(let ix=0;ix<N;ix++){
  const a=iz*(N+1)+ix,b=a+1,d=a+N+1,e=d+1;
  idx.push(a,d,b,b,d,e);
 }
 const geo=new THREE.BufferGeometry();
 geo.setAttribute('position',new THREE.Float32BufferAttribute(pos,3));
 geo.setAttribute('color',new THREE.Float32BufferAttribute(col,3));
 geo.setIndex(idx);
 geo.computeVertexNormals();
 const mesh=new THREE.Mesh(geo,terrainMat);
 mesh.castShadow=true;mesh.receiveShadow=true;
 ch.terrainMesh=mesh;worldGroup.add(mesh);
}
function buildChunkMesh(ch){
 buildTerrainMesh(ch);
 const list=[];
 const ox=ch.cx*CHUNK,oz=ch.cz*CHUNK;
 /* surface is the smooth heightfield; cubes remain only underground */
 for(const v of ch.vox.values())
  if(!removed.has(key3(v.x,v.y,v.z)))list.push(v);
 /* underground: render solid voxels exposed to caves / dug-out spaces */
 const seen=new Set(list.map(v=>key3(v.x,v.y,v.z)));
 const exposed=(x,y,z)=>{
  const k=key3(x,y,z);
  if(seen.has(k)||removed.has(k))return;
  const v=voxelAt(x,y,z);if(!v)return;
  seen.add(k);list.push({x,y,z,color:v.color??KIND_COLOR[v.kind]});
 };
 const airKeys=[...ch.air,...(removedByChunk.get(chunkKey(ch.cx,ch.cz))||[])];
 for(const k of airKeys){
  const [x,y,z]=k.split(',').map(Number);
  exposed(x+1,y,z);exposed(x-1,y,z);exposed(x,y+1,z);
  exposed(x,y-1,z);exposed(x,y,z+1);exposed(x,y,z-1);
 }
 if(ch.mesh){worldGroup.remove(ch.mesh);ch.mesh.dispose();}
 if(!list.length){ch.mesh=null;return;}
 const mesh=new THREE.InstancedMesh(boxGeo,voxMat,list.length);
 const m=new THREE.Matrix4(),col=new THREE.Color();
 list.forEach((v,i)=>{
  m.makeTranslation(v.x+.5,v.y+.5,v.z+.5);mesh.setMatrixAt(i,m);
  const shade=.92+hash2(v.x*3+v.y,v.z*3)*.14;
  const [lv,warm]=lightAt(v.x,v.y,v.z);
  col.set(v.color).multiplyScalar(shade*lv);
  if(warm>0)col.lerp(new THREE.Color(0xff9a3f),warm*.28);
  mesh.setColorAt(i,col);
 });
 mesh.castShadow=true;mesh.receiveShadow=true;
 mesh.instanceMatrix.needsUpdate=true;
 if(mesh.instanceColor)mesh.instanceColor.needsUpdate=true;
 ch.mesh=mesh;worldGroup.add(mesh);
}
function ensureChunk(cx,cz){
 const k=chunkKey(cx,cz);
 if(chunks.has(k))return chunks.get(k);
 const gen=genStructures(cx,cz);
 const ch={cx,cz,vox:gen.vox,air:gen.air,mesh:null};
 chunks.set(k,ch);buildChunkMesh(ch);seedChunkFluids(ch);
 return ch;
}
function streamChunks(px,pz,budget=3){
 const [pcx,pcz]=chunkOf(px,pz);
 const missing=[];
 for(let dx=-RENDER_R;dx<=RENDER_R;dx++)for(let dz=-RENDER_R;dz<=RENDER_R;dz++){
  const cx=pcx+dx,cz=pcz+dz;
  if(!chunks.has(chunkKey(cx,cz)))missing.push([dx*dx+dz*dz,cx,cz]);
 }
 missing.sort((a,b)=>a[0]-b[0]);
 missing.slice(0,budget).forEach(([,cx,cz])=>ensureChunk(cx,cz));
 for(const [k,ch] of chunks)
  if(Math.abs(ch.cx-pcx)>RENDER_R+1||Math.abs(ch.cz-pcz)>RENDER_R+1){
   if(ch.mesh){worldGroup.remove(ch.mesh);ch.mesh.dispose();}
   if(ch.terrainMesh){worldGroup.remove(ch.terrainMesh);ch.terrainMesh.geometry.dispose();}
   chunks.delete(k);
  }
 return missing.length;
}
function groundHeightAt(x,z,fromY=200){
 const xi=Math.floor(x),zi=Math.floor(z);
 const start=Math.min(Math.floor(fromY),Math.max(heightAt(xi,zi)+40,60));
 for(let y=start;y>=0;y--)if(voxelAt(xi,y,zi))return y+1;
 return 1;
}

/* ---------- fluid simulation (cellular automata water & lava) ---------- */
const waterCells=new Map();   /* key -> {x,y,z,level,source} level 1..8 */
const lavaCells=new Map();
const FLUID_MAX=9000;
function addFluid(map,x,y,z,level,source=false){
 const k=key3(x,y,z),cur=map.get(k);
 if(cur){cur.level=Math.max(cur.level,level);cur.source=cur.source||source;}
 else if(map.size<FLUID_MAX)map.set(k,{x,y,z,level,source});
}
function seedChunkFluids(ch){
 const ox=ch.cx*CHUNK,oz=ch.cz*CHUNK;let tiles=0;
 for(let x=ox;x<ox+CHUNK;x++)for(let z=oz;z<oz+CHUNK;z++)
  if(heightAt(x,z)<SEA){addFluid(waterCells,x,SEA,z,8,true);tiles++;}
 ch.waterTiles=tiles;
 for(const v of ch.vox.values())
  if(v.kind==='lava')addFluid(lavaCells,v.x,v.y,v.z,8,true);
}
function fluidStep(map,spreadChance=1){
 const cells=[...map.values()]
  .filter(c=>Math.abs(c.x-player.pos.x)<95&&Math.abs(c.z-player.pos.z)<95);
 /* shuffle so flow has no directional bias */
 for(let i=cells.length-1;i>0;i--){const j=Math.random()*(i+1)|0;[cells[i],cells[j]]=[cells[j],cells[i]];}
 for(const c of cells){
  if(c.level<=0)continue;
  if(c.source)c.level=8;
  const belowSolid=voxelAt(c.x,c.y-1,c.z);
  const below=map.get(key3(c.x,c.y-1,c.z));
  if(!belowSolid&&(!below||below.level<8)){
   const move=Math.min(c.level,8-(below?below.level:0));
   if(move>0){addFluid(map,c.x,c.y-1,c.z,(below?below.level:0)+move);
    if(!c.source)c.level-=move;continue;}
  }
  if(c.level<=1)continue;
  const dirs=[[1,0],[-1,0],[0,1],[0,-1]].sort(()=>Math.random()-.5);
  for(const [dx,dz] of dirs){
   if(Math.random()>spreadChance)continue;
   const nx=c.x+dx,nz=c.z+dz;
   if(voxelAt(nx,c.y,nz))continue;
   const n=map.get(key3(nx,c.y,nz));
   const nLevel=n?n.level:0;
   if(nLevel<c.level-1){
    const move=Math.max(1,Math.floor((c.level-nLevel)/2));
    addFluid(map,nx,c.y,nz,nLevel+move);
    if(!c.source)c.level-=move;
    if(c.level<=1)break;
   }
  }
 }
 for(const [k,c] of map){
  if(c.level<=0&&!c.source)map.delete(k);
  else if(Math.abs(c.x-player.pos.x)>150||Math.abs(c.z-player.pos.z)>150)map.delete(k);
 }
}
const waterMesh=new THREE.InstancedMesh(boxGeo,waterMat,7000);
waterMesh.count=0;waterMesh.frustumCulled=false;scene.add(waterMesh);
const lavaMesh=new THREE.InstancedMesh(boxGeo,
 new THREE.MeshStandardMaterial({color:0xff5a00,emissive:0xcc3300,emissiveIntensity:.9,roughness:.4}),2000);
lavaMesh.count=0;lavaMesh.frustumCulled=false;scene.add(lavaMesh);
function renderFluids(){
 const m=new THREE.Matrix4(),q=new THREE.Quaternion(),pv=new THREE.Vector3(),sv=new THREE.Vector3();
 let i=0;
 for(const c of waterCells.values()){
  if(i>=7000)break;
  if(Math.abs(c.x-player.pos.x)>95||Math.abs(c.z-player.pos.z)>95)continue;
  const h=c.level/8;
  pv.set(c.x+.5,c.y+h/2,c.z+.5);sv.set(1,h,1);
  m.compose(pv,q,sv);waterMesh.setMatrixAt(i++,m);
 }
 waterMesh.count=i;waterMesh.instanceMatrix.needsUpdate=true;
 i=0;
 for(const c of lavaCells.values()){
  if(i>=2000)break;
  if(Math.abs(c.x-player.pos.x)>95||Math.abs(c.z-player.pos.z)>95)continue;
  const h=c.level/8;
  pv.set(c.x+.5,c.y+h/2,c.z+.5);sv.set(1,h,1);
  m.compose(pv,q,sv);lavaMesh.setMatrixAt(i++,m);
 }
 lavaMesh.count=i;lavaMesh.instanceMatrix.needsUpdate=true;
}
function coolLava(){
 for(const [k,c] of [...lavaCells]){
  const nearWater=[[1,0,0],[-1,0,0],[0,1,0],[0,-1,0],[0,0,1],[0,0,-1]]
   .some(([dx,dy,dz])=>waterCells.has(key3(c.x+dx,c.y+dy,c.z+dz)));
  if(!nearWater||c.source)continue;
  lavaCells.delete(k);
  const [cx,cz]=chunkOf(c.x,c.z),ch=chunks.get(chunkKey(cx,cz));
  if(ch&&!voxelAt(c.x,c.y,c.z)){
   ch.vox.set(k,{x:c.x,y:c.y,z:c.z,kind:'stone',color:0x3a3a42});
   removed.delete(k);buildChunkMesh(ch);
  }
  spawnParticles(new THREE.Vector3(c.x+.5,c.y+1,c.z+.5),16,4,0xffffff);
 }
}


/* ---------- debris & particles ---------- */
const DEBRIS_MAX=700;
const debrisMesh=new THREE.InstancedMesh(rockGeo,
 new THREE.MeshStandardMaterial({map:voxMat.map,roughness:.95}),DEBRIS_MAX);
debrisMesh.castShadow=true;debrisMesh.count=0;scene.add(debrisMesh);
let debris=[];
const RESTITUTION={sand:.08,grass:.15,dirt:.12,leaves:.2,wood:.35,planks:.35,brick:.28,
 concrete:.3,glass:.15,steel:.5,stone:.38,snow:.05,roof:.3,asphalt:.25,gold:.45,bedrock:.4};
function spawnDebris(x,y,z,color,force=7,kind='stone'){
 if(debris.length>=DEBRIS_MAX)debris.splice(0,debris.length-DEBRIS_MAX+1);
 debris.push({p:new THREE.Vector3(x+.5,y+.5,z+.5),
  v:new THREE.Vector3(rand(-1,1),rand(.4,1.5),rand(-1,1)).normalize().multiplyScalar(rand(force*.4,force)),
  q:new THREE.Quaternion(),av:new THREE.Vector3(rand(-6,6),rand(-6,6),rand(-6,6)),
  s:rand(.26,.5),dims:[rand(.55,1.25),rand(.45,.95),rand(.55,1.25)],
  color,life:rand(4,7),rest:RESTITUTION[kind]??.3,sleep:false});
}
const P_MAX=1200,pPos=new Float32Array(P_MAX*3),pVel=[],pLife=new Float32Array(P_MAX);
let pHead=0;
const pGeo=new THREE.BufferGeometry();
pGeo.setAttribute('position',new THREE.BufferAttribute(pPos,3));
const points=new THREE.Points(pGeo,new THREE.PointsMaterial({color:0xe8dcc0,size:.22,transparent:true,opacity:.9}));
points.frustumCulled=false;scene.add(points);
for(let i=0;i<P_MAX;i++){pPos[i*3+1]=-100;pVel.push(new THREE.Vector3());}
function spawnParticles(pos,n=24,speed=7,color=0xe8dcc0){
 points.material.color.set(color);
 for(let i=0;i<n;i++){const j=pHead;pHead=(pHead+1)%P_MAX;
  pPos.set([pos.x,pos.y,pos.z],j*3);
  pVel[j].set(rand(-1,1),rand(-.2,1.2),rand(-1,1)).normalize().multiplyScalar(rand(speed*.3,speed));
  pLife[j]=rand(.5,1.1);}
}

/* ---------- player ---------- */
function findSpawn(){
 for(let r=0;r<600;r+=8)for(let a=0;a<12;a++){
  const x=Math.cos(a/12*6.28)*r,z=Math.sin(a/12*6.28)*r,h=heightAt(x|0,z|0);
  const b=biomeAt(x|0,z|0,h);
  if(h>SEA+1&&h<47&&['草原','森','村'].includes(b))return{x:x+.5,z:z+.5,y:h+2};
 }
 return{x:.5,z:.5,y:heightAt(0,0)+2};
}
const spawn=S.pos||findSpawn();
const player={hp:100,pos:new THREE.Vector3(spawn.x,spawn.y,spawn.z),vel:new THREE.Vector3(),
 yaw:rand(0,6.28),pitch:-.08,onGround:false};
const keys={};let joy={x:0,y:0},smashing=false,jumpHeld=false;
let shake=0,swing=0,combo=0,comboUntil=0,lastSmash=0,autoAcc=0,transitioning=false;

function damage(amount,cause){
 if(transitioning||amount<=0)return;
 player.hp-=amount;shake=Math.min(2,shake+.7);
 popup(`💥 ${cause}ダメージ！`);
 if(player.hp<=0){
  const lost=Math.floor(S.money*.1);S.money-=lost;player.hp=100;
  const sp=findSpawn();player.pos.set(sp.x,sp.y,sp.z);player.vel.set(0,0,0);
  banner(`やられた…\n${fmt(lost)} 落として復活`);
  streamChunks(player.pos.x,player.pos.z,999);
 }
 updateHUD();
}
function movePlayer(dt){
 const speed=(keys.ShiftLeft||keys.ShiftRight?11.5:7)*(1+S.skills.boots*.16);
 let f=(keys.KeyW?1:0)-(keys.KeyS?1:0)-joy.y;
 let s=(keys.KeyD?1:0)-(keys.KeyA?1:0)+joy.x;
 const len=Math.hypot(f,s);if(len>1){f/=len;s/=len;}
 const sin=Math.sin(player.yaw),cos=Math.cos(player.yaw);
 const vx=(-sin*f+cos*s)*speed,vz=(-cos*f-sin*s)*speed;
 const inWater=waterCells.has(key3(Math.floor(player.pos.x),Math.floor(player.pos.y),Math.floor(player.pos.z)))||(player.pos.y<SEA+.6&&heightAt(Math.floor(player.pos.x),Math.floor(player.pos.z))<SEA);
 player.vel.y=Math.max(-34,player.vel.y+(inWater?-7:-27)*dt);
 if(inWater)player.vel.y=clamp(player.vel.y,-3.5,3.5);
 if(jumpHeld||keys.Space){
  if(player.onGround&&!inWater){player.vel.y=9.2;player.onGround=false;}
  else if(inWater)player.vel.y=3.2;
  else if(S.skills.jet>0)player.vel.y=Math.min(player.vel.y+34*dt*(0.7+S.skills.jet*.22),7+S.skills.jet*1.6);
 }
 const tryMove=(nx,nz)=>{
  /* wall if the target column rises more than a step above the feet */
  const g=groundHeightAt(nx,nz,player.pos.y+1.25);
  if(g>player.pos.y+1.25&&player.vel.y<=2)return false;
  player.pos.x=nx;player.pos.z=nz;return true;
 };
 const prevX=player.pos.x,prevZ=player.pos.z,prevY=player.pos.y;
 tryMove(player.pos.x+vx*dt,player.pos.z);
 tryMove(player.pos.x,player.pos.z+vz*dt);
 player.pos.y+=player.vel.y*dt;
 let g=groundHeightAt(player.pos.x,player.pos.z,prevY+.4);
 const pile=pileTopAt(player.pos.x,player.pos.z);
 if(pile>g&&pile<=prevY+1.3)g=pile;
 if(player.vel.y<=0&&player.pos.y<=g&&prevY>=g-1.3){
  if(!player.onGround&&player.vel.y<-17)damage((-player.vel.y-17)*2.2,'落下');
  player.pos.y=g;player.vel.y=0;player.onGround=true;}
 else{
  player.onGround=false;
  /* embedded in solid rock: step back out, never snap to the surface */
  if(voxelAt(Math.floor(player.pos.x),Math.floor(player.pos.y+.2),Math.floor(player.pos.z))){
   player.pos.x=prevX;player.pos.z=prevZ;
   if(voxelAt(Math.floor(player.pos.x),Math.floor(player.pos.y+.2),Math.floor(player.pos.z)))
    player.pos.y=prevY;
  }
 }
 if(player.pos.y<3)player.pos.y=3;
}

/* ---------- destruction ---------- */
const moneyMul=()=>(1+S.skills.money*.3)*Math.pow(3,S.ng);
const blastMul=()=>1+S.skills.blast*.14;
function banner(text){
 const b=$('banner');b.innerText=text;b.classList.remove('hidden');
 b.style.animation='none';void b.offsetWidth;b.style.animation='';
 clearTimeout(banner.t);banner.t=setTimeout(()=>b.classList.add('hidden'),1700);
}
function popup(text,crit=false){
 const el=document.createElement('div');el.className='popup'+(crit?' crit':'');el.textContent=text;
 el.style.left=rand(40,58)+'%';el.style.top=rand(36,52)+'%';el.style.fontSize=rand(17,25)+'px';
 $('popups').appendChild(el);setTimeout(()=>el.remove(),950);
}
function scaleTitle(){
 let t=MILESTONES[0][1];
 for(const [n,name] of MILESTONES)if(S.destroyed>=n)t=name;
 return t;
}
function updateHUD(){
 $('money').textContent=fmt(S.money);
 $('destroyed').textContent=`壊した塊 ${S.destroyed.toLocaleString()}　${'❤️'.repeat(Math.ceil(player.hp/20))}${'🖤'.repeat(5-Math.ceil(player.hp/20))}`;
 $('scaleTitle').textContent=scaleTitle()+(S.ng?`（${S.ng+1}周目）`:'');
 const xi=Math.floor(player.pos.x),zi=Math.floor(player.pos.z);
 const underground=player.pos.y<heightAt(xi,zi)-4;
 const empireDist=Math.hypot(player.pos.x-EMPIRE_FIXED.x,player.pos.z-EMPIRE_FIXED.z);
 $('place').textContent=`${underground?'地下洞窟':biomeAt(xi,zi,heightAt(xi,zi))}　座標 ${xi}, ${zi}　高度 ${Math.floor(player.pos.y)}m`;
 const t=TOOLS[S.tool];
 $('toolIcon').textContent=t.icon;$('toolName').textContent=t.name;
 $('toolPower').textContent=`破壊範囲 ${t.radius.toFixed(1)}m　届く距離 ${t.range}m`;
 $('shopMoney').textContent=fmt(S.money);
 const tb=$('torchBtn');if(tb)tb.textContent=`🔥 松明 ×${S.torches}`;
 const canBuy=TOOLS.some((t,i)=>!S.owned.includes(i)&&S.money>=t.cost)||
  SKILLS.some(s=>S.skills[s.id]<s.max&&S.money>=skillCost(s)&&!lampLocked(s));
 $('shopBtn').classList.toggle('affordable',canBuy);
 $('earthBtn').classList.toggle('hidden',!(S.tool===TOOLS.length-1&&!S.earthDone));
}
const skillCost=s=>Math.floor(s.base*Math.pow(s.growth,S.skills[s.id]));
const lampLocked=s=>s.id==='lamp'&&S.skills.lamp===0&&!S.owned.includes(LAMP_UNLOCK_TOOL);

/* ---------- rubble: blocks shatter into small fragments that pile up ----------
   A destroyed block does NOT come back as a block. It breaks into small
   fragments (0.25-0.5m) that fly, land, and accumulate into piles with an
   angle of repose. Piles slump when too steep, shift under the player's
   feet, can be climbed, and can be smashed again. */
const rubblePieces=[];               /* {x,y,z,s,color,rx,ry,rz} settled fragments */
const pileHeight=new Map();          /* "x,z" -> pile surface height (world y) */
const PILE_MAX=14000;
function pileTopAt(x,z){
 return pileHeight.get(Math.floor(x)+','+Math.floor(z))||0;
}
function settleFragment(fx,fy,fz,size,color,dims=[1,.8,1],quat=null){
 /* roll downhill until the slope is gentle enough (angle of repose) */
 let x=fx,z=fz;
 for(let guard=0;guard<24;guard++){
  const cx=Math.floor(x),cz=Math.floor(z);
  const ground=groundHeightAt(x,z,fy+3);
  const myTop=Math.max(ground,pileTopAt(x,z));
  let best=null,bestTop=myTop-.55;
  for(const [dx,dz] of [[1,0],[-1,0],[0,1],[0,-1]]){
   const nx=cx+dx+.5,nz=cz+dz+.5;
   const nTop=Math.max(groundHeightAt(nx,nz,myTop+2),pileTopAt(nx,nz));
   if(nTop<bestTop){bestTop=nTop;best=[nx,nz];}
  }
  if(!best)break;
  x=best[0]+rand(-.3,.3);z=best[1]+rand(-.3,.3);
 }
 const ground=groundHeightAt(x,z,fy+3);
 const base=Math.max(ground,pileTopAt(x,z));
 const y=base+size/2;
 rubblePieces.push({x,y,z,s:size,dims,color,
  q:quat?quat.clone():new THREE.Quaternion().setFromEuler(
   new THREE.Euler(rand(0,3.14),rand(0,3.14),rand(0,3.14)))});
 pileHeight.set(Math.floor(x)+','+Math.floor(z),base+size*.62);
 if(rubblePieces.length>PILE_MAX)rubblePieces.splice(0,rubblePieces.length-PILE_MAX);
 rubbleDirty=true;
}
let rubbleMesh=null,rubbleDirty=true;
function renderRubble(){
 if(!rubbleMesh){
  rubbleMesh=new THREE.InstancedMesh(rockGeo,voxMat,PILE_MAX);
  rubbleMesh.frustumCulled=false;rubbleMesh.castShadow=true;
  rubbleMesh.receiveShadow=true;scene.add(rubbleMesh);
 }
 if(!rubbleDirty)return;
 rubbleDirty=false;
 const m=new THREE.Matrix4(),q=new THREE.Quaternion(),
  e=new THREE.Euler(),pv=new THREE.Vector3(),sv=new THREE.Vector3(),
  col=new THREE.Color();
 let i=0;
 for(const f of rubblePieces){
  if(Math.abs(f.x-player.pos.x)>85||Math.abs(f.z-player.pos.z)>85)continue;
  if(i>=PILE_MAX)break;
  q.copy(f.q);
  pv.set(f.x,f.y,f.z);sv.set(f.s*f.dims[0],f.s*f.dims[1],f.s*f.dims[2]);
  m.compose(pv,q,sv);rubbleMesh.setMatrixAt(i,m);
  const lv=lightAt(Math.floor(f.x),Math.floor(f.y),Math.floor(f.z))[0];
  rubbleMesh.setColorAt(i,col.set(f.color).multiplyScalar(Math.max(.12,lv)));
  i++;
 }
 rubbleMesh.count=i;
 rubbleMesh.instanceMatrix.needsUpdate=true;
 if(rubbleMesh.instanceColor)rubbleMesh.instanceColor.needsUpdate=true;
}
/* stepping on a pile makes fragments shift and the pile slump */
let rubbleTimer=0;
function updateRubble(dt){
 renderRubble();
 rubbleTimer-=dt;
 if(rubbleTimer>0)return;
 rubbleTimer=.25;
 const px=player.pos.x,pz=player.pos.z;
 const top=pileTopAt(px,pz);
 if(top>0&&player.onGround&&Math.abs(player.pos.y-top)<1.2&&Math.random()<.7){
  let shifted=0;
  for(const f of rubblePieces){
   if(shifted>=5)break;
   if(Math.hypot(f.x-px,f.z-pz)<1.1&&f.y>top-1){
    f.x+=rand(-1,1)*.8;f.z+=rand(-1,1)*.8;
    f.y=Math.max(groundHeightAt(f.x,f.z,f.y+2),pileTopAt(f.x,f.z))+f.s/2;
    shifted++;
   }
  }
  if(shifted){
   pileHeight.set(Math.floor(px)+','+Math.floor(pz),Math.max(0,top-.18));
   rubbleDirty=true;sound(3);shake=Math.min(2,shake+.12);
  }
 }
}

/* falling rigid bodies (building sections that lost support) */
const fallingBodies=[];let fallingTotal=0;
function spawnFallingBody(voxels){
 if(!voxels.length)return;
 const center=new THREE.Vector3();
 voxels.forEach(v=>center.add(new THREE.Vector3(v.x+.5,v.y+.5,v.z+.5)));
 center.multiplyScalar(1/voxels.length);
 const mesh=new THREE.InstancedMesh(boxGeo,voxMat,voxels.length);
 const m=new THREE.Matrix4(),col=new THREE.Color();
 const rel=voxels.map((v,i)=>{
  const dx=v.x+.5-center.x,dy=v.y+.5-center.y,dz=v.z+.5-center.z;
  m.makeTranslation(dx,dy,dz);mesh.setMatrixAt(i,m);
  mesh.setColorAt(i,col.set(v.color));
  return{dx,dy,dz,color:v.color,kind:v.kind};
 });
 mesh.castShadow=true;mesh.position.copy(center);scene.add(mesh);
 const halfH=Math.max(...rel.map(v=>-v.dy))+.5;
 fallingTotal++;
 fallingBodies.push({mesh,voxels:rel,pos:center,vel:new THREE.Vector3(rand(-.4,.4),0,rand(-.4,.4)),
  rot:0,rotVel:rand(-.35,.35),halfH});
}

/* unsupported structure voxels collapse (buildings fall when base is gone) */
function collapseChunk(ch,earnRef){
 const alive=[...ch.vox.values()].filter(v=>!removed.has(key3(v.x,v.y,v.z)));
 if(!alive.length)return;
 const byKey=new Map(alive.map(v=>[key3(v.x,v.y,v.z),v]));
 /* structural support: vertical columns carry load, horizontal span is limited.
    Sever the base and everything too far from remaining support falls. */
 const supported=new Map(),queue=[];
 for(const v of alive)
  if(v.y-1<=topYAt(v.x,v.z)){supported.set(key3(v.x,v.y,v.z),0);queue.push(v);}
 while(queue.length){
  const v=queue.shift(),d=supported.get(key3(v.x,v.y,v.z));
  for(const [dx,dy,dz] of [[1,0,0],[-1,0,0],[0,1,0],[0,-1,0],[0,0,1],[0,0,-1]]){
   const k=key3(v.x+dx,v.y+dy,v.z+dz);
   if(!byKey.has(k))continue;
   const nd=dy!==0?d:d+1;                 /* sideways load path costs span */
   if(nd>7)continue;
   if(!supported.has(k)||supported.get(k)>nd){
    supported.set(k,nd);queue.push(byKey.get(k));
   }
  }
 }
 let fell=0;
 const unsupported=alive.filter(v=>!supported.has(key3(v.x,v.y,v.z)));
 const unByKey=new Map(unsupported.map(v=>[key3(v.x,v.y,v.z),v]));
 const seen=new Set();
 for(const v of unsupported){
  const k0=key3(v.x,v.y,v.z);
  if(seen.has(k0))continue;
  const comp=[],stack=[v];seen.add(k0);
  while(stack.length){
   const cur=stack.pop();comp.push(cur);
   for(const [dx,dy,dz] of [[1,0,0],[-1,0,0],[0,1,0],[0,-1,0],[0,0,1],[0,0,-1]]){
    const k=key3(cur.x+dx,cur.y+dy,cur.z+dz);
    if(unByKey.has(k)&&!seen.has(k)){seen.add(k);stack.push(unByKey.get(k));}
   }
  }
  for(const u of comp){
   addRemoved(u.x,u.y,u.z);fell++;
   earnRef.amount+=(VALUE[u.kind]||5)*.5*moneyMul();
  }
  if(comp.length>=5)spawnFallingBody(comp);       /* falls as one rigid body */
  else comp.forEach(u=>spawnDebris(u.x,u.y,u.z,u.color,3.5,u.kind));
 }
 if(fell){S.destroyed+=fell;earnRef.fell=(earnRef.fell||0)+fell;}
}

let AC=null;
function sound(kind=0){
 if(!S.sound)return;
 try{
  AC=AC||new(window.AudioContext||window.webkitAudioContext)();
  if(AC.state==='suspended')AC.resume();
  const t=AC.currentTime,osc=AC.createOscillator(),g=AC.createGain();
  osc.type='sine';osc.frequency.setValueAtTime(150+kind*30,t);
  osc.frequency.exponentialRampToValueAtTime(42,t+.22);
  g.gain.setValueAtTime(clamp(.14+kind*.035,0,.5),t);
  g.gain.exponentialRampToValueAtTime(.001,t+.28);
  osc.connect(g).connect(AC.destination);osc.start(t);osc.stop(t+.3);
  const len=AC.sampleRate*.16,buf=AC.createBuffer(1,len,AC.sampleRate),d=buf.getChannelData(0);
  for(let i=0;i<len;i++)d[i]=(Math.random()*2-1)*(1-i/len);
  const src=AC.createBufferSource();src.buffer=buf;
  const f=AC.createBiquadFilter();f.type='lowpass';f.frequency.value=900+kind*260;
  const ng=AC.createGain();ng.gain.value=.24;
  src.connect(f).connect(ng).connect(AC.destination);src.start(t);
 }catch(e){}
}

function aimPoint(range){
 const dir=new THREE.Vector3();camera.getWorldDirection(dir);
 const origin=camera.position.clone();
 for(let d=0;d<range;d+=.22){
  const p=origin.clone().addScaledVector(dir,d);
  const v=voxelAt(Math.floor(p.x),Math.floor(p.y),Math.floor(p.z));
  if(v)return{point:p,voxel:v};
 }
 return null;
}
const pendingExplosions=[];
let lastBlast={pos:new THREE.Vector3(0,-99,0),time:-9};
function destroySphere(c,radius,crit=false,comboMul=1){
 const r2=radius*radius,affected=new Set();let count=0,earn=0;
 const x0=Math.floor(c.x-radius),x1=Math.floor(c.x+radius);
 const y0=Math.max(0,Math.floor(c.y-radius)),y1=Math.floor(c.y+radius);
 const z0=Math.floor(c.z-radius),z1=Math.floor(c.z+radius);
 for(let x=x0;x<=x1;x++)for(let y=y0;y<=y1;y++)for(let z=z0;z<=z1;z++){
  const dx=x+.5-c.x,dy=y+.5-c.y,dz=z+.5-c.z;
  if(dx*dx+dy*dy+dz*dz>r2)continue;
  const v=voxelAt(x,y,z);if(!v)continue;
  if(v.kind==='bedrock'&&S.tool<TOOLS.length-1)continue;
  addRemoved(x,y,z);count++;
  earn+=(VALUE[v.kind]||5)*moneyMul()*comboMul*(crit?3:1);
  if(v.kind==='barrel')
   pendingExplosions.push({pos:new THREE.Vector3(x+.5,y+.5,z+.5),
    at:performance.now()+140+Math.random()*160,radius:5.2});
  if(count<=46)for(let fi=0;fi<3;fi++)spawnDebris(x+rand(-.3,.3),y+rand(-.3,.3),z+rand(-.3,.3),v.color??KIND_COLOR[v.kind],4+radius*1.6,v.kind);
  const [cx,cz]=chunkOf(x,z);affected.add(chunkKey(cx,cz));
 }
 if(!count)return{count:0,earn:0,fell:0};
 cleanupTorchesNear(c,radius);
 const earnRef={amount:0,fell:0};
 for(const k of affected){const ch=chunks.get(k);if(ch)collapseChunk(ch,earnRef);}
 earn+=earnRef.amount;
 for(const k of affected){const ch=chunks.get(k);if(ch)buildChunkMesh(ch);}
 S.money+=earn;S.destroyed+=count;
 lastBlast={pos:c.clone(),time:performance.now()};
 launchMobs(c,radius);
 return{count,earn,fell:earnRef.fell};
}
function explodeAt(pos,radius){
 const res=destroySphere(pos,radius);
 shake=Math.min(2,shake+.8);
 spawnParticles(pos,90,16,0xffa63f);spawnParticles(pos,40,10,0x555555);
 sound(10);updateHUD();saveSoon();
 return res;
}
function smash(auto=false){
 if(transitioning)return false;
 const now=performance.now(),tool=TOOLS[S.tool];
 if(now-lastSmash<tool.interval*(auto?1.6:1))return false;
 const hit=aimPoint(tool.range);
 swing=1;
 if(!hit)return false;
 lastSmash=now;
 const crit=Math.random()<S.skills.crit*.05;
 combo=now<comboUntil?combo+1:1;comboUntil=now+1500;
 const comboMul=1+Math.min(combo,50)*.01;
 const radius=tool.radius*blastMul()*(crit?1.9:1);
 const res=destroySphere(hit.point,radius,crit,comboMul);
 if(!res.count)return false;
 shake=Math.min(1.6,.18+radius*.13+(crit?.5:0));
 spawnParticles(hit.point,crit?70:34,crit?13:8,crit?0xff5ee1:0xe8dcc0);
 popup((crit?'CRITICAL ':'')+fmt(res.earn)+(res.fell?`（崩落 ${res.fell}塊）`:''),crit);
 $('combo').textContent=combo>=4?`${combo} COMBO ×${comboMul.toFixed(2)}`:'';
 sound(S.tool);
 updateHUD();saveSoon();
 return true;
}

/* ---------- mobs ---------- */
const MOB_TYPES={
 sheep:{name:'羊',speed:1.6,bonus:60,parts:[
  {s:[.95,.75,1.25],o:[0,.85,0],c:0xf5f2ea},{s:[.5,.5,.55],o:[0,1.05,.85],c:0x4a4038},
  {s:[.18,.55,.18],o:[-.3,.28,.42],c:0x4a4038,leg:0},{s:[.18,.55,.18],o:[.3,.28,.42],c:0x4a4038,leg:1},
  {s:[.18,.55,.18],o:[-.3,.28,-.42],c:0x4a4038,leg:1},{s:[.18,.55,.18],o:[.3,.28,-.42],c:0x4a4038,leg:0}]},
 pig:{name:'豚',speed:1.7,bonus:60,parts:[
  {s:[.9,.7,1.2],o:[0,.75,0],c:0xf2a7bb},{s:[.55,.5,.5],o:[0,.85,.8],c:0xf2a7bb},
  {s:[.34,.26,.12],o:[0,.78,1.08],c:0xe87a9a},
  {s:[.2,.45,.2],o:[-.28,.22,.4],c:0xe87a9a,leg:0},{s:[.2,.45,.2],o:[.28,.22,.4],c:0xe87a9a,leg:1},
  {s:[.2,.45,.2],o:[-.28,.22,-.4],c:0xe87a9a,leg:1},{s:[.2,.45,.2],o:[.28,.22,-.4],c:0xe87a9a,leg:0}]},
 cow:{name:'牛',speed:1.5,bonus:90,parts:[
  {s:[1.05,.85,1.45],o:[0,1.05,0],c:0xf0ead8},{s:[.6,.6,.6],o:[0,1.3,1.0],c:0x8a5a36},
  {s:[.5,.5,.1],o:[.2,1.15,.55],c:0x8a5a36},{s:[.45,.45,.1],o:[-.25,1.0,-.4],c:0x8a5a36},
  {s:[.22,.65,.22],o:[-.34,.32,.5],c:0x8a5a36,leg:0},{s:[.22,.65,.22],o:[.34,.32,.5],c:0x8a5a36,leg:1},
  {s:[.22,.65,.22],o:[-.34,.32,-.5],c:0x8a5a36,leg:1},{s:[.22,.65,.22],o:[.34,.32,-.5],c:0x8a5a36,leg:0}]},
 chicken:{name:'鶏',speed:2.1,bonus:40,parts:[
  {s:[.5,.5,.65],o:[0,.55,0],c:0xffffff},{s:[.34,.36,.36],o:[0,.95,.3],c:0xffffff},
  {s:[.16,.2,.1],o:[0,1.2,.3],c:0xe23b3b},{s:[.2,.12,.24],o:[0,.9,.55],c:0xffa63f},
  {s:[.08,.3,.08],o:[-.14,.15,0],c:0xffa63f,leg:0},{s:[.08,.3,.08],o:[.14,.15,0],c:0xffa63f,leg:1}]},
 villager:{name:'村人',speed:1.9,bonus:150,human:true,parts:[
  {s:[.55,.7,.34],o:[0,1.05,0],c:0x5e8c4a},{s:[.48,.5,.48],o:[0,1.68,0],c:0xe8b98a},
  {s:[.52,.18,.52],o:[0,1.98,0],c:0x8a6a3a},
  {s:[.2,.72,.24],o:[-.15,.36,0],c:0x5a4a7a,leg:0},{s:[.2,.72,.24],o:[.15,.36,0],c:0x5a4a7a,leg:1},
  {s:[.16,.62,.2],o:[-.38,1.05,0],c:0x5e8c4a,leg:1},{s:[.16,.62,.2],o:[.38,1.05,0],c:0x5e8c4a,leg:0}]},
 citizen:{name:'市民',speed:2.2,bonus:150,human:true,parts:[
  {s:[.55,.7,.34],o:[0,1.05,0],c:0x3a6ea8},{s:[.48,.5,.48],o:[0,1.68,0],c:0xe8b98a},
  {s:[.52,.16,.52],o:[0,1.96,0],c:0x333333},
  {s:[.2,.72,.24],o:[-.15,.36,0],c:0x33404f,leg:0},{s:[.2,.72,.24],o:[.15,.36,0],c:0x33404f,leg:1},
  {s:[.16,.62,.2],o:[-.38,1.05,0],c:0x3a6ea8,leg:1},{s:[.16,.62,.2],o:[.38,1.05,0],c:0x3a6ea8,leg:0}]},
 dog:{name:'犬',speed:3.0,bonus:80,parts:[
  {s:[.55,.5,.9],o:[0,.62,0],c:0xc98d4e},{s:[.42,.42,.45],o:[0,.85,.62],c:0xc98d4e},
  {s:[.14,.3,.14],o:[-.2,1.05,.55],c:0x8a5a2a},{s:[.14,.3,.14],o:[.2,1.05,.55],c:0x8a5a2a},
  {s:[.12,.45,.12],o:[0,.85,-.55],c:0xc98d4e},
  {s:[.16,.42,.16],o:[-.18,.21,.3],c:0xc98d4e,leg:0},{s:[.16,.42,.16],o:[.18,.21,.3],c:0xc98d4e,leg:1},
  {s:[.16,.42,.16],o:[-.18,.21,-.3],c:0xc98d4e,leg:1},{s:[.16,.42,.16],o:[.18,.21,-.3],c:0xc98d4e,leg:0}]},
 cat:{name:'猫',speed:2.7,bonus:80,parts:[
  {s:[.42,.4,.72],o:[0,.52,0],c:0xf0f0f0},{s:[.36,.36,.38],o:[0,.72,.5],c:0xf0f0f0},
  {s:[.12,.2,.08],o:[-.13,.98,.45],c:0xf0f0f0},{s:[.12,.2,.08],o:[.13,.98,.45],c:0xf0f0f0},
  {s:[.1,.55,.1],o:[0,.8,-.45],c:0xdddddd},
  {s:[.13,.36,.13],o:[-.14,.18,.24],c:0xf0f0f0,leg:0},{s:[.13,.36,.13],o:[.14,.18,.24],c:0xf0f0f0,leg:1},
  {s:[.13,.36,.13],o:[-.14,.18,-.24],c:0xf0f0f0,leg:1},{s:[.13,.36,.13],o:[.14,.18,-.24],c:0xf0f0f0,leg:0}]},
 gull:{name:'カモメ',speed:6,bonus:70,fly:true,parts:[
  {s:[.45,.35,.85],o:[0,0,0],c:0xffffff},{s:[.32,.32,.36],o:[0,.14,.55],c:0xffffff},
  {s:[.14,.1,.3],o:[0,.1,.85],c:0xffa63f},
  {s:[1.15,.08,.42],o:[-.75,.14,0],c:0xe8e8e8,wing:-1},{s:[1.15,.08,.42],o:[.75,.14,0],c:0xe8e8e8,wing:1}]},
 fish:{name:'魚',speed:2.4,bonus:50,swim:true,parts:[
  {s:[.3,.42,.85],o:[0,0,0],c:0x53b7e8},{s:[.08,.5,.4],o:[0,0,-.58],c:0x2b7fd4},
  {s:[.34,.3,.34],o:[0,.05,.45],c:0x7fd0f0}]},
 penguin:{name:'ペンギン',speed:1.4,bonus:100,parts:[
  {s:[.58,.85,.5],o:[0,.62,0],c:0x2b2f3a},{s:[.42,.62,.14],o:[0,.58,.24],c:0xffffff},
  {s:[.42,.42,.42],o:[0,1.28,0],c:0x2b2f3a},{s:[.2,.12,.28],o:[0,1.22,.32],c:0xffa63f},
  {s:[.24,.12,.36],o:[-.17,.06,.06],c:0xffa63f,leg:0},{s:[.24,.12,.36],o:[.17,.06,.06],c:0xffa63f,leg:1}]},
 rabbit:{name:'うさぎ',speed:2.9,bonus:60,parts:[
  {s:[.45,.42,.62],o:[0,.45,0],c:0xe8dcc8},{s:[.36,.36,.36],o:[0,.68,.42],c:0xe8dcc8},
  {s:[.11,.5,.08],o:[-.12,1.1,.38],c:0xe8dcc8},{s:[.11,.5,.08],o:[.12,1.1,.38],c:0xf2c9d8},
  {s:[.15,.3,.15],o:[-.15,.15,.2],c:0xe8dcc8,leg:0},{s:[.15,.3,.15],o:[.15,.15,.2],c:0xe8dcc8,leg:1}]},
};
const mobs=[];
const MOB_MAX=30;
function spawnMob(type,x,y,z){
 const def=MOB_TYPES[type];
 const mesh=new THREE.InstancedMesh(boxGeo,voxMat,def.parts.length);
 const col=new THREE.Color();
 def.parts.forEach((pt,i)=>mesh.setColorAt(i,col.set(pt.c)));
 if(mesh.instanceColor)mesh.instanceColor.needsUpdate=true;
 mesh.castShadow=true;scene.add(mesh);
 const mob={type,def,mesh,pos:new THREE.Vector3(x,y,z),vel:new THREE.Vector3(),
  yaw:rand(0,6.28),targetYaw:0,timer:rand(0,3),state:'wander',phase:rand(0,6.28),spin:0,dizzy:0};
 mob.targetYaw=mob.yaw;mobs.push(mob);return mob;
}
function mobPoolFor(x,z){
 const h=heightAt(x,z),b=biomeAt(x,z,h);
 if(h<=SEA)return['gull','gull','fish','fish'];
 if(b==='都市')return['citizen','citizen','citizen','dog','cat','gull'];
 if(b==='村')return['villager','villager','dog','cat','chicken','sheep'];
 if(b==='砂漠')return['rabbit','rabbit','gull'];
 if(b==='雪山')return['penguin','penguin','rabbit'];
 if(b==='岩山')return['sheep','rabbit','gull'];
 return['sheep','pig','cow','chicken','dog','rabbit','cat'];
}
function trySpawnMob(){
 if(mobs.length>=MOB_MAX)return;
 const a=rand(0,6.28),d=rand(16,44);
 const x=Math.floor(player.pos.x+Math.cos(a)*d),z=Math.floor(player.pos.z+Math.sin(a)*d);
 const pool=mobPoolFor(x,z),type=pool[Math.random()*pool.length|0];
 const h=heightAt(x,z);
 const y=MOB_TYPES[type].fly?SEA+rand(9,20):MOB_TYPES[type].swim?SEA-.4:groundHeightAt(x+.5,z+.5);
 spawnMob(type,x+.5,y,z+.5);
}
function launchMobs(center,radius){
 for(const mob of mobs){
  const d=mob.pos.distanceTo(center);
  if(d<radius+1.6){
   const dir=mob.pos.clone().sub(center);dir.y=Math.abs(dir.y)+1.2;dir.normalize();
   mob.vel.copy(dir.multiplyScalar(9+radius*1.7));
   mob.state='launched';mob.spin=rand(6,13);mob.dizzy=2.2;
   const bonus=Math.floor(mob.def.bonus*moneyMul());
   S.money+=bonus;
   popup(`${mob.def.name}が吹っ飛んだ！ +${fmt(bonus)}`);
   spawnParticles(mob.pos.clone().add(new THREE.Vector3(0,1,0)),18,6,0xffd23f);
  }else if(d<radius+13){
   mob.state='flee';mob.timer=rand(1.6,3);
   mob.targetYaw=Math.atan2(-(mob.pos.x-center.x),-(mob.pos.z-center.z))+Math.PI;
  }
 }
}
const _m4=new THREE.Matrix4(),_q=new THREE.Quaternion(),_e=new THREE.Euler(),
 _v=new THREE.Vector3(),_s=new THREE.Vector3();
function updateMobs(dt,t){
 for(let i=mobs.length-1;i>=0;i--){
  const mob=mobs[i],def=mob.def;
  if(mob.pos.distanceTo(player.pos)>78){
   scene.remove(mob.mesh);mob.mesh.dispose();mobs.splice(i,1);continue;
  }
  mob.timer-=dt;
  let speed=0;
  if(mob.state==='launched'){
   mob.vel.y-=24*dt;mob.pos.addScaledVector(mob.vel,dt);
   const g=def.fly?SEA+8:groundHeightAt(mob.pos.x,mob.pos.z,mob.pos.y+2);
   if(mob.pos.y<=g){mob.pos.y=g;mob.vel.set(0,0,0);mob.state='dizzy';mob.timer=mob.dizzy;}
  }else if(mob.state==='dizzy'){
   if(mob.timer<=0)mob.state='wander';
  }else{
   if(mob.state==='flee'){
    speed=def.speed*2.6;
    if(mob.timer<=0)mob.state='wander';
   }else{
    if(mob.timer<=0){mob.timer=rand(1.5,5);
     mob.targetYaw=rand(0,6.28);mob.idle=Math.random()<.35;}
    speed=mob.idle?0:def.speed;
    /* flee from recent blast */
    if(performance.now()-lastBlast.time<2600&&mob.pos.distanceTo(lastBlast.pos)<20){
     mob.state='flee';mob.timer=rand(1.6,3);
     mob.targetYaw=Math.atan2(mob.pos.x-lastBlast.pos.x,mob.pos.z-lastBlast.pos.z)+Math.PI;
    }
   }
   let dy=mob.targetYaw-mob.yaw;
   while(dy>Math.PI)dy-=6.28;while(dy<-Math.PI)dy+=6.28;
   mob.yaw+=clamp(dy,-dt*3.2,dt*3.2);
   const nx=mob.pos.x-Math.sin(mob.yaw)*speed*dt;
   const nz=mob.pos.z-Math.cos(mob.yaw)*speed*dt;
   if(def.fly){
    mob.pos.x=nx;mob.pos.z=nz;
    mob.pos.y+=Math.sin(t*1.7+mob.phase)*dt*1.6;
    mob.pos.y=clamp(mob.pos.y,SEA+6,SEA+26);
   }else if(def.swim){
    if(heightAt(Math.floor(nx),Math.floor(nz))<=SEA){mob.pos.x=nx;mob.pos.z=nz;}
    else mob.targetYaw+=2.4;
    mob.pos.y=SEA-.35+Math.abs(Math.sin(t*2.2+mob.phase))*.55; /* jumping fish */
   }else{
    const g=groundHeightAt(nx,nz,mob.pos.y+1.4);
    if(g<=SEA+.4||g>mob.pos.y+1.6){mob.targetYaw+=rand(1.8,3.4);}
    else{mob.pos.x=nx;mob.pos.z=nz;mob.pos.y+=(g-mob.pos.y)*Math.min(1,dt*10);}
   }
  }
  /* render parts */
  const walking=speed>0&&mob.state!=='launched';
  const hop=mob.state==='flee'?Math.abs(Math.sin(t*11+mob.phase))*.22:0;
  def.parts.forEach((pt,j)=>{
   let ox=pt.o[0],oy=pt.o[1]+hop,oz=pt.o[2];
   if(pt.leg!==undefined&&walking)oz+=Math.sin(t*9+mob.phase+(pt.leg?Math.PI:0))*.16;
   if(pt.wing!==undefined)oy+=Math.sin(t*9+mob.phase)*.34;
   const sin=Math.sin(mob.yaw),cos=Math.cos(mob.yaw);
   _v.set(mob.pos.x+ox*cos-oz*sin,mob.pos.y+oy,mob.pos.z-ox*sin-oz*cos);
   const spin=mob.state==='launched'?t*mob.spin:0;
   _e.set(spin,mob.yaw,0);_q.setFromEuler(_e);
   _s.set(pt.s[0],pt.s[1],pt.s[2]);
   _m4.compose(_v,_q,_s);mob.mesh.setMatrixAt(j,_m4);
  });
  mob.mesh.instanceMatrix.needsUpdate=true;
 }
}


/* ---------- tool in hand ---------- */
const toolGroup=new THREE.Group();scene.add(toolGroup);
const headlamp=new THREE.PointLight(0xffe8b8,0,34,1.6);scene.add(headlamp);
/* ---------- torches: cheap placeable light for the early game ----------
   Headlamp is mid-game; until then ¥10 torches light the caves. */
const placedTorches=S.placedTorches; /* [[x,y,z],...] persisted in the save */
const TORCH_RENDER_MAX=800,TORCH_LIGHTS=10;
const torchStickMesh=new THREE.InstancedMesh(boxGeo,
 new THREE.MeshStandardMaterial({color:0x7a4f28,roughness:.9}),TORCH_RENDER_MAX);
const torchFlameMesh=new THREE.InstancedMesh(boxGeo,
 new THREE.MeshBasicMaterial({color:0xffa63f}),TORCH_RENDER_MAX);
torchStickMesh.count=0;torchFlameMesh.count=0;
torchStickMesh.frustumCulled=false;torchFlameMesh.frustumCulled=false;
scene.add(torchStickMesh,torchFlameMesh);
const torchLights=[];
for(let i=0;i<TORCH_LIGHTS;i++){
 const l=new THREE.PointLight(0xffa63f,0,16,1.8);scene.add(l);torchLights.push(l);
}
let torchRenderList=[];
function rebuildTorchMeshes(){
 torchRenderList=[...placedTorches]
  .sort((a,b)=>((a[0]-player.pos.x)**2+(a[2]-player.pos.z)**2)
              -((b[0]-player.pos.x)**2+(b[2]-player.pos.z)**2))
  .slice(0,TORCH_RENDER_MAX);
 const m=new THREE.Matrix4(),q=new THREE.Quaternion(),
  pv=new THREE.Vector3(),sv=new THREE.Vector3();
 torchRenderList.forEach(([x,y,z],i)=>{
  pv.set(x+.5,y+.31,z+.5);sv.set(.15,.62,.15);
  m.compose(pv,q,sv);torchStickMesh.setMatrixAt(i,m);
  pv.set(x+.5,y+.8,z+.5);sv.set(.3,.44,.3);
  m.compose(pv,q,sv);torchFlameMesh.setMatrixAt(i,m);
 });
 torchStickMesh.count=torchRenderList.length;
 torchFlameMesh.count=torchRenderList.length;
 torchStickMesh.instanceMatrix.needsUpdate=true;
 torchFlameMesh.instanceMatrix.needsUpdate=true;
}
function hasAdjacentSolid(x,y,z){
 return [[1,0,0],[-1,0,0],[0,1,0],[0,-1,0],[0,0,1],[0,0,-1]]
  .some(([dx,dy,dz])=>voxelAt(x+dx,y+dy,z+dz));
}
function placeTorchAt(x,y,z){
 if(S.torches<=0)return false;
 if(voxelAt(x,y,z))return false;
 if(waterCells.has(key3(x,y,z))||lavaCells.has(key3(x,y,z)))return false;
 if(!hasAdjacentSolid(x,y,z))return false;
 if(placedTorches.some(([tx,ty,tz])=>tx===x&&ty===y&&tz===z))return false;
 const px=Math.floor(player.pos.x),py=Math.floor(player.pos.y),pz=Math.floor(player.pos.z);
 if(x===px&&z===pz&&(y===py||y===py+1))return false;
 S.torches--;placedTorches.push([x,y,z]);
 lightCache.clear();
 for(const [cx,cz] of [[0,0],[1,0],[-1,0],[0,1],[0,-1]]){
  const ch=chunks.get(chunkKey(Math.floor(x/16)+cx,Math.floor(z/16)+cz));
  if(ch)buildChunkMesh(ch);
 }
 if(placedTorches.length>3000)placedTorches.splice(0,placedTorches.length-3000);
 rebuildTorchMeshes();sound(5);saveSoon();updateHUD();
 return true;
}
function placeTorch(){
 if(S.torches<=0){popup(`松明がない（アップグレードで${TORCH_BUNDLE}本 ${fmt(TORCH_PRICE*TORCH_BUNDLE)}）`);return false;}
 const dir=new THREE.Vector3();camera.getWorldDirection(dir);
 const origin=camera.position.clone();let prev=null;
 for(let d=.3;d<=6;d+=.18){
  const p=origin.clone().addScaledVector(dir,d);
  const cx=Math.floor(p.x),cy=Math.floor(p.y),cz=Math.floor(p.z);
  if(voxelAt(cx,cy,cz)){
   if(prev&&placeTorchAt(prev[0],prev[1],prev[2]))return true;
   break;
  }
  prev=[cx,cy,cz];
 }
 /* fallback: on the ground right in front of the player */
 const fx=Math.floor(player.pos.x-Math.sin(player.yaw)*1.1);
 const fz=Math.floor(player.pos.z-Math.cos(player.yaw)*1.1);
 const fy=Math.floor(player.pos.y);
 if(placeTorchAt(fx,fy,fz)||placeTorchAt(fx,fy+1,fz))return true;
 popup('そこには松明を置けない');
 return false;
}
function buyTorches(){
 const cost=TORCH_PRICE*TORCH_BUNDLE;
 if(S.money<cost)return false;
 S.money-=cost;S.torches+=TORCH_BUNDLE;
 sound(7);save();updateHUD();
 return true;
}
function cleanupTorchesNear(c,radius){
 let removedAny=false;
 for(let i=placedTorches.length-1;i>=0;i--){
  const [x,y,z]=placedTorches[i];
  const d=Math.hypot(x+.5-c.x,y+.5-c.y,z+.5-c.z);
  if(d<=radius+1.2||(d<=radius+3&&!hasAdjacentSolid(x,y,z))){
   placedTorches.splice(i,1);removedAny=true;
  }
 }
 if(removedAny){rebuildTorchMeshes();saveSoon();}
}
function updateTorchLights(t){
 /* water puts torches out */
 let doused=false;
 for(let i=placedTorches.length-1;i>=0;i--){
  const [x,y,z]=placedTorches[i];
  if(Math.abs(x-player.pos.x)>42||Math.abs(z-player.pos.z)>42)continue;
  if(waterCells.has(key3(x,y,z))){
   placedTorches.splice(i,1);doused=true;
   spawnParticles(new THREE.Vector3(x+.5,y+.9,z+.5),10,2.5,0xffffff);
  }
 }
 if(doused){rebuildTorchMeshes();saveSoon();}
 const near=placedTorches
  .map(([x,y,z])=>({x,y,z,d:(x+.5-player.pos.x)**2+(y+.5-player.pos.y)**2+(z+.5-player.pos.z)**2}))
  .filter(o=>o.d<32*32).sort((a,b)=>a.d-b.d);
 torchLights.forEach((l,i)=>{
  const o=near[i];
  if(!o){l.intensity=0;return;}
  l.position.set(o.x+.5,o.y+.9,o.z+.5);
  l.intensity=27+Math.sin(t*11+o.x*3.1+o.z*1.7)*5+Math.sin(t*23+o.y)*3;
 });
 /* flame flicker on the rendered torches */
 const m=new THREE.Matrix4(),q=new THREE.Quaternion(),
  pv=new THREE.Vector3(),sv=new THREE.Vector3();
 torchRenderList.forEach(([x,y,z],i)=>{
  const f=1+Math.sin(t*13+x*2.3+z*3.7)*.16;
  pv.set(x+.5,y+.8,z+.5);sv.set(.3*f,.44*(2-f),.3*f);
  m.compose(pv,q,sv);torchFlameMesh.setMatrixAt(i,m);
 });
 torchFlameMesh.instanceMatrix.needsUpdate=true;
}
rebuildTorchMeshes();

function part(geo,color,x,y,z,rx=0,ry=0,rz=0,metal=false){
 const m=new THREE.Mesh(geo,new THREE.MeshStandardMaterial({color,roughness:metal?.35:.8,metalness:metal?.7:0}));
 m.position.set(x,y,z);m.rotation.set(rx,ry,rz);toolGroup.add(m);return m;
}
function buildToolModel(){
 while(toolGroup.children.length)toolGroup.remove(toolGroup.children[0]);
 const i=S.tool,wood=0x9a6a38,steel=0xb9c2cc;
 if(i===0){part(new THREE.CylinderGeometry(.035,.035,.6,8),0xffd23f,0,.18,0,0,0,.5);
  part(new THREE.BoxGeometry(.3,.36,.06),0xff6b9d,.2,-.13,0,0,0,.5);}
 else if(i===1){part(new THREE.CylinderGeometry(.04,.04,.85,8),wood,0,.18,0,0,0,.5);
  part(new THREE.BoxGeometry(.36,.48,.05),steel,.26,-.2,0,0,0,.5,true);}
 else if(i===2){part(new THREE.CylinderGeometry(.04,.04,.95,8),wood,0,0,0,0,0,.45);
  part(new THREE.TorusGeometry(.42,.05,8,18,Math.PI),steel,.22,.42,0,0,0,2.4,true);}
 else if(i===3){part(new THREE.CylinderGeometry(.05,.05,.95,8),wood,0,-.08,0,0,0,.45);
  part(new THREE.BoxGeometry(.72,.32,.32),0x555f6b,.26,.42,0,0,0,.45,true);}
 else if(i===4){part(new THREE.BoxGeometry(.32,.72,.32),0xffb020,0,.12,0,0,0,.3,true);
  part(new THREE.CylinderGeometry(.02,.08,.65,8),steel,.16,-.46,0,0,0,.3,true);}
 else if(i===5){for(let k=-1;k<=1;k++)part(new THREE.CylinderGeometry(.1,.1,.65,10),0xd92b2b,k*.2,0,0,0,0,.35);
  part(new THREE.BoxGeometry(.64,.12,.22),0x333333,0,.09,0,0,0,.35);}
 else if(i===6){part(new THREE.BoxGeometry(.26,.26,.9),0x39415e,0,0,0,.5,0,0,true);
  part(new THREE.CylinderGeometry(.08,.12,.34,10),0x53e9ff,0,.21,-.42,.5,0,0,true);}
 else if(i===7){part(new THREE.SphereGeometry(.36,20,14),0x7a2ea0,0,.08,0,0,0,0,true);
  part(new THREE.TorusGeometry(.52,.045,8,36),0xff7a2f,0,.08,0,1.1,.4,0,true);}
 else if(i===8){part(new THREE.CylinderGeometry(.12,.23,1.05,10),0xd7dee8,0,0,0,.8,0,0,true);
  part(new THREE.BoxGeometry(.9,.06,.32),0x2b6cb0,0,.32,.19,0,0,.2,true);}
 else{part(new THREE.ConeGeometry(.48,1.5,20),0xc7d0da,0,-.27,-.27,2.25,0,0,true);
  for(let k=0;k<4;k++)part(new THREE.TorusGeometry(.42-k*.085,.055,8,24),0xff7a2f,0,.21-k*.27,-.04-k*.18,1.05,0,0,true);
  part(new THREE.CylinderGeometry(.23,.23,.62,12),0x39415e,0,.55,.27,1.05,0,0,true);}
}

/* ---------- shop ---------- */
let shopTab='tools';
function renderShop(){
 $('tabTools').classList.toggle('active',shopTab==='tools');
 $('tabSkills').classList.toggle('active',shopTab==='skills');
 const list=$('shopList');list.innerHTML='';
 if(shopTab==='tools')TOOLS.forEach((t,i)=>{
  const owned=S.owned.includes(i),equipped=S.tool===i;
  const b=document.createElement('button');
  b.className='shop-item'+(equipped?' equipped':owned?' owned':'');
  b.disabled=!owned&&S.money<t.cost;
  b.innerHTML=`<span class="icon">${t.icon}</span><span><b>${t.name}</b><small>${t.desc}<br>破壊範囲 ${t.radius.toFixed(1)}m　・　届く距離 ${t.range}m</small></span><span class="price">${equipped?'装備中':owned?'装備する':fmt(t.cost)}</span>`;
  b.onclick=()=>{
   if(!owned){if(S.money<t.cost)return;S.money-=t.cost;S.owned.push(i);
    banner(`${t.icon} ${t.name}！`);sound(9);
    if(i===TOOLS.length-1)setTimeout(()=>banner('惑星破壊ドリル完成！\n上のボタンで地球を壊せる'),1800);}
   S.tool=i;buildToolModel();save();updateHUD();renderShop();
  };
  list.appendChild(b);
 });
 else{
  const tb=document.createElement('button');
  tb.className='shop-item';tb.disabled=S.money<TORCH_PRICE*TORCH_BUNDLE;
  tb.innerHTML=`<span class="icon">🔥</span><span><b>松明 ${TORCH_BUNDLE}本　所持 ×${S.torches}</b><small>序盤の地下の明かり。Rキー／右クリック／松明ボタンで壁や床に設置。1本 ${fmt(TORCH_PRICE)}</small></span><span class="price">${fmt(TORCH_PRICE*TORCH_BUNDLE)}</span>`;
  tb.onclick=()=>{if(buyTorches())renderShop();};
  list.appendChild(tb);
  SKILLS.forEach(s=>{
  const lv=S.skills[s.id],maxed=lv>=s.max,cost=maxed?0:skillCost(s),locked=lampLocked(s);
  const b=document.createElement('button');
  b.className='shop-item';b.disabled=maxed||locked||S.money<cost;
  b.innerHTML=`<span class="icon">${s.icon}</span><span><b>${s.name}　Lv.${lv}/${s.max}</b><small>${locked?`中盤で解禁（${TOOLS[LAMP_UNLOCK_TOOL].name}を買うと購入可）。それまでは松明で` :maxed?'最大レベル':s.desc(lv+1)}</small></span><span class="price">${maxed?'MAX':locked?'🔒 中盤':fmt(cost)}</span>`;
  b.onclick=()=>{if(S.money<cost||maxed||locked)return;S.money-=cost;S.skills[s.id]++;
   sound(7);save();updateHUD();renderShop();};
  list.appendChild(b);
  });
 }
 updateHUD();
}
function openShop(tab){shopTab=tab||shopTab;$('shop').classList.remove('hidden');
 document.exitPointerLock&&document.exitPointerLock();renderShop();}
$('shopBtn').onclick=()=>openShop();
$('toolBtn').onclick=()=>openShop('tools');
$('closeShop').onclick=()=>$('shop').classList.add('hidden');
$('tabTools').onclick=()=>{shopTab='tools';renderShop();};
$('tabSkills').onclick=()=>{shopTab='skills';renderShop();};
$('resetBtn').onclick=()=>{if(confirm('セーブを消して、世界も元通りにして最初から？')){
 localStorage.removeItem('break-everything-v3');location.reload();}};
$('soundBtn').textContent=S.sound?'🔊':'🔇';
$('soundBtn').onclick=()=>{S.sound=!S.sound;$('soundBtn').textContent=S.sound?'🔊':'🔇';save();};

/* ---------- earth finale ---------- */
let earthMesh=null,earthDebris=[];
function destroyEarth(){
 if(transitioning)return;transitioning=true;
 document.exitPointerLock&&document.exitPointerLock();
 banner('惑星破壊ドリル、起動。');
 sound(12);shake=2.4;
 const center=player.pos.clone().add(new THREE.Vector3(0,46,-70));
 const list=[],R=26,step=2.1;
 for(let x=-R;x<=R;x+=step)for(let y=-R;y<=R;y+=step)for(let z=-R;z<=R;z+=step){
  const d=Math.hypot(x,y,z);if(d>R||d<R-step*1.4)continue;
  let color;
  if(Math.abs(y)>R*.82)color=0xffffff;
  else{const n=Math.sin(x*.16+2)*Math.cos(z*.14)+Math.sin((x+z)*.1);
   color=n>.55?(Math.abs(y)>R*.55?0xc9b37e:0x3f9e4d):n>.15?0x62b85e:0x1d63b8;}
  list.push({p:center.clone().add(new THREE.Vector3(x,y,z)),color});
 }
 earthMesh=new THREE.InstancedMesh(boxGeo,voxMat,list.length);
 const m=new THREE.Matrix4(),col=new THREE.Color();
 list.forEach((v,i)=>{m.makeScale(2,2,2);m.setPosition(v.p);
  earthMesh.setMatrixAt(i,m);earthMesh.setColorAt(i,col.set(v.color));});
 scene.add(earthMesh);
 scene.background.set(0x02040d);scene.fog.color.set(0x02040d);
 player.pitch=.5;
 setTimeout(()=>{
  banner('🌍 地球、完壊！');sound(14);shake=3;
  earthDebris=list.map(v=>({p:v.p.clone(),
   v:v.p.clone().sub(center).normalize().multiplyScalar(rand(6,20)),
   color:v.color,life:rand(3,6),r:rand(0,6)}));
  scene.remove(earthMesh);earthMesh=null;
  spawnParticles(center,300,26,0xffa63f);
  S.earthDone=true;S.money+=10000000*Math.pow(3,S.ng);S.destroyed+=1000000;
  save();updateHUD();
  setTimeout(()=>{
   $('endingStats').textContent=`壊した塊 ${S.destroyed.toLocaleString()}　・　所持金 ${fmt(S.money)}`;
   $('ending').classList.remove('hidden');transitioning=false;
  },2600);
 },2200);
}
$('earthBtn').onclick=destroyEarth;
$('ngPlusBtn').onclick=()=>{S.ng++;S.earthDone=false;$('ending').classList.add('hidden');
 scene.background.set(0x8fd3f4);scene.fog.color.set(0x8fd3f4);save();updateHUD();
 banner(`${S.ng+1}周目！\n報酬×${Math.pow(3,S.ng)}`);};
$('freeBtn').onclick=()=>{$('ending').classList.add('hidden');
 scene.background.set(0x8fd3f4);scene.fog.color.set(0x8fd3f4);updateHUD();};

/* ---------- input ---------- */
addEventListener('keydown',e=>{keys[e.code]=true;
 if(e.code==='Space')e.preventDefault();
 if(e.code==='KeyF')grapple();
 if(e.code==='KeyR')placeTorch();
 if(e.code==='KeyE'||e.code==='Tab'){e.preventDefault();
  $('shop').classList.contains('hidden')?openShop():$('shop').classList.add('hidden');}});
addEventListener('keyup',e=>keys[e.code]=false);
function grapple(){
 if(S.skills.rope<=0){popup('ロープはスキルで買えるよ');return;}
 const hit=aimPoint(10+S.skills.rope*6);
 if(!hit)return;
 const dir=hit.point.clone().sub(player.pos).normalize();
 player.vel.copy(dir.multiplyScalar(17+S.skills.rope*2.5));
 player.vel.y+=3.5;swing=1;sound(6);
 spawnParticles(hit.point,14,5,0xffffff);
}
canvas.addEventListener('click',()=>{
 if(!isTouch&&document.pointerLockElement!==canvas)canvas.requestPointerLock&&canvas.requestPointerLock();
 $('hint').style.opacity=.55;
});
document.addEventListener('mousemove',e=>{
 if(document.pointerLockElement!==canvas)return;
 player.yaw-=e.movementX*.0023;
 player.pitch=clamp(player.pitch-e.movementY*.0023,-1.45,1.45);
});
canvas.addEventListener('mousedown',e=>{if(e.button===0)smashing=true;
 if(e.button===2)placeTorch();});
canvas.addEventListener('contextmenu',e=>e.preventDefault());
addEventListener('mouseup',()=>smashing=false);

/* touch: drag to look */
let lookTouch=null;
canvas.addEventListener('touchstart',e=>{
 const t=e.changedTouches[0];lookTouch={id:t.identifier,x:t.clientX,y:t.clientY};
 $('hint').style.opacity=.55;
},{passive:true});
canvas.addEventListener('touchmove',e=>{
 for(const t of e.changedTouches)if(lookTouch&&t.identifier===lookTouch.id){
  player.yaw-=(t.clientX-lookTouch.x)*.006;
  player.pitch=clamp(player.pitch-(t.clientY-lookTouch.y)*.006,-1.45,1.45);
  lookTouch.x=t.clientX;lookTouch.y=t.clientY;
 }
 e.preventDefault();
},{passive:false});
canvas.addEventListener('touchend',()=>lookTouch=null);

/* joystick */
const joyEl=$('joystick'),stickEl=$('stick');let joyId=null;
function joyMove(t){
 const r=joyEl.getBoundingClientRect(),cx=r.left+r.width/2,cy=r.top+r.height/2;
 let dx=(t.clientX-cx)/(r.width/2),dy=(t.clientY-cy)/(r.height/2);
 const l=Math.hypot(dx,dy);if(l>1){dx/=l;dy/=l;}
 joy.x=dx;joy.y=dy;
 stickEl.style.transform=`translate(calc(-50% + ${dx*36}px),calc(-50% + ${dy*36}px))`;
}
joyEl.addEventListener('touchstart',e=>{joyId=e.changedTouches[0].identifier;joyMove(e.changedTouches[0]);e.preventDefault();},{passive:false});
joyEl.addEventListener('touchmove',e=>{
 for(const t of e.changedTouches)if(t.identifier===joyId)joyMove(t);e.preventDefault();
},{passive:false});
const joyEnd=()=>{joyId=null;joy.x=joy.y=0;stickEl.style.transform='translate(-50%,-50%)';};
joyEl.addEventListener('touchend',joyEnd);joyEl.addEventListener('touchcancel',joyEnd);

const hold=(el,on,off)=>{
 el.addEventListener('touchstart',e=>{e.preventDefault();on();},{passive:false});
 el.addEventListener('touchend',e=>{e.preventDefault();off();},{passive:false});
 el.addEventListener('mousedown',on);el.addEventListener('mouseup',off);
};
hold($('smashBtn'),()=>smashing=true,()=>smashing=false);
hold($('jumpBtn'),()=>jumpHeld=true,()=>jumpHeld=false);
$('ropeBtn').addEventListener('touchstart',e=>{e.preventDefault();grapple();},{passive:false});
$('ropeBtn').addEventListener('mousedown',grapple);
$('torchBtn').addEventListener('touchstart',e=>{e.preventDefault();placeTorch();},{passive:false});
$('torchBtn').addEventListener('mousedown',placeTorch);

/* ---------- minimap ---------- */
const mm=$('minimap').getContext('2d');
let mmTimer=0;
function drawMinimap(){
 const px=Math.floor(player.pos.x),pz=Math.floor(player.pos.z),R=56,cell=112/(R*2/4);
 for(let gx=-R;gx<R;gx+=4)for(let gz=-R;gz<R;gz+=4){
  const x=px+gx,z=pz+gz,h=heightAt(x,z);
  mm.fillStyle=h<=SEA?'#1d7fd4':h>=61?'#fff':h>=54?'#8a8a90':
   moistureAt(x,z)<.34&&h<17?'#e6cf96':cityAt(x,z)>.60?'#c9c2b4':'#5da34c';
  mm.fillRect((gx+R)/4*cell,(gz+R)/4*cell,cell+1,cell+1);
 }
 mm.fillStyle='#ff3b30';mm.beginPath();mm.arc(56,56,4,0,6.29);mm.fill();
 mm.strokeStyle='#fff';mm.lineWidth=2;mm.beginPath();
 mm.moveTo(56,56);mm.lineTo(56-Math.sin(player.yaw)*13,56-Math.cos(player.yaw)*13);mm.stroke();
}

/* ---------- loop ---------- */
function resize(){renderer.setSize(innerWidth,innerHeight,false);
 camera.aspect=innerWidth/innerHeight;camera.updateProjectionMatrix();}
addEventListener('resize',resize);resize();

/* initial world load around spawn */
streamChunks(player.pos.x,player.pos.z,999);
buildToolModel();updateHUD();drawMinimap();
for(let i=0;i<26;i++)trySpawnMob();
banner('広大な世界へようこそ\n全部、壊せる。');

const clock=new THREE.Clock();
const dummyM=new THREE.Matrix4(),dummyQ=new THREE.Quaternion(),
 dummyE=new THREE.Euler(),dummyS=new THREE.Vector3(),dummyC=new THREE.Color();
let posSaveTimer=0,mobSpawnTimer=0,fluidFrame=0,exposure=1,torchTimer=0;
function animate(){
 requestAnimationFrame(animate);
 const dt=Math.min(clock.getDelta(),.05),t=clock.elapsedTime;

 if(!transitioning){
  movePlayer(dt);
  const underVoxel=voxelAt(Math.floor(player.pos.x),Math.floor(player.pos.y-.4),Math.floor(player.pos.z));
  if((underVoxel&&underVoxel.kind==='lava')||lavaCells.has(key3(Math.floor(player.pos.x),Math.floor(player.pos.y),Math.floor(player.pos.z)))){damage(26*dt,'溶岩');player.vel.y=7;}
  if(player.hp<100)player.hp=Math.min(100,player.hp+dt*2.2);
  streamChunks(player.pos.x,player.pos.z,2);
  if(smashing)smash();
  if(S.skills.drone>0){autoAcc+=dt*(0.35+S.skills.drone*.3);
   while(autoAcc>=1){autoAcc-=1;smash(true);}}
 }
 if(performance.now()>comboUntil&&combo){combo=0;$('combo').textContent='';}
 for(let i=pendingExplosions.length-1;i>=0;i--)
  if(performance.now()>=pendingExplosions[i].at){
   const ex=pendingExplosions.splice(i,1)[0];explodeAt(ex.pos,ex.radius);}
 mobSpawnTimer-=dt;
 if(mobSpawnTimer<=0){mobSpawnTimer=.45;for(let i=0;i<4;i++)trySpawnMob();}
 updateMobs(dt,t);
 updateRubble(dt);
 fluidFrame++;
 if(fluidFrame%6===0){fluidStep(waterCells,1);renderFluids();}
 if(fluidFrame%20===0){fluidStep(lavaCells,.45);coolLava();renderFluids();}

 /* camera */
 shake=Math.max(0,shake-dt*3.4);
 const bob=(Math.abs(joy.x)+Math.abs(joy.y)>0.1||keys.KeyW||keys.KeyA||keys.KeyS||keys.KeyD)&&player.onGround
  ?Math.sin(t*9)*.05:0;
 camera.position.set(player.pos.x+rand(-1,1)*shake*.09,
  player.pos.y+1.62+bob+rand(-1,1)*shake*.07,player.pos.z);
 camera.rotation.order='YXZ';camera.rotation.y=player.yaw;camera.rotation.x=player.pitch;

 /* day / night cycle (4 minutes) */
 const dayPhase=((t/240)+.32)%1;                 /* start in the morning */
 const sunAng=dayPhase*Math.PI*2-Math.PI/2;
 const elev=Math.sin(sunAng);
 const dayness=clamp(elev*2.2+.25,0,1);
 const dusk=clamp(1-Math.abs(elev)*3.2,0,1);
 const skyCol=new THREE.Color(0x8fd3f4)
  .lerp(new THREE.Color(0x0a1230),1-dayness)
  .lerp(new THREE.Color(0xf2995c),dusk*.55);
 if(!transitioning&&!S.earthDone){scene.background.copy(skyCol);scene.fog.color.copy(skyCol);}
 sun.intensity=.25+dayness*2.45;
 sun.color.set(0xffffff).lerp(new THREE.Color(0xff9a4d),dusk*.7);
 hemiLight.intensity=.32+dayness*.85;
 stars.material.opacity=clamp(1-dayness*1.6,0,1);
 stars.position.copy(player.pos);
 skyDome.position.copy(player.pos);
 skyDome.material.uniforms.bottom.value.copy(skyCol);
 skyDome.material.uniforms.top.value.copy(skyCol).multiplyScalar(.55);
 sun.position.set(player.pos.x+Math.cos(sunAng)*120,
  player.pos.y+Math.max(14,elev*130),player.pos.z+40);
 sun.target.position.copy(player.pos);
 clouds.position.x=player.pos.x+((t*1.1)%440)-220;
 clouds.position.z=player.pos.z;

 /* local light level at the player (graded shade, for lamp/HUD only).
    The sky, fog and distant scenery are NOT darkened. */
 const px=Math.floor(player.pos.x),pz=Math.floor(player.pos.z);
 let localLight=0;
 for(let dx=-1;dx<=1;dx++)for(let dz=-1;dz<=1;dz++)
  localLight+=lightAt(px+dx,Math.floor(player.pos.y+1),pz+dz)[0];
 localLight/=9;
 exposure+=(Math.min(1,localLight)-exposure)*Math.min(1,dt*5);
 headlamp.position.copy(camera.position);
 headlamp.intensity=S.skills.lamp>0
  ?(30+S.skills.lamp*55)*(1.15-exposure)
  :0;
 torchTimer-=dt;
 if(torchTimer<=0){torchTimer=.16;updateTorchLights(t);}
 /* tool swing */
 swing=Math.max(0,swing-dt*5.2);
 const sc=Math.sin((1-swing)*Math.PI);
 const off=new THREE.Vector3(.52,-.5,-.95+sc*.34).applyQuaternion(camera.quaternion);
 toolGroup.position.copy(camera.position).add(off);
 toolGroup.quaternion.copy(camera.quaternion);
 toolGroup.rotateX(-.3-sc*1.0);toolGroup.rotateZ(.22);
 if(S.tool===TOOLS.length-1)toolGroup.rotateY(t*16);

 /* fragment rigid-body physics: each piece has its own shape (dims) and
    orientation. Contact with a slope produces torque from the offset of
    the contact point, so a piece landing on a diagonal face tips and
    rolls downhill along the slope, not straight down. */
 for(let i=debris.length-1;i>=0;i--){
  const d=debris[i];d.life-=dt;
  if(!d.sleep){
   d.v.y-=24*dt;
   d.p.addScaledVector(d.v,dt);
   /* wall collision */
   if(voxelAt(Math.floor(d.p.x),Math.floor(d.p.y),Math.floor(d.p.z))){
    d.p.addScaledVector(d.v,-dt);
    d.v.multiplyScalar(-d.rest);d.av.multiplyScalar(.7);
   }
   const surfY=Math.max(groundHeightAt(d.p.x,d.p.z,d.p.y+1.5),pileTopAt(d.p.x,d.p.z));
   const halfH=d.s*d.dims[1]/2;
   if(d.p.y<surfY+halfH){
    /* surface normal from the local slope (terrain + pile gradient) */
    const e=.7;
    const hx=Math.max(groundHeightAt(d.p.x+e,d.p.z,d.p.y+2),pileTopAt(d.p.x+e,d.p.z))
            -Math.max(groundHeightAt(d.p.x-e,d.p.z,d.p.y+2),pileTopAt(d.p.x-e,d.p.z));
    const hz=Math.max(groundHeightAt(d.p.x,d.p.z+e,d.p.y+2),pileTopAt(d.p.x,d.p.z+e))
            -Math.max(groundHeightAt(d.p.x,d.p.z-e,d.p.y+2),pileTopAt(d.p.x,d.p.z-e));
    const n=new THREE.Vector3(-hx/(2*e),1,-hz/(2*e)).normalize();
    d.p.y=surfY+halfH;
    const vn=d.v.dot(n);
    if(vn<0){
     /* bounce along the normal, friction along the tangent */
     const vt=d.v.clone().addScaledVector(n,-vn);
     d.v.copy(vt.multiplyScalar(.72)).addScaledVector(n,-vn*d.rest);
     /* torque: contact point is offset below the centre of mass */
     const r=new THREE.Vector3(rand(-.4,.4)*d.s,-halfH,rand(-.4,.4)*d.s);
     const impulse=n.clone().multiplyScalar(-vn*1.4);
     d.av.add(new THREE.Vector3(
      r.y*impulse.z-r.z*impulse.y,
      r.z*impulse.x-r.x*impulse.z,
      r.x*impulse.y-r.y*impulse.x).multiplyScalar(2.2/(d.s+.2)));
    }
    /* gravity component along the slope: steep face => rolls downhill */
    const slope=Math.hypot(hx,hz)/(2*e);
    if(slope>.28){
     const downhill=new THREE.Vector3(-hx,0,-hz).normalize();
     d.v.addScaledVector(downhill,24*slope*dt*.85);
     /* rolling rotation: omega = (n x v) / radius */
     const roll=new THREE.Vector3(
      n.y*d.v.z-n.z*d.v.y,n.z*d.v.x-n.x*d.v.z,n.x*d.v.y-n.y*d.v.x)
      .multiplyScalar(1/Math.max(.12,halfH));
     d.av.lerp(roll,Math.min(1,dt*7));
    }else{
     d.v.x*=.86;d.v.z*=.86;d.av.multiplyScalar(.78);
    }
    if(d.v.lengthSq()<.05&&d.av.lengthSq()<.6&&slope<=.28)d.sleep=true;
   }
   const w=d.av.length();
   if(w>.01){_q.setFromAxisAngle(_v.copy(d.av).normalize(),w*dt);d.q.premultiply(_q);}
  }
  if(d.sleep||(d.life<=0&&d.p.y<groundHeightAt(d.p.x,d.p.z,d.p.y+2)+2)){
   settleFragment(d.p.x,d.p.y,d.p.z,d.s,d.color,d.dims,d.q);
   debris.splice(i,1);continue;
  }
  if(d.life<=0)d.life=1.5;
 }
 debrisMesh.count=debris.length;
 debris.forEach((d,i)=>{
  dummyS.set(d.s*d.dims[0],d.s*d.dims[1],d.s*d.dims[2]).multiplyScalar(Math.min(1,d.life));
  dummyM.compose(d.p,d.q,dummyS);
  debrisMesh.setMatrixAt(i,dummyM);
  debrisMesh.setColorAt(i,dummyC.set(d.color));
 });
 debrisMesh.instanceMatrix.needsUpdate=true;
 if(debrisMesh.instanceColor)debrisMesh.instanceColor.needsUpdate=true;

 /* falling structures: connected chunks fall as one rigid body, shatter on impact */
 for(let i=fallingBodies.length-1;i>=0;i--){
  const b=fallingBodies[i];
  b.vel.y-=24*dt;b.pos.addScaledVector(b.vel,dt);
  b.rot+=b.rotVel*dt;
  const g=groundHeightAt(b.pos.x,b.pos.z,b.pos.y+3);
  if(b.pos.y-b.halfH<=g){
   const impact=Math.abs(b.vel.y);
   b.voxels.forEach((v,j)=>{
    if(j<90)for(let fi=0;fi<2;fi++)spawnDebris(b.pos.x+v.dx+rand(-.3,.3),b.pos.y+v.dy,b.pos.z+v.dz+rand(-.3,.3),v.color,2+impact*.55,v.kind);
   });
   spawnParticles(b.pos,Math.min(90,b.voxels.length),9,0xd8c49a);
   shake=Math.min(2,shake+Math.min(1,b.voxels.length/90));
   sound(8);
   scene.remove(b.mesh);b.mesh.dispose();
   fallingBodies.splice(i,1);
   continue;
  }
  b.mesh.position.copy(b.pos);b.mesh.rotation.z=b.rot;b.mesh.rotation.x=b.rot*.6;
 }

 /* particles */
 for(let i=0;i<P_MAX;i++){
  if(pLife[i]<=0)continue;pLife[i]-=dt;
  pVel[i].y-=13*dt;
  pPos[i*3]+=pVel[i].x*dt;pPos[i*3+1]+=pVel[i].y*dt;pPos[i*3+2]+=pVel[i].z*dt;
  if(pLife[i]<=0)pPos[i*3+1]=-100;
 }
 pGeo.attributes.position.needsUpdate=true;

 /* earth debris */
 if(earthDebris.length){
  const list=earthDebris.filter(d=>(d.life-=dt)>0);
  earthDebris=list;
  if(!earthMesh||earthMesh.count!==list.length){
   if(earthMesh)scene.remove(earthMesh);
   earthMesh=new THREE.InstancedMesh(boxGeo,voxMat,Math.max(1,list.length));
   scene.add(earthMesh);
  }
  list.forEach((d,i)=>{d.p.addScaledVector(d.v,dt);d.r+=dt;
   dummyE.set(d.r,d.r,0);dummyQ.setFromEuler(dummyE);dummyS.setScalar(2);
   dummyM.compose(d.p,dummyQ,dummyS);earthMesh.setMatrixAt(i,dummyM);
   earthMesh.setColorAt(i,dummyC.set(d.color));});
  earthMesh.count=list.length;
  earthMesh.instanceMatrix.needsUpdate=true;
  if(earthMesh.instanceColor)earthMesh.instanceColor.needsUpdate=true;
 }

 mmTimer-=dt;if(mmTimer<=0){mmTimer=.6;drawMinimap();updateHUD();}
 posSaveTimer-=dt;
 if(posSaveTimer<=0){posSaveTimer=4;
  S.pos={x:player.pos.x,y:player.pos.y,z:player.pos.z};saveSoon();}
 renderer.render(scene,camera);
}
animate();

/* exposed for smoke tests */
window.__breakEverything={smash,streamChunks,heightAt,biomeAt,
 teleport:(x,z)=>{player.pos.set(x,heightAt(Math.floor(x),Math.floor(z))+3,z);
  streamChunks(x,z,999);},
 look:(yaw,pitch)=>{player.yaw=yaw;player.pitch=pitch;},
 setPos:(x,y,z)=>{player.pos.set(x,y,z);player.vel.set(0,0,0);streamChunks(x,z,999);},
 give:(money,tool)=>{S.money+=money;if(tool!=null){S.tool=tool;
  if(!S.owned.includes(tool))S.owned.push(tool);buildToolModel();}updateHUD();},
 mobs:()=>mobs.map(m=>m.type),explodeAt,voxelAt,groundHeightAt,placeTorch,placeTorchAt,buyTorches,
 torches:()=>({inventory:S.torches,placed:placedTorches.length,
  lit:torchLights.filter(l=>l.intensity>0).length}),
 lampInfo:()=>{const s=SKILLS.find(k=>k.id==='lamp');
  return{cost:skillCost(s),locked:lampLocked(s),level:S.skills.lamp};},
 waterTiles:()=>waterCells.size,
 exposure:()=>exposure,lightAt:(x,y,z)=>lightAt(x,y,z)[0],
 torches:()=>({held:S.torches,placed:S.placedTorches.length}),placeTorchAt,buyTorches,
 rubble:()=>rubblePieces.length,rubbleMaxSize:()=>Math.max(0,...rubblePieces.map(f=>f.s)),pileTopAt,
 dropDebris:(x,y,z,n=30)=>{for(let i=0;i<n;i++)spawnDebris(x+rand(-2,2),y+rand(0,3),z+rand(-2,2),0x8a8578,2,'stone');},
 physics:()=>({debris:debris.length,fallingBodies:fallingBodies.length,
  waterCells:waterCells.size,lavaCells:lavaCells.size,fallingTotal}),
 addWater:(x,y,z,level=8)=>addFluid(waterCells,x,y,z,level,true),
 empireCenter:EMPIRE_FIXED,
 caveChunks:()=>[...chunks.values()].filter(c=>c.air.size>40).length,
 oreCount:()=>[...chunks.values()].reduce((n,c)=>n+[...c.vox.values()]
  .filter(v=>['diamond','emerald','goldOre','iron'].includes(v.kind)).length,0),
 state:()=>({money:Math.floor(S.money),destroyed:S.destroyed,tool:S.tool,mobCount:mobs.length,
  torches:S.torches,placedTorches:placedTorches.length,
  chunks:chunks.size,pos:[player.pos.x,player.pos.y,player.pos.z].map(v=>Math.round(v)),
  biome:biomeAt(Math.floor(player.pos.x),Math.floor(player.pos.z),
   heightAt(Math.floor(player.pos.x),Math.floor(player.pos.z)))})};
