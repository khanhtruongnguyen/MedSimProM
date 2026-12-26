import {resolve,grade,eligible} from '../assets/reference.mjs'

export function report(db,c,panel){
 return c.labs.panels[panel].map(x=>{
  const t=db.tests[x.id], sim=x.origin==='simulated'
  if(!t||t.panel!==panel)throw Error(c.id+' panel '+x.id)
  const r=sim?{...x.simulated_range,kind:'range'}:resolve(db,x.id,c.patient)
  const row=sim?r:eligible(db,x.id,c.patient).find(y=>y.ref===x.ref)
  if(!row||row.unit!==x.unit||(!sim&&typeof x.value==='number'&&r?.ref!==x.ref))throw Error(c.id+' ref '+x.id)
  const numeric=typeof x.value==='number'
  const range=numeric?r:row
  let normal=false, ref='—'
  if(numeric&&range){
   if(range.kind==='range')ref=range.low==null?(range.open?'< ':'≤ ')+range.high:range.high==null?(range.open?'> ':'≥ ')+range.low:range.open?'('+range.low+' – '+range.high+')':range.low+' – '+range.high
   else ref=range.value
   normal=grade(range,x.value,x.unit)==='N'
  }else if(!numeric&&row.kind==='qualitative'){
   ref=row.value||'—'
   normal=x.value===x.expected_normal&&x.value===row.value
  }else if(row.kind==='category'){
   ref=Array.isArray(row.value)?row.value.join(' / '):row.value
  }else if(row.kind==='template'){
   ref=x.expected_normal?x.expected_normal+' (theo kịch bản)':row.value||'Mô tả'
   normal=!!x.expected_normal&&x.value===x.expected_normal
  }
  return [t.name,normal?'N':String(x.value),x.unit==='text'?'—':x.unit,ref+(sim?' (mô phỏng)':'')]
 })
}

export function score(c,orders,events=[]){
 return c.paths.map(path=>{
  const done=new Set(), log=[], facts=new Set()
  let extra=0
  orders.forEach((batch,i)=>{
   for(const e of events)if(e.before_batch===i)facts.add(e.type+':'+e.id)
   for(const id of new Set(batch)){
    if(!c.labs.panels[id]?.length)continue
    if(done.has(id))log.push([id,4,'Lặp lại'])
    else if(path.unnecessary.includes(id)){extra++;log.push([id,6,'Thừa'])}
    else if(path.before[id]&&!path.before[id].some(group=>group.every(key=>facts.has(key))))log.push([id,8,'Quá sớm'])
    done.add(id)
   }
   done.forEach(id=>facts.add('seen:'+id))
  })
  for(const id of path.required)if(!done.has(id)&&c.labs.panels[id]?.length)log.push([id,10,'Bỏ sót'])
  if(extra>=4||Object.keys(c.labs.panels).every(id=>!c.labs.panels[id].length||orders[0]?.includes(id)))log.push(['',30,'Chỉ định tràn lan'])
  return {points:Math.max(0,30-log.reduce((a,l)=>a+l[1],0)),log,path}
 }).sort((a,b)=>b.points-a.points)[0]
}
