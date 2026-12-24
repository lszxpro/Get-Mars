const tabs=document.querySelectorAll('.switch button'),screenShot=document.querySelector('#screen');
tabs.forEach((b,i)=>b.onclick=()=>{
 tabs.forEach(x=>x.setAttribute('aria-pressed',x===b));
 screenShot.src=i?'assets/cli.png':'assets/mars.png';
 screenShot.alt=i?'Interface de terminal CLI do Mars':'Área de trabalho do Mars';
});
const canvas=document.querySelector('canvas'),c=canvas.getContext('2d');
function paint(){
 const H=204,W=Math.round(canvas.clientWidth*H/canvas.clientHeight);
 canvas.width=W;canvas.height=H;
 const x=Math.floor(W*.766),y=91;
 const rect=(a,b,w,h,color)=>{c.fillStyle=color;c.fillRect(Math.floor(a),Math.floor(b),w,h)};
 let seed=93;
 function rand(){seed=seed*16807%2147483647;return seed/2147483647}
 const sky=c.createRadialGradient(x,y+36,4,x,y,184);
 sky.addColorStop(0,'#b1341c');sky.addColorStop(.32,'#58221d');sky.addColorStop(.73,'#1a1216');sky.addColorStop(1,'#0e0e10');rect(0,0,W,H,sky);
 for(let i=0;i<W*.78;i++){
 const a=rand()*W,b=rand()*140,col=['#6f4542','#feab82','#ffdabe','#673930'][i%4];
 rect(a,b,1,1,col);if(i%37===0){rect(a-1,b,3,1,col);rect(a,b-1,1,3,col)}}
 const sun=c.createLinearGradient(0,55,0,127);
 sun.addColorStop(0,'#ffb172');sun.addColorStop(.6,'#ff6743');sun.addColorStop(1,'#fc432b');
 for(let i=-36;i<=36;i++){let w=Math.round(Math.sqrt(1300-i*i));if(![11,17,18,24,25,26,31,32,33].includes(i))rect(x-w,y+i,w*2,1,sun)}
 for(let i=0;i<30;i++){let a=x+(rand()-.5)*218,b=95+rand()*36;rect(a,b,Math.ceil(rand()*19),1,'#f775493b')}
 function cliff(points,color,edge,texture){
 let start=points[0];
 for(let k=1;k<points.length;k++){
 const [a,b]=start,[z,t]=points[k];
 for(let i=a;i<z;i+=2){
 let v=Math.round((b+(t-b)*(i-a)/(z-a))/2)*2;
 rect(x+i,v,2,210-v,color);rect(x+i,v,2,1,edge);
 if(rand()<.42)rect(x+i,v+1,1,Math.ceil(rand()*9),texture);
 }start=points[k]}}
 cliff([[-x,112],[-130,112],[-86,117],[-68,104],[-60,104],[-57,119],[-40,123],[-30,132],[-14,134],[8,141],[29,129],[37,122],[44,122],[46,109],[58,109],[65,119],[86,89],[W,110]],'#a53523','#f65834','#c53f24');
 cliff([[-x,125],[-116,122],[-84,136],[-70,127],[-66,117],[-54,117],[-50,130],[-24,144],[-4,147],[22,141],[45,135],[54,121],[66,120],[68,94],[75,90],[78,78],[98,78],[W,86]],'#67251e','#d2492e','#843125');
 cliff([[-x,140],[-122,140],[-90,137],[-57,150],[-12,160],[32,155],[60,143],[70,130],[86,130],[98,108],[W,100]],'#3c1c1b','#9e3525','#54231e');
 cliff([[-x,164],[-114,164],[-76,181],[-55,181],[-32,174],[3,182],[50,173],[86,174],[W,159]],'#24161a','#62221e','#311d1c');
 cliff([[-x,175],[-120,174],[-90,166],[-76,164],[-62,162],[-36,162],[-22,168],[-22,177],[-5,184],[1,196],[48,189],[72,176],[95,167],[W,166]],'#100f12','#60221c','#1c1518');
 for(let i=0;i<80;i++)rect(x-110+rand()*86,170+rand()*34,Math.ceil(rand()*3),1,'#28191a');
 const rover=['0000002222000000','0000002222000000','0000000011000000','0011111111111100','0011111111111100','0011000000001100','0011000110001100','0011000110001100','0011111111111100','0011111111111100','0000000000000000','1111001111001111','1111001111001111','0110000110000110'];
 rect(x-60,141,18,10,'#180f11');
 rover.forEach((row,j)=>[...row].forEach((v,k)=>{if(v!='0')rect(x-67+2*k,134+j*2,2,2,v==='2'?'#ff684a':'#f1efeb')}));
}
new ResizeObserver(paint).observe(canvas);paint();
document.querySelectorAll('.linux-picker').forEach(p=>{
 const btn=p.querySelector('.linux-toggle'),menu=p.querySelector('.linux-menu');
 btn.onclick=e=>{
  e.stopPropagation();
  const open=menu.classList.toggle('open');
  btn.setAttribute('aria-expanded',open);
  document.querySelectorAll('.linux-picker').forEach(o=>{if(o!==p){o.querySelector('.linux-menu').classList.remove('open');o.querySelector('.linux-toggle').setAttribute('aria-expanded',false);}});
 };
});
document.addEventListener('click',()=>document.querySelectorAll('.linux-picker').forEach(p=>{p.querySelector('.linux-menu').classList.remove('open');p.querySelector('.linux-toggle').setAttribute('aria-expanded',false);}));
document.addEventListener('keydown',e=>{if(e.key==='Escape')document.querySelectorAll('.linux-picker').forEach(p=>{p.querySelector('.linux-menu').classList.remove('open');p.querySelector('.linux-toggle').setAttribute('aria-expanded',false);});});
