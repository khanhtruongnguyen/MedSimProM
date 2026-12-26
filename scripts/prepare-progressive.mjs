import fs from 'node:fs'
import path from 'node:path'
import {report,score} from '../worker/progressive-core.mjs'
const db=JSON.parse(fs.readFileSync('assets/medsimproM_S23.json'))
const dir=process.env.S23_DIR||'../2.3'
const bank=fs.readdirSync(dir).filter(f=>/^S23_progressive_\d+\.json$/.test(f)).sort().flatMap(f=>JSON.parse(fs.readFileSync(path.join(dir,f),'utf8').replace(/^\uFEFF/,'')))
const ids=new Set(), errors=[],diff=[]
let n=0,tests=0
for(const c of bank){
 if(ids.has(c.id)||c.schema!=='medsim.s23.progressive.v1'||c.labs.db_version!==db.version||c.key.rubric.reduce((a,x)=>a+x.points,0)!==70)throw Error(c.id)
 ids.add(c.id)
 for(const p in db.panels){
  try{n+=report(db,c,p).length}catch(e){errors.push(e.message)}
 }
 for(const q of c.qa){
  tests++
  const actual=score(c,q.orders,q.events).points
  if(actual!==q.expected_order_score)diff.push([c.id,q.name,actual,q.expected_order_score])
 }
}
console.log({cases:ids.size,n,tests,errors:errors.length,diff:diff.length},errors.slice(0,6),diff.slice(0,4))
if(!ids.size||errors.length||diff.length)throw Error('Kiểm tra lại dữ liệu S23')
fs.mkdirSync('.wrangler',{recursive:true})
fs.writeFileSync('.wrangler/progressive.json',JSON.stringify(bank.map(({qa,...c})=>c)))
