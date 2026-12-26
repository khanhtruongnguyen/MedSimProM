// Run after node scripts/prepare-progressive.mjs. No remote requests.
import assert from 'node:assert/strict'
import worker from '../worker/index.js'
import bank from '../.wrangler/progressive.json' with {type:'json'}
const env={SUPABASE_URL:'https://sb.invalid',SUPABASE_SERVICE_KEY:'mock',AI_API_BASE_URL:'https://ai.invalid',AI_MAIN_MODEL:'main',AI_JUDGE_MODEL:'judge'}
let active=true
globalThis.fetch=async(url,options)=>{
 if(url.endsWith('/auth/v1/user'))return Response.json({id:'test'})
 if(url.includes('/profiles?'))return Response.json([{role:'admin',daily_limit:99,is_active:active}])
 if(url.includes('/daily_usage'))return Response.json([])
 if(url.endsWith('/chat/completions')){
  const {model,messages}=JSON.parse(options.body)
  const payload=JSON.parse(messages[1].content)
  const value=model==='judge'?{items:payload.rubric.map(({points})=>({points,reason:'OK'}))}:{ids:payload.question==='?'?[]:['h01','fake'],open:false}
  return Response.json({choices:[{message:{role:'assistant',content:JSON.stringify(value)},finish_reason:'stop'}]})
 }
 throw Error(url)
}
async function call(action,body={},expected=200){
 const r=await worker.fetch(new Request('https://mock.invalid/api/progressive',{method:'POST',headers:{Authorization:'Bearer test'},body:JSON.stringify({action,...body})}),env)
 const data=await r.json()
 assert.equal(r.status,expected,JSON.stringify(data).slice(0,180))
 return data
}
active=false
await call('list',{},403)
active=true
assert.equal((await call('list')).cases.length,bank.length)
for(const c of bank){
 const {id}=c
 const start=await call('start',{id})
 assert(!start.key&&!start.exam[0].finding)
 const q=await call('ask',{id,question:'Lý do đi khám?'})
 assert.deepEqual(q.ids,['h01'])
 assert.equal(q.text,c.history.find(x=>x.id==='h01').reply)
 assert.deepEqual((await call('ask',{id,question:'?'})).ids,[])
 assert((await call('exam',{id,item:'e01'})).finding)
 const labs=await call('labs',{id,batch:['cbc']})
 assert.deepEqual(Object.keys(labs.reports),['cbc'])
 const events=[...c.exam,...c.history].map(({id})=>({type:id.startsWith('e')?'exam':'asked',id,before_batch:0}))
 const result=await call('finish',{id,orders:c.paths[0].required.map(k=>[k]),events,answers:['test']})
 assert(result.total>=70&&result.total<=100)
 assert(result.solution.includes(c.key.orientation))
}
console.log('Mock API pass:',bank.length)
