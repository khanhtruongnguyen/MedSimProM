// medsimproM v1 • use ISO dates, no dependency
function date(s){
 if(typeof s!=='string'||!/^\d{4}-\d{2}-\d{2}$/.test(s))return null
 const d=new Date(s+'T00:00:00Z')
 return Number.isFinite(+d)&&d.toISOString().slice(0,10)===s?d:null
}
function edge(d,x){
 if(!x)return Infinity
 const n=Number(x.slice(0,-1)),u=x.slice(-1)
 if(u==='d')return +d+n*86400000
 let m=d.getUTCMonth()+n*(u==='y'?12:1),y=d.getUTCFullYear()
 return Date.UTC(y,m,Math.min(d.getUTCDate(),new Date(Date.UTC(y,m+1,0)).getUTCDate()))
}
export function eligible(db,id,p={}){
 const birth=date(p.birth),at=date(p.at)
 if(!birth||!at||at<birth||p.pregnant||p.preterm||!['M','F','*',undefined].includes(p.sex))return []
 return db.records.filter(r=>{
  if(r.id!==id||!(r.sex==='*'||r.sex===p.sex))return false
  const [a,b]=r.age.split(':')
  return at>=edge(birth,a)&&at<edge(birth,b)
 }).sort((a,b)=>db.sources[a.source].rank-db.sources[b.source].rank)
}
export function resolve(db,id,p={},source){
 const rows=eligible(db,id,p)
 if(!rows.length)return null
 if(source)return rows.find(r=>r.source===source&&r.kind==='range')||null
 if(['RAPTT','APTT_DELTA','TT_DELTA'].includes(id)&&rows.some(r=>r.kind==='threshold'))return rows.find(r=>r.kind==='threshold')
 return rows.find(r=>r.auto)||null
}
export function grade(r,value,unit){
 if(r?.kind==='threshold'&&['TT_DELTA','APTT_DELTA'].includes(r.id)&&unit==='s'&&Number.isFinite(value))return value>Number(r.value.slice(1))?'H':'UNKNOWN'
 if(!r||value==null||value===''||!Number.isFinite(value)||value<0||r.unit!==unit)return 'UNKNOWN'
 if(r.kind==='threshold'&&r.value==='>1.2'&&r.id==='RAPTT')return value>1.2?'H':'UNKNOWN'
 if(r.kind!=='range'||(r.low==null&&r.high==null))return 'UNKNOWN'
 if(r.low!=null&&(value<r.low||r.open&&value===r.low))return 'L'
 if(r.high!=null&&(value>r.high||r.open&&value===r.high))return 'H'
 return 'N'
}
export function makeContext(db,mode,patient,ids,sources={}){
 if(!Object.hasOwn(db.ai,mode))throw Error('Unknown mode')
 let tests=[...new Set(ids)].map(id=>{
  const t=db.tests[id]
  if(!t||!Object.hasOwn(db.tests,id))throw Error('Unknown test: '+id)
  let r=resolve(db,id,patient,sources[id])
  return {id,name:t.name,reference:r,source:r?db.sources[r.source]:null,other:r?[]:eligible(db,id,patient).filter(x=>['category','qualitative','template'].includes(x.kind)),hint:db.context[t.panel]}
 })
 return {version:db.version,instructions:db.ai[mode],missing:db.policy.missing,tests}
}
