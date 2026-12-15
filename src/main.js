import * as THREE from 'three';

/* ぜんぶ壊せる！ スコップから惑星破壊ドリル
   塊魂式スケールアップ × ボクセル破壊 × 破片の物理演算 */

const $ = id => document.getElementById(id);
const fmt = n => '¥' + Math.floor(n).toLocaleString('ja-JP');
const rand = (a,b)=>a+Math.random()*(b-a);
const clamp=(v,a,b)=>Math.max(a,Math.min(b,v));

const TOOLS=[
 {name:'子供用スコップ',icon:'🪣',cost:0,power:1,radius:1.0,desc:'砂場の王者。まずは砂の城から。'},
 {name:'木のシャベル',icon:'🥄',cost:60,power:3,radius:1.15,desc:'掘る力が3倍。小屋もいける。'},
 {name:'鉄のつるはし',icon:'⛏️',cost:300,power:8,radius:1.3,desc:'レンガもコンクリートも砕く。'},
 {name:'大ハンマー',icon:'🔨',cost:1200,power:20,radius:1.6,desc:'一撃の重さが違う。ビル解体用。'},
 {name:'油圧ブレーカー',icon:'🏗️',cost:5000,power:50,radius:1.9,desc:'ダダダダッ！タワーも揺れる。'},
 {name:'ダイナマイト束',icon:'🧨',cost:20000,power:130,radius:2.6,desc:'山を吹き飛ばす爆風。'},
 {name:'レーザーカッター',icon:'🔦',cost:80000,power:340,radius:2.2,desc:'都市を真っ二つに焼き切る。'},
 {name:'地震発生装置',icon:'🌋',cost:350000,power:900,radius:3.6,desc:'月面にクレーターを量産する。'},
 {name:'軌道砲',icon:'🛰️',cost:900000,power:2400,radius:3.2,desc:'宇宙から狙撃する破壊光線。'},
 {name:'惑星破壊ドリル',icon:'🌀',cost:2200000,power:6500,radius:4.6,desc:'地球のコアまで貫く最終兵器。'},
];

const SKILLS=[
 {id:'drone',name:'破壊ドローン',icon:'🤖',base:150,growth:2.3,max:10,desc:lv=>`自動で叩いてくれる（${(0.7+lv*0.45).toFixed(1)}回/秒）`},
 {id:'blast',name:'爆風アップ',icon:'💥',base:200,growth:2.4,max:10,desc:lv=>`破壊範囲と威力 +${lv*15}%`},
 {id:'money',name:'破片の売却価格',icon:'💰',base:180,growth:2.35,max:10,desc:lv=>`もらえるお金 +${lv*30}%`},
 {id:'crit',name:'弱点を見抜く目',icon:'🎯',base:250,growth:2.5,max:10,desc:lv=>`クリティカル率 ${lv*5}%（威力×6）`},
 {id:'glove',name:'連打グローブ',icon:'🧤',base:160,growth:2.2,max:8,desc:lv=>`連打の間隔が短くなる（Lv.${lv}）`},
];

const STAGES=[
 {name:'砂の城',scale:'大きさ 約2m',hp:15,reward:90,cam:13,sky:0x8fd3f4,ground:0xe8cf9a,fog:[30,90],gravity:-18,build:buildSandCastle},
 {name:'木の小屋',scale:'大きさ 約5m',hp:60,reward:380,cam:16,sky:0x87c7ee,ground:0x77b75a,fog:[35,110],gravity:-18,build:buildHut},
 {name:'レンガの家',scale:'大きさ 約10m',hp:220,reward:1500,cam:19,sky:0x7fb8e8,ground:0x6fae57,fog:[40,130],gravity:-18,build:buildHouse},
 {name:'コンクリートビル',scale:'高さ 約40m',hp:800,reward:5800,cam:28,sky:0x86b4dd,ground:0x8b9096,fog:[55,170],gravity:-18,build:buildBuilding},
 {name:'鉄骨タワー',scale:'高さ 約333m',hp:3000,reward:23000,cam:36,sky:0xf2b879,ground:0x7d8a7a,fog:[70,220],gravity:-18,build:buildTower},
 {name:'山',scale:'高さ 約1,000m',hp:11000,reward:95000,cam:42,sky:0x9fd0ef,ground:0x5f9e52,fog:[80,260],gravity:-18,build:buildMountain},
 {name:'都市の島',scale:'直径 約10km',hp:42000,reward:400000,cam:48,sky:0x7ec8e3,ground:0x2e7fb8,fog:[90,300],gravity:-18,build:buildCityIsland},
 {name:'月',scale:'直径 3,474km',hp:160000,reward:1700000,cam:44,sky:0x050914,ground:0x11131c,fog:[90,320],gravity:-4.5,build:buildMoon,space:true},
 {name:'地球',scale:'直径 12,742km',hp:650000,reward:9000000,cam:48,sky:0x02040d,ground:0x05070f,fog:[100,360],gravity:-6,build:buildEarth,space:true},
];

/* ---------- save ---------- */
let S={money:0,tool:0,owned:[0],skills:{drone:0,blast:0,money:0,crit:0,glove:0},maxStage:0,stage:0,ng:0,totalDestroyed:0,sound:true};
try{const raw=localStorage.getItem('break-everything-v1');if(raw)S={...S,...JSON.parse(raw)};}catch(e){}
const save=()=>{try{localStorage.setItem('break-everything-v1',JSON.stringify(S));}catch(e){}};

/* ---------- three ---------- */
const canvas=$('game');
const renderer=new THREE.WebGLRenderer({canvas,antialias:true});
renderer.setPixelRatio(Math.min(devicePixelRatio,2));
renderer.shadowMap.enabled=true;
renderer.shadowMap.type=THREE.PCFSoftShadowMap;
renderer.outputColorSpace=THREE.SRGBColorSpace;

const scene=new THREE.Scene();
const camera=new THREE.PerspectiveCamera(52,1,.1,600);
const sun=new THREE.DirectionalLight(0xffffff,2.6);
sun.position.set(24,36,18);sun.castShadow=true;
sun.shadow.mapSize.set(2048,2048);
sun.shadow.camera.left=-30;sun.shadow.camera.right=30;sun.shadow.camera.top=30;sun.shadow.camera.bottom=-30;
scene.add(sun,new THREE.HemisphereLight(0xcfe8ff,0x6a5138,1.15));

const ground=new THREE.Mesh(new THREE.CircleGeometry(180,48),new THREE.MeshStandardMaterial({color:0xe8cf9a,roughness:1}));
ground.rotation.x=-Math.PI/2;ground.receiveShadow=true;scene.add(ground);

/* stars */
const starGeo=new THREE.BufferGeometry();
{const p=[];for(let i=0;i<1400;i++){const r=rand(150,260),t=rand(0,Math.PI*2),ph=Math.acos(rand(-.2,1));
p.push(r*Math.sin(ph)*Math.cos(t),r*Math.cos(ph),r*Math.sin(ph)*Math.sin(t));}
starGeo.setAttribute('position',new THREE.Float32BufferAttribute(p,3));}
const stars=new THREE.Points(starGeo,new THREE.PointsMaterial({color:0xffffff,size:1.5,sizeAttenuation:false,transparent:true,opacity:0}));
scene.add(stars);

/* procedural textures */
function makeTex(draw){
 const c=document.createElement('canvas');c.width=c.height=128;const x=c.getContext('2d');
 x.fillStyle='#f2f2f2';x.fillRect(0,0,128,128);draw(x);
 const t=new THREE.CanvasTexture(c);t.wrapS=t.wrapT=THREE.RepeatWrapping;t.colorSpace=THREE.SRGBColorSpace;return t;
}
const noise=(x,n,a)=>{for(let i=0;i<n;i++){x.fillStyle=`rgba(${rand(60,160)|0},${rand(60,160)|0},${rand(60,160)|0},${a})`;x.fillRect(rand(0,128),rand(0,128),rand(1,4),rand(1,4));}};
const TEX={
 sand:makeTex(x=>noise(x,2600,.25)),
 wood:makeTex(x=>{for(let y=0;y<128;y+=18){x.fillStyle='rgba(90,55,25,.55)';x.fillRect(0,y,128,3);}noise(x,700,.18);}),
 brick:makeTex(x=>{x.strokeStyle='rgba(255,255,255,.75)';x.lineWidth=4;for(let y=0;y<=128;y+=24){x.beginPath();x.moveTo(0,y);x.lineTo(128,y);x.stroke();for(let xx=(y/24%2)*32;xx<128;xx+=64){x.beginPath();x.moveTo(xx,y);x.lineTo(xx,y+24);x.stroke();}}noise(x,900,.2);}),
 concrete:makeTex(x=>{noise(x,1800,.22);x.strokeStyle='rgba(70,70,70,.35)';x.strokeRect(2,2,124,124);}),
 rock:makeTex(x=>{noise(x,2400,.4);for(let i=0;i<14;i++){x.strokeStyle='rgba(40,40,40,.4)';x.beginPath();x.moveTo(rand(0,128),rand(0,128));x.lineTo(rand(0,128),rand(0,128));x.stroke();}}),
 plain:makeTex(x=>noise(x,500,.12)),
};
const matCache=new Map();
function mat(color,kind='plain'){
 const key=color+'/'+kind;
 if(!matCache.has(key))matCache.set(key,new THREE.MeshStandardMaterial({color,map:TEX[kind]||TEX.plain,roughness:.92,metalness:kind==='metal'?.55:.02}));
 return matCache.get(key);
}
const boxGeo=new THREE.BoxGeometry(1,1,1);

/* ---------- chunk builders ---------- */
function chunk(list,x,y,z,s,color,kind){list.push({x,y,z,s,color,kind});}
function boxShell(list,cx,cy,cz,w,h,d,step,color,kind,opts={}){
 for(let x=-w/2;x<=w/2;x+=step)for(let y=0;y<h;y+=step)for(let z=-d/2;z<=d/2;z+=step){
  const edge=Math.abs(x)>w/2-step*.6||Math.abs(z)>d/2-step*.6||y<step*.6||y>h-step*1.4;
  if(!edge)continue;
  if(opts.door&&z>d/2-step*.6&&Math.abs(x)<step*1.1&&y<step*3.2)continue;
  let c=color,k=kind;
  if(opts.windows&&Math.abs(z)>d/2-step*.6&&((Math.round(x/step)+Math.round(y/step))%3===0)&&y>step*1.5){c=0x9fd8ef;k='plain';}
  chunk(list,cx+x,cy+y,cz+z,step*.94,c,k);
 }
}
function roof(list,cx,cy,cz,w,d,step,color,kind='wood'){
 const layers=Math.ceil(Math.min(w,d)/2/step);
 for(let i=0;i<layers;i++){
  const ww=w-i*step*1.7,dd=d-i*step*1.7;if(ww<step||dd<step)break;
  for(let x=-ww/2;x<=ww/2;x+=step)for(let z=-dd/2;z<=dd/2;z+=step){
   if(Math.abs(x)<ww/2-step*.7&&Math.abs(z)<dd/2-step*.7)continue;
   chunk(list,cx+x,cy+i*step,cz+z,step*.94,color,kind);
  }
 }
}
function cone(list,cx,cy,cz,r,h,step,colorFn,kind){
 for(let y=0;y<h;y+=step){
  const rr=r*(1-y/h);
  for(let x=-rr;x<=rr;x+=step)for(let z=-rr;z<=rr;z+=step){
   const d=Math.hypot(x,z);if(d>rr||d<rr-step*1.25)continue;
   chunk(list,cx+x,cy+y,cz+z,step*.94,colorFn(x,y,z),kind);
  }
 }
}
function sphere(list,cx,cy,cz,r,step,colorFn,kind){
 for(let x=-r;x<=r;x+=step)for(let y=-r;y<=r;y+=step)for(let z=-r;z<=r;z+=step){
  const d=Math.hypot(x,y,z);if(d>r||d<r-step*1.3)continue;
  chunk(list,cx+x,cy+y,cz+z,step*.96,colorFn(x,y,z),kind);
 }
 /* core so it does not look hollow when cracked open */
 for(let i=0;i<90;i++){const v=new THREE.Vector3(rand(-1,1),rand(-1,1),rand(-1,1)).normalize().multiplyScalar(rand(0,r-step*1.6));
  chunk(list,cx+v.x,cy+v.y,cz+v.z,step*1.15,colorFn(v.x,v.y,v.z),kind);}
}

function buildSandCastle(){const L=[];
 cone(L,0,.3,0,3.4,3.4,.55,()=>0xe6c887,'sand');
 for(const [x,z] of [[-3,-2],[3,-2],[-3,2.4],[3,2.4]]){
  for(let y=.3;y<3;y+=.55)for(let a=0;a<8;a++)chunk(L,x+Math.cos(a/8*6.28)*.8,y,z+Math.sin(a/8*6.28)*.8,.52,0xdec084,'sand');
  cone(L,x,3,0+z,1,1.1,.5,()=>0xd9b978,'sand');
 }
 chunk(L,0,4.2,0,.28,0xffffff,'plain');chunk(L,.45,4.55,0,.55,0xff4757,'plain');
 return L;}
function buildHut(){const L=[];
 boxShell(L,0,.3,0,6,3.2,5,.6,0xa9743f,'wood',{door:true,windows:true});
 roof(L,0,3.6,0,7,6,.6,0x7a4a26);
 chunk(L,1.8,4.8,-1,.6,0x9a9a9a,'concrete');chunk(L,1.8,5.4,-1,.6,0x8a8a8a,'concrete');
 return L;}
function buildHouse(){const L=[];
 boxShell(L,0,.3,0,7.5,4.6,6,.62,0xb5523c,'brick',{door:true,windows:true});
 roof(L,0,5,0,8.6,7,.62,0x5b3a4a);
 chunk(L,2.4,6.4,-1.2,.62,0xa04a38,'brick');chunk(L,2.4,7,-1.2,.62,0xa04a38,'brick');
 return L;}
function buildBuilding(){const L=[];
 boxShell(L,0,.3,0,6.4,11.5,6.4,.82,0xb9bec6,'concrete',{windows:true});
 for(let x=-3;x<=3;x+=.82)for(let z=-3;z<=3;z+=.82)chunk(L,x,12.1,z,.78,0x8f959e,'concrete');
 chunk(L,0,12.9,0,.5,0xff4757,'plain');
 return L;}
function buildTower(){const L=[];const step=.72;
 for(let y=.3;y<15;y+=step){
  const w=5.6*(1-y/17)+.7;
  for(let x=-w/2;x<=w/2;x+=step)for(let z=-w/2;z<=w/2;z+=step){
   if(Math.abs(x)<w/2-step*.7&&Math.abs(z)<w/2-step*.7)continue;
   const band=Math.floor(y/2.2)%2===0;
   chunk(L,x,y,z,step*.9,band?0xe4572e:0xf4f1ea,'metal');
  }
 }
 chunk(L,0,15.6,0,.55,0xffd23f,'metal');chunk(L,0,16.3,0,.35,0xff4757,'plain');
 return L;}
function buildMountain(){const L=[];
 cone(L,0,.3,0,9.5,9.5,.85,(x,y)=>y>7?0xffffff:(Math.random()<.18?0x5f9e52:0x7a756c),'rock');
 for(let i=0;i<42;i++){const a=rand(0,6.28),r=rand(8.5,12.5);
  chunk(L,Math.cos(a)*r,.7,Math.sin(a)*r,.8,0x2e7d46,'plain');
  chunk(L,Math.cos(a)*r,1.5,Math.sin(a)*r,.55,0x37a05a,'plain');}
 return L;}
function buildCityIsland(){const L=[];
 for(let x=-11;x<=11;x+=1.4)for(let z=-11;z<=11;z+=1.4){
  if(Math.hypot(x,z)>11)continue;
  const road=Math.abs(x)<1.2||Math.abs(z)<1.2;
  chunk(L,x,.25,z,1.34,road?0x3c4148:0x69a85c,road?'concrete':'plain');
 }
 const cols=[0xc9d4dd,0xe8c39a,0xa8c6e0,0xdba7a7,0xb7d7b0];
 for(let gx=-9;gx<=9;gx+=4.6)for(let gz=-9;gz<=9;gz+=4.6){
  if(Math.abs(gx)<2.5||Math.abs(gz)<2.5||Math.hypot(gx,gz)>9.5)continue;
  const h=rand(2.5,7.5);
  boxShell(L,gx+rand(-.5,.5),.8,gz+rand(-.5,.5),2.6,h,2.6,.84,cols[Math.random()*cols.length|0],'concrete',{windows:true});
 }
 return L;}
function buildMoon(){const L=[];
 sphere(L,0,8,0,7.2,1.05,(x,y,z)=>{
  const crater=Math.sin(x*1.7)*Math.cos(z*1.4)+Math.sin(y*2.1)>.95;
  return crater?0x8d8d94:(Math.random()<.25?0xb9b9c0:0xa9a9b2);
 },'rock');
 return L;}
function buildEarth(){const L=[];
 sphere(L,0,8.6,0,8.2,1.12,(x,y,z)=>{
  if(Math.abs(y)>6.7)return 0xffffff;
  const n=Math.sin(x*.75+2)*Math.cos(z*.62)+Math.sin((x+z)*.48)+Math.cos(y*.8)*.55;
  if(n>.72)return Math.abs(y)>4.6?0xc9b37e:0x3f9e4d;
  if(n>.38)return 0x62b85e;
  return Math.random()<.18?0x2b7fd4:0x1d63b8;
 },'plain');
 for(let i=0;i<110;i++){const v=new THREE.Vector3(rand(-1,1),rand(-.8,.8),rand(-1,1)).normalize().multiplyScalar(8.75);
  chunk(L,v.x,8.6+v.y,v.z,rand(.55,1),0xffffff,'plain');}
 return L;}

/* ---------- game state ---------- */
let stageIdx=clamp(S.stage,0,STAGES.length-1);
let hp=1,hpMax=1,totalChunks=0,chunks=[],debris=[],particles=[],rings=[];
let targetGroup=new THREE.Group();scene.add(targetGroup);
let transitioning=false,lastHit=0,combo=0,comboUntil=0,shake=0,swing=0,autoAcc=0;
let azimuth=.65,polar=1.08,camDist=16,camDistTarget=16,zoomPulse=0;

function clearGroup(g){while(g.children.length)g.remove(g.children[0]);}
function loadStage(idx,announce=true){
 stageIdx=idx;S.stage=idx;save();
 const st=STAGES[idx];
 hp=hpMax=st.hp;
 clearGroup(targetGroup);chunks=[];debris.forEach(d=>scene.remove(d.mesh));debris=[];
 const defs=st.build();totalChunks=defs.length;
 for(const d of defs){
  const m=new THREE.Mesh(boxGeo,mat(d.color,d.kind));
  m.position.set(d.x,d.y,d.z);m.scale.setScalar(d.s);
  m.castShadow=!st.space;m.receiveShadow=true;
  m.userData={size:d.s,home:m.position.clone()};
  targetGroup.add(m);chunks.push(m);
 }
 scene.background=new THREE.Color(st.sky);
 scene.fog=new THREE.Fog(st.sky,st.fog[0],st.fog[1]);
 ground.material.color.set(st.ground);
 ground.visible=!st.space;
 stars.material.opacity=st.space?1:0;
 sun.intensity=st.space?2.9:2.6;
 camDistTarget=st.cam;zoomPulse=1; /* 塊魂式：ステージが変わるたびグッと引く */
 $('stageLabel').textContent=`STAGE ${idx+1} / ${STAGES.length}${S.ng?`　・　${S.ng+1}周目`:''}`;
 $('stageName').textContent=st.name;
 $('stageScale').textContent=st.scale+(idx>0?`　（前の${STAGES[idx-1].name}が豆粒サイズ）`:'');
 $('prevStage').disabled=idx===0;
 $('nextStage').disabled=idx>=S.maxStage;
 updateHUD();
 if(announce)banner(`${st.name}\n${st.scale}`);
}
function banner(text){
 const b=$('banner');b.innerText=text;b.classList.remove('hidden');
 b.style.animation='none';void b.offsetWidth;b.style.animation='';
 clearTimeout(banner.t);banner.t=setTimeout(()=>b.classList.add('hidden'),1500);
}
function updateHUD(){
 const st=STAGES[stageIdx];
 $('money').textContent=fmt(S.money);
 $('hpBar').style.width=clamp(hp/hpMax*100,0,100)+'%';
 $('hpText').textContent=`耐久 ${Math.max(0,Math.ceil(hp)).toLocaleString()} / ${hpMax.toLocaleString()}　・　残り ${chunks.length} 塊`;
 const t=TOOLS[S.tool];
 $('toolIcon').textContent=t.icon;$('toolName').textContent=t.name;
 $('toolPower').textContent=`威力 ${t.power.toLocaleString()}　範囲 ${t.radius.toFixed(1)}`;
 $('shopMoney').textContent=fmt(S.money);
 const canBuy=TOOLS.some((t,i)=>!S.owned.includes(i)&&S.money>=t.cost)||
   SKILLS.some(s=>S.skills[s.id]<s.max&&S.money>=skillCost(s));
 $('shopBtn').classList.toggle('affordable',canBuy);
}
const skillCost=s=>Math.floor(s.base*Math.pow(s.growth,S.skills[s.id]));
const moneyMul=()=>(1+S.skills.money*.3)*Math.pow(3,S.ng);
const blastMul=()=>1+S.skills.blast*.15;

/* ---------- sound (synth, no assets) ---------- */
let AC=null;
function sound(kind,power=1){
 if(!S.sound)return;
 try{
  AC=AC||new (window.AudioContext||window.webkitAudioContext)();
  if(AC.state==='suspended')AC.resume();
  const t=AC.currentTime;
  const osc=AC.createOscillator(),g=AC.createGain();
  osc.type='sine';
  osc.frequency.setValueAtTime(kind==='boom'?90:kind==='crit'?520:170,t);
  osc.frequency.exponentialRampToValueAtTime(kind==='boom'?28:55,t+(kind==='boom'?.7:.18));
  g.gain.setValueAtTime(clamp(.12+power*.02,0,.5),t);
  g.gain.exponentialRampToValueAtTime(.001,t+(kind==='boom'?.8:.22));
  osc.connect(g).connect(AC.destination);osc.start(t);osc.stop(t+.85);
  const len=AC.sampleRate*(kind==='boom'?.6:.12),buf=AC.createBuffer(1,len,AC.sampleRate),d=buf.getChannelData(0);
  for(let i=0;i<len;i++)d[i]=(Math.random()*2-1)*(1-i/len);
  const src=AC.createBufferSource();src.buffer=buf;
  const f=AC.createBiquadFilter();f.type='lowpass';f.frequency.value=kind==='boom'?500:1800;
  const ng=AC.createGain();ng.gain.value=kind==='boom'?.5:.22;
  src.connect(f).connect(ng).connect(AC.destination);src.start(t);
 }catch(e){}
}

/* ---------- destruction ---------- */
function spawnParticles(pos,color,n=26,speed=7){
 const geo=new THREE.BufferGeometry(),p=new Float32Array(n*3),vel=[];
 for(let i=0;i<n;i++){p.set([pos.x,pos.y,pos.z],i*3);
  vel.push(new THREE.Vector3(rand(-1,1),rand(-.2,1.2),rand(-1,1)).normalize().multiplyScalar(rand(speed*.35,speed)));}
 geo.setAttribute('position',new THREE.BufferAttribute(p,3));
 const pts=new THREE.Points(geo,new THREE.PointsMaterial({color,size:.28,transparent:true,opacity:.95}));
 scene.add(pts);particles.push({pts,vel,life:1});
}
function ring(pos,color=0xffd23f,max=7){
 const m=new THREE.Mesh(new THREE.RingGeometry(.85,1,48),
  new THREE.MeshBasicMaterial({color,transparent:true,opacity:.9,side:THREE.DoubleSide,depthWrite:false}));
 m.position.copy(pos);m.lookAt(camera.position);scene.add(m);
 rings.push({m,life:1,max});
}
function popup(text,crit=false){
 const el=document.createElement('div');el.className='popup'+(crit?' crit':'');el.textContent=text;
 el.style.left=rand(38,60)+'%';el.style.top=rand(34,52)+'%';
 el.style.fontSize=rand(17,25)+'px';
 $('popups').appendChild(el);setTimeout(()=>el.remove(),950);
}
function makeDebris(mesh,from,force){
 targetGroup.remove(mesh);scene.add(mesh);
 const dir=mesh.position.clone().sub(from);
 if(dir.lengthSq()<.01)dir.set(rand(-1,1),1,rand(-1,1));
 dir.normalize();
 const vel=dir.multiplyScalar(rand(force*.55,force*1.25));
 vel.y+=rand(2.5,force*.75);
 debris.push({mesh,vel,ang:new THREE.Vector3(rand(-6,6),rand(-6,6),rand(-6,6)),life:rand(3,4.6),size:mesh.userData.size});
 if(debris.length>380){const old=debris.shift();scene.remove(old.mesh);}
}
function pickImpact(){
 if(!chunks.length)return new THREE.Vector3(0,4,0);
 const camDir=camera.position.clone().normalize();
 let best=null,bestScore=-1e9;
 for(let i=0;i<Math.min(90,chunks.length);i++){
  const m=chunks[Math.random()*chunks.length|0];
  const score=m.position.clone().normalize().dot(camDir)+Math.random()*.9;
  if(score>bestScore){bestScore=score;best=m;}
 }
 return best.position.clone();
}
function hit(auto=false){
 if(transitioning||hp<=0||!chunks.length)return;
 const now=performance.now();
 const cooldown=auto?0:Math.max(55,190-S.skills.glove*16);
 if(!auto&&now-lastHit<cooldown)return;
 lastHit=now;
 const tool=TOOLS[S.tool],st=STAGES[stageIdx];
 const crit=Math.random()<S.skills.crit*.05;
 combo=now<comboUntil?combo+1:1;comboUntil=now+1400;
 const comboMul=1+Math.min(combo,40)*.012;
 let dmg=tool.power*blastMul()*comboMul*(crit?6:1)*(auto?.55:1);
 dmg=Math.min(dmg,hp);
 hp-=dmg;
 swing=1;shake=Math.min(1.4,.22+Math.log10(tool.power+1)*.24+(crit?.5:0));
 const impact=pickImpact();
 const frac=dmg/hpMax;
 const removeCount=clamp(Math.round(totalChunks*frac*(crit?1.5:1)),1,chunks.length);
 const radius=tool.radius*blastMul()*(crit?1.7:1)*(stageIdx>=6?1.9:1);
 chunks.sort((a,b)=>a.position.distanceToSquared(impact)-b.position.distanceToSquared(impact));
 const victims=chunks.splice(0,removeCount);
 const force=5+radius*2.4+Math.log10(tool.power+1)*2;
 victims.forEach((m,i)=>makeDebris(m,impact,force*(i<removeCount*.3?1.35:.85)));
 /* survivors shudder */
 for(let i=0;i<Math.min(50,chunks.length);i++){
  const m=chunks[i];if(m.position.distanceTo(impact)<radius*2.2)
   m.position.add(new THREE.Vector3(rand(-.09,.09),rand(-.05,.09),rand(-.09,.09)));
 }
 const earn=st.reward*frac*moneyMul()*comboMul;
 S.money+=earn;
 spawnParticles(impact,crit?0xff5ee1:0xd8c49a,crit?60:30,crit?13:8);
 ring(impact,crit?0xff5ee1:0xffd23f,radius*2.6);
 popup((crit?'CRITICAL ':'')+fmt(earn),crit);
 $('combo').textContent=combo>=4?`${combo} COMBO ×${comboMul.toFixed(2)}`:'';
 sound(crit?'crit':'hit',Math.log10(tool.power+1));
 updateHUD();save();
 if(hp<=0)destroyStage();
}
function destroyStage(){
 transitioning=true;
 const st=STAGES[stageIdx],center=new THREE.Vector3(0,stageIdx>=7?8:5,0);
 const rest=chunks.splice(0,chunks.length);
 rest.forEach(m=>makeDebris(m,center,rand(11,20)));
 spawnParticles(center,0xffa63f,180,20);spawnParticles(center,0xffffff,100,14);
 ring(center,0xffffff,34);ring(center,0xff7a2f,24);
 shake=2.2;sound('boom',8);
 const bonus=Math.floor(st.reward*.35*moneyMul());
 S.money+=bonus;S.totalDestroyed++;
 banner(stageIdx===STAGES.length-1?'🌍 地球、完壊！':`${st.name}、完壊！\nボーナス ${fmt(bonus)}`);
 if(stageIdx+1>S.maxStage)S.maxStage=Math.min(stageIdx+1,STAGES.length-1);
 updateHUD();save();
 setTimeout(()=>{
  transitioning=false;
  if(stageIdx<STAGES.length-1)loadStage(stageIdx+1);
  else{
   $('endingStats').textContent=`完壊した回数 ${S.totalDestroyed} 回　・　所持金 ${fmt(S.money)}　・　装備 ${TOOLS[S.tool].name}`;
   $('ending').classList.remove('hidden');
   loadStage(stageIdx,false);
  }
 },2400);
}

/* ---------- tool model in hand ---------- */
const toolGroup=new THREE.Group();scene.add(toolGroup);
function part(geo,color,x,y,z,rx=0,ry=0,rz=0,metal=false){
 const m=new THREE.Mesh(geo,new THREE.MeshStandardMaterial({color,roughness:metal?.35:.8,metalness:metal?.7:0}));
 m.position.set(x,y,z);m.rotation.set(rx,ry,rz);toolGroup.add(m);return m;
}
function buildToolModel(){
 clearGroup(toolGroup);const i=S.tool;
 const wood=0x9a6a38,steel=0xb9c2cc;
 if(i===0){part(new THREE.CylinderGeometry(.05,.05,.85,8),0xffd23f,0,.25,0,0,0,.5);
  part(new THREE.BoxGeometry(.42,.5,.08),0xff6b9d,.28,-.18,0,0,0,.5);}
 else if(i===1){part(new THREE.CylinderGeometry(.06,.06,1.15,8),wood,0,.25,0,0,0,.5);
  part(new THREE.BoxGeometry(.5,.65,.07),steel,.36,-.28,0,0,0,.5,true);}
 else if(i===2){part(new THREE.CylinderGeometry(.06,.06,1.25,8),wood,0,0,0,0,0,.45);
  part(new THREE.TorusGeometry(.55,.07,8,18,Math.PI),steel,.3,.55,0,0,0,2.4,true);}
 else if(i===3){part(new THREE.CylinderGeometry(.07,.07,1.25,8),wood,0,-.1,0,0,0,.45);
  part(new THREE.BoxGeometry(.95,.42,.42),0x555f6b,.35,.55,0,0,0,.45,true);}
 else if(i===4){part(new THREE.BoxGeometry(.42,.95,.42),0xffb020,0,.15,0,0,0,.3,true);
  part(new THREE.CylinderGeometry(.03,.11,.85,8),steel,.22,-.62,0,0,0,.3,true);}
 else if(i===5){for(let k=-1;k<=1;k++)part(new THREE.CylinderGeometry(.13,.13,.85,10),0xd92b2b,k*.27,0,0,0,0,.35);
  part(new THREE.BoxGeometry(.85,.16,.3),0x333333,0,.12,0,0,0,.35);}
 else if(i===6){part(new THREE.BoxGeometry(.34,.34,1.15),0x39415e,0,0,0,.5,0,0,true);
  part(new THREE.CylinderGeometry(.1,.16,.45,10),0x53e9ff,0,.28,-.55,.5,0,0,true);}
 else if(i===7){part(new THREE.SphereGeometry(.48,20,14),0x7a2ea0,0,.1,0,0,0,0,true);
  part(new THREE.TorusGeometry(.68,.06,8,36),0xff7a2f,0,.1,0,1.1,.4,0,true);}
 else if(i===8){part(new THREE.CylinderGeometry(.16,.3,1.35,10),0xd7dee8,0,0,0,.8,0,0,true);
  part(new THREE.BoxGeometry(1.15,.08,.42),0x2b6cb0,0,.42,.25,0,0,.2,true);}
 else{ /* 惑星破壊ドリル */
  part(new THREE.ConeGeometry(.62,1.9,20),0xc7d0da,0,-.35,-.35,2.25,0,0,true);
  for(let k=0;k<4;k++)part(new THREE.TorusGeometry(.55-k*.11,.07,8,24),0xff7a2f,0,.28-k*.36,-.05-k*.24,1.05,0,0,true);
  part(new THREE.CylinderGeometry(.3,.3,.8,12),0x39415e,0,.72,.35,1.05,0,0,true);
 }
 toolGroup.scale.setScalar(i>=9?1.35:1);
}

/* ---------- shop ---------- */
let shopTab='tools';
function renderShop(){
 $('tabTools').classList.toggle('active',shopTab==='tools');
 $('tabSkills').classList.toggle('active',shopTab==='skills');
 const list=$('shopList');list.innerHTML='';
 if(shopTab==='tools'){
  TOOLS.forEach((t,i)=>{
   const owned=S.owned.includes(i),equipped=S.tool===i;
   const b=document.createElement('button');
   b.className='shop-item'+(equipped?' equipped':owned?' owned':'');
   b.disabled=!owned&&S.money<t.cost;
   b.innerHTML=`<span class="icon">${t.icon}</span><span><b>${t.name}</b><small>${t.desc}<br>威力 ${t.power.toLocaleString()}　・　範囲 ${t.radius.toFixed(1)}</small></span><span class="price">${equipped?'装備中':owned?'装備する':fmt(t.cost)}</span>`;
   b.onclick=()=>{
    if(!owned){if(S.money<t.cost)return;S.money-=t.cost;S.owned.push(i);banner(`${t.icon} ${t.name}！`);sound('crit',4);}
    S.tool=i;buildToolModel();save();updateHUD();renderShop();
   };
   list.appendChild(b);
  });
 }else{
  SKILLS.forEach(s=>{
   const lv=S.skills[s.id],maxed=lv>=s.max,cost=maxed?0:skillCost(s);
   const b=document.createElement('button');
   b.className='shop-item';b.disabled=maxed||S.money<cost;
   b.innerHTML=`<span class="icon">${s.icon}</span><span><b>${s.name}　Lv.${lv}/${s.max}</b><small>${maxed?'最大レベル':s.desc(lv+1)}</small></span><span class="price">${maxed?'MAX':fmt(cost)}</span>`;
   b.onclick=()=>{if(S.money<cost||maxed)return;S.money-=cost;S.skills[s.id]++;sound('crit',3);save();updateHUD();renderShop();};
   list.appendChild(b);
  });
 }
 updateHUD();
}
$('shopBtn').onclick=()=>{$('shop').classList.remove('hidden');renderShop();};
$('toolBtn').onclick=()=>{$('shop').classList.remove('hidden');shopTab='tools';renderShop();};
$('closeShop').onclick=()=>$('shop').classList.add('hidden');
$('tabTools').onclick=()=>{shopTab='tools';renderShop();};
$('tabSkills').onclick=()=>{shopTab='skills';renderShop();};
$('resetBtn').onclick=()=>{if(confirm('セーブを消して、子供用スコップからやり直す？')){
 localStorage.removeItem('break-everything-v1');location.reload();}};

/* ---------- input ---------- */
let dragging=false,moved=0,lastX=0,lastY=0,downAt=0;
canvas.addEventListener('pointerdown',e=>{dragging=true;moved=0;lastX=e.clientX;lastY=e.clientY;downAt=performance.now();canvas.setPointerCapture(e.pointerId);});
canvas.addEventListener('pointermove',e=>{
 if(!dragging)return;
 const dx=e.clientX-lastX,dy=e.clientY-lastY;lastX=e.clientX;lastY=e.clientY;
 moved+=Math.abs(dx)+Math.abs(dy);
 if(moved>7){azimuth-=dx*.006;polar=clamp(polar-dy*.005,.45,1.45);}
});
canvas.addEventListener('pointerup',e=>{dragging=false;if(moved<=7&&performance.now()-downAt<450)hit();});
canvas.addEventListener('wheel',e=>{e.preventDefault();camDistTarget=clamp(camDistTarget+e.deltaY*.02,9,70);},{passive:false});
$('smashBtn').addEventListener('pointerdown',e=>{e.preventDefault();hit();});
addEventListener('keydown',e=>{if(e.code==='Space'){e.preventDefault();hit();}
 if(e.key==='ArrowLeft')azimuth+=.18;if(e.key==='ArrowRight')azimuth-=.18;});
$('prevStage').onclick=()=>{if(stageIdx>0&&!transitioning)loadStage(stageIdx-1);};
$('nextStage').onclick=()=>{if(stageIdx<S.maxStage&&!transitioning)loadStage(stageIdx+1);};
$('respawn').onclick=()=>{if(!transitioning)loadStage(stageIdx);};
$('soundBtn').textContent=S.sound?'🔊':'🔇';
$('soundBtn').onclick=()=>{S.sound=!S.sound;$('soundBtn').textContent=S.sound?'🔊':'🔇';save();};
$('ngPlusBtn').onclick=()=>{S.ng++;S.maxStage=0;$('ending').classList.add('hidden');save();loadStage(0);banner(`${S.ng+1}周目！\n報酬×${Math.pow(3,S.ng)}`);};
$('freeBtn').onclick=()=>$('ending').classList.add('hidden');

/* ---------- loop ---------- */
function resize(){
 renderer.setSize(innerWidth,innerHeight,false);
 camera.aspect=innerWidth/innerHeight;camera.updateProjectionMatrix();
}
addEventListener('resize',resize);resize();

const clock=new THREE.Clock();
const lookTarget=new THREE.Vector3();
function animate(){
 requestAnimationFrame(animate);
 const dt=Math.min(clock.getDelta(),.05),t=clock.elapsedTime;
 const st=STAGES[stageIdx];

 /* auto drone */
 if(S.skills.drone>0&&!transitioning){
  autoAcc+=dt*(0.7+S.skills.drone*.45);
  while(autoAcc>=1){autoAcc-=1;hit(true);}
 }
 if(performance.now()>comboUntil&&combo){combo=0;$('combo').textContent='';}

 /* debris physics: gravity, bounce, friction, spin */
 for(let i=debris.length-1;i>=0;i--){
  const d=debris[i];d.life-=dt;
  d.vel.y+=st.gravity*dt;
  d.mesh.position.addScaledVector(d.vel,dt);
  d.mesh.rotation.x+=d.ang.x*dt;d.mesh.rotation.y+=d.ang.y*dt;d.mesh.rotation.z+=d.ang.z*dt;
  const floor=(st.space?-26:0)+d.size/2;
  if(d.mesh.position.y<floor){
   d.mesh.position.y=floor;
   if(Math.abs(d.vel.y)>1.4){d.vel.y*=-.42;d.vel.x*=.72;d.vel.z*=.72;d.ang.multiplyScalar(.6);}
   else{d.vel.y=0;d.vel.x*=.86;d.vel.z*=.86;d.ang.multiplyScalar(.8);}
  }
  if(d.life<.7)d.mesh.scale.setScalar(Math.max(.01,d.size*d.life/.7));
  if(d.life<=0){scene.remove(d.mesh);debris.splice(i,1);}
 }
 /* particles & rings */
 for(let i=particles.length-1;i>=0;i--){
  const p=particles[i];p.life-=dt*1.15;
  const arr=p.pts.geometry.attributes.position;
  p.vel.forEach((v,j)=>{v.y+=st.gravity*.45*dt;
   arr.setXYZ(j,arr.getX(j)+v.x*dt,arr.getY(j)+v.y*dt,arr.getZ(j)+v.z*dt);});
  arr.needsUpdate=true;p.pts.material.opacity=Math.max(0,p.life);
  if(p.life<=0){scene.remove(p.pts);particles.splice(i,1);}
 }
 for(let i=rings.length-1;i>=0;i--){
  const r=rings[i];r.life-=dt*2.1;
  const s=1+(1-r.life)*r.max;r.m.scale.setScalar(s);
  r.m.material.opacity=Math.max(0,r.life*.9);r.m.lookAt(camera.position);
  if(r.life<=0){scene.remove(r.m);rings.splice(i,1);}
 }

 /* idle motion: target breathes / planet rotates slowly */
 targetGroup.rotation.y+=dt*(st.space?.045:.012);
 targetGroup.position.y=Math.sin(t*1.3)*.07;

 /* camera: katamari zoom-out on stage change + shake */
 zoomPulse=Math.max(0,zoomPulse-dt*.55);
 camDist+=(camDistTarget*(1+zoomPulse*.85)-camDist)*Math.min(1,dt*2.4);
 const centerY=stageIdx>=7?8.2:stageIdx>=4?5.2:2.6;
 lookTarget.set(0,centerY,0);
 shake=Math.max(0,shake-dt*3.2);
 camera.position.set(
  Math.sin(azimuth)*Math.sin(polar)*camDist+rand(-1,1)*shake*.14,
  centerY+Math.cos(polar)*camDist+rand(-1,1)*shake*.1,
  Math.cos(azimuth)*Math.sin(polar)*camDist);
 camera.lookAt(lookTarget);

 /* tool in hand, swings on hit */
 swing=Math.max(0,swing-dt*5.5);
 const swingCurve=Math.sin((1-swing)*Math.PI);
 const offset=new THREE.Vector3(1.05,-.95,-2.6+swingCurve*.75).applyQuaternion(camera.quaternion);
 toolGroup.position.copy(camera.position).add(offset);
 toolGroup.quaternion.copy(camera.quaternion);
 toolGroup.rotateX(-.35-swingCurve*1.05);
 toolGroup.rotateZ(.25);
 if(S.tool===9)toolGroup.rotateY(t*14); /* drill spins */
 renderer.render(scene,camera);
}

buildToolModel();
loadStage(stageIdx);
animate();

/* exposed for smoke tests */
window.__breakEverything={hit,loadStage,state:()=>({stage:stageIdx,hp,chunks:chunks.length,money:S.money,tool:S.tool})};
