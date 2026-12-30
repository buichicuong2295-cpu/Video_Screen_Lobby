// captions band + loading 2x + cut of the wait before the sleepy clip
const fs=require('fs'),cp=require('child_process'),path=require('path');
const [,,ff,log,avi,out]=process.argv;const dir=path.dirname(log);const F=24,XF=0.5,SP=2;
const t=fs.readFileSync(log,'utf8');const g=k=>+t.match(new RegExp('^'+k+' (\\d+)','m'))[1];
const L=g('LOBBY')-1,A=g('CUT_A'),B=g('CUT_B')-18,E=g('END');
const map=f=>{let s=Math.min(f,L)/F/SP;if(f>L)s+=(Math.min(f,A)-L)/F;if(f>B)s+=(f-B)/F-XF;return s};
const caps=[...t.matchAll(/^CAP (\d+) (.*?)\r?$/gm)].map(m=>[map(+m[1]),m[2]]);const end=map(E);
let d='';caps.forEach((c,i)=>{const n=i+1<caps.length?caps[i+1][0]:end+1;fs.writeFileSync(path.join(dir,`cap${i}.txt`),c[1]);
 d+=`,drawtext=fontfile=arialbd.ttf:textfile=cap${i}.txt:fontsize=24:fontcolor=white:x=(w-tw)/2:y=1136+(84-th)/2:enable='gte(t,${c[0].toFixed(3)})*lt(t,${n.toFixed(3)})'`});
fs.copyFileSync('C:/Windows/Fonts/arialbd.ttf',path.join(dir,'arialbd.ttf'));
const d1=(L/F/SP)+(A-L)/F;
const fc=`[0:v]split=3[a][b][c];[a]trim=end_frame=${L},setpts=(PTS-STARTPTS)/${SP},fps=24[v1];[b]trim=start_frame=${L}:end_frame=${A},setpts=PTS-STARTPTS,fps=24[v2];[c]trim=start_frame=${B}:end_frame=${E},setpts=PTS-STARTPTS,fps=24[v3];[v1][v2]concat=n=2:v=1,settb=1/24[v12];[v3]settb=1/24[v3b];[v12][v3b]xfade=transition=fade:duration=${XF}:offset=${(d1-XF).toFixed(4)},scale=in_range=pc:out_range=tv,pad=640:1220:0:0:color=0x10294f${d},format=yuv420p[v];`+
`[0:a]asplit=3[x][y][z];[x]atrim=end=${L/F},atempo=${SP}[a1];[y]atrim=start=${L/F}:end=${A/F},asetpts=PTS-STARTPTS[a2];[z]atrim=start=${B/F}:end=${E/F},asetpts=PTS-STARTPTS[a3];[a1][a2]concat=n=2:v=0:a=1[a12];[a12][a3]acrossfade=d=${XF}[au]`;
fs.writeFileSync(path.join(dir,'fc.txt'),fc);
const r=cp.spawnSync(ff,['-v','error','-y','-i',avi,'-filter_complex_script','fc.txt','-map','[v]','-map','[au]','-c:v','libx264','-preset','veryfast','-crf','18','-c:a','aac','-b:a','160k','-movflags','+faststart',out],{cwd:dir,stdio:'inherit'});
console.log('exit',r.status,'length',end.toFixed(1));caps.forEach(c=>console.log(c[0].toFixed(1),c[1]));
