export function mount(open,call,user){
 const el=(tag,text='',css='')=>{
  const x=document.createElement(tag)
  x.className=css
  x.textContent=text
  return x
 }
 const dlg=el('dialog','','mx-auto my-auto w-full max-w-4xl rounded-2xl bg-white text-zinc-800 text-sm backdrop:bg-black/50')
 dlg.style.height='92dvh'
 dlg.setAttribute('aria-label','Bệnh nhân ảo S2.3')
 document.body.append(dlg)
 const card='rounded-xl border p-3 whitespace-pre-wrap', field='w-full rounded-xl border p-3 bg-white'
 const title=t=>el('h3',t,'font-semibold text-base')
 const btn=(text,fn,primary=false)=>{
  const b=el('button',text,'rounded-xl px-4 py-2 border font-medium '+(primary?'bg-zinc-900 text-white':'bg-white'))
  b.onclick=()=>run(fn)
  return b
 }
 const header=el('header','','flex items-center justify-between gap-2 px-4 py-3 border-b')
 const status=el('p','','text-sm px-4 bg-amber-50')
 status.setAttribute('role','status')
 const body=el('div','','overflow-auto p-4 sm:p-6 space-y-4 flex-1')
 const frame=el('div','','flex flex-col h-full')
 frame.append(header,status,body)
 dlg.append(frame)
 let busy=false,owner,bank,s
 async function run(fn){
  if(busy)return
  busy=true
  status.textContent='Đang xử lý…'
  body.inert=true
  try{await fn();status.textContent=''}
  catch(e){status.textContent=e.message}
  finally{body.inert=false;busy=false}
 }
 function reset(){
  s=null
  body.replaceChildren()
  header.replaceChildren(title('Huyết học · S2.3'),btn('Đóng',()=>dlg.close()))
 }
 open.onclick=()=>{
  if(owner!==user()){owner=user();bank=null;reset()}
  dlg.showModal()
  if(!s)run(picker)
 }
 async function picker(){
  reset()
  body.append(title('Chọn bệnh nhân'),el('p','Tự khai thác dữ kiện trước khi chỉ định. Mỗi câu hỏi và lần chấm bài sử dụng lượt AI. Kết quả khám và phiếu xét nghiệm lấy từ kịch bản.'))
  body.append(btn('Tải danh sách',picker))
  bank??=(await call({action:'list'})).cases
  body.lastChild.remove()
  const select=el('select','',field)
  select.setAttribute('aria-label','Chọn mã ca')
  select.add(new Option('Ngẫu nhiên trong '+bank.length+' ca',''))
  for(const c of bank)select.add(new Option(c.id+' · '+({basic:'Cơ bản',medium:'Trung bình',expert:'Khó'})[c.difficulty],c.id))
  body.append(select,btn('Tiếp nhận bệnh nhân',async()=>{
   const id=select.value||bank[Math.floor(Math.random()*bank.length)].id
   const data=await call({action:'start',id})
   s={id,...data,phase:0,max:0,events:[],orders:[],notes:[],answers:['','',''],draft:'',chat:[],findings:{},reports:[]}
   render()
  },true))
 }
 const api=(action,data={})=>call({id:s.id,action,...data})
 function nav(i){
  s.phase=i;s.max=Math.max(i,s.max);render()
 }
 function render(){
  const a=s.intro
  header.replaceChildren(title(s.id+' · '+a.sex+' · '+a.age),btn('Tạm đóng',()=>dlg.close()))
  const bar=el('div','','flex flex-wrap gap-2')
  const stages=['Hỏi bệnh','Khám','Xét nghiệm','Nộp bài']
  stages.forEach((t,i)=>{
   const b=btn((i+1)+'. '+t,()=>nav(i),i===s.phase)
   b.disabled=i>s.max||!!s.result
   if(b.disabled)b.classList.add('opacity-50')
   bar.append(b)
  })
  body.replaceChildren(el('p',a.speaker+' · '+a.reason,card+' bg-zinc-50'),bar)
  if(s.phase>0||s.result){
   const d=el('details','',card)
   d.append(el('summary','Hồ sơ đã khai thác · '+s.notes.length+' ghi nhận','cursor-pointer font-semibold'))
   for(const note of s.notes)d.append(el('p',note,'mt-3'))
   body.append(d)
  }
  if(s.result)results()
  else{
   ;[ask,exam,labs,submit][s.phase]()
   if(s.phase<3)body.append(btn('Tiếp tục → '+stages[s.phase+1],()=>nav(s.phase+1),true))
  }
  body.append(btn('Đổi ca',()=>{if(s.result||confirm('Kết thúc và bỏ tiến trình của ca này?'))return picker()}))
  body.scrollTop=0
 }
 function ask(){
  const log=el('div','','max-h-72 overflow-auto space-y-2')
  function bubble([q,r]){
   log.append(el('p',q,card+' ml-8 bg-slate-50'),el('p',r,card+' mr-8'))
   log.scrollTop=log.scrollHeight
  }
  const input=el('textarea','',field)
  input.placeholder='Hỏi bệnh nhân về bệnh sử, tiền sử…'
  input.maxLength=600;input.value=s.draft
  input.oninput=()=>s.draft=input.value
  const send=btn('Hỏi bệnh nhân',async()=>{
   const question=input.value.trim()
   if(!question)return
   const r=await api('ask',{question,context:s.chat.slice(-3)})
   for(const id of r.ids)s.events.push({type:'asked',id,before_batch:s.orders.length})
   s.chat.push([question,r.text])
   s.notes.push(question+'\n'+r.text)
   bubble([question,r.text])
   input.value=s.draft=''
  })
  input.onkeydown=e=>{if(e.key==='Enter'&&!e.shiftKey&&!e.isComposing){e.preventDefault();send.click()}}
  body.append(log,input,send)
  s.chat.forEach(bubble)
 }
 function exam(){
  const list=el('div','','grid sm:grid-cols-2 gap-2')
  for(const x of s.exam){
   const b=btn(x.action,async()=>{
    const r=await api('exam',{item:x.id})
    s.findings[x.id]=r.finding
    s.notes.push(x.action+' · '+r.finding)
    s.events.push({type:'exam',id:x.id,before_batch:s.orders.length})
    show()
   })
   b.classList.add('text-left')
   function show(){b.disabled=true;b.append(el('p',s.findings[x.id],'mt-2 font-normal text-teal-800'))}
   if(s.findings[x.id])show()
   list.append(b)
  }
  body.append(list)
 }
 function sheets(){
  for(const [i,batch] of s.reports.entries()){
   const d=el('details','',card)
   d.open=i===s.reports.length-1
   d.append(el('summary','Phiếu đợt '+(i+1)+' · N = bình thường','font-semibold cursor-pointer'))
   for(const [id,rows] of Object.entries(batch)){
    d.append(el('h4',s.panels[id],'mt-4 mb-2 font-semibold'))
    if(!rows.length){d.append(el('p','Chưa có dữ liệu mô phỏng'));continue}
    const wrap=el('div','','overflow-x-auto')
    const table=el('table','','w-full text-left text-sm text-zinc-800')
    for(const [i,row] of [['Chỉ số','Kết quả','Đơn vị','Khoảng tham chiếu'],...rows].entries()){
     const tr=table.insertRow()
     for(const value of row)tr.append(el(i?'td':'th',value,'border-b py-2 pr-3 align-top min-w-20'))
    }
    wrap.append(table);d.append(wrap)
   }
   body.append(d)
  }
 }
 function labs(){
  body.append(el('p','Mỗi lần gửi là một đợt. Chọn quá sớm, thừa hoặc lặp lại sẽ mất điểm. Xem lại phiếu cũ miễn phí.'))
  const list=el('div','','grid sm:grid-cols-2 gap-2'),selected=new Set()
  for(const [id,name] of Object.entries(s.panels)){
   const label=el('label','',card+' flex gap-2 cursor-pointer')
   const box=el('input');box.type='checkbox'
   box.onchange=()=>box.checked?selected.add(id):selected.delete(id)
   label.append(box,name+(s.orders.flat().includes(id)?' · Đã làm':''))
   list.append(label)
  }
  body.append(list,btn('Gửi chỉ định đợt '+(s.orders.length+1),async()=>{
   const batch=[...selected]
   if(!batch.length)throw Error('Hãy chọn ít nhất một nhóm.')
   const r=await api('labs',{batch})
   s.orders.push(batch);s.reports.push(r.reports)
   render();body.querySelector('details[open]').scrollIntoView({block:'start'})
  }))
  sheets()
 }
 function submit(){
  sheets()
  ;['Phân tích kết quả xét nghiệm','Giải thích cơ chế','Định hướng chẩn đoán và phân biệt'].forEach((name,i)=>{
   const label=el('label',name,'block font-medium')
   const area=el('textarea','',field+' mt-2 font-normal')
   area.rows=4;area.maxLength=3000;area.value=s.answers[i]
   area.oninput=()=>s.answers[i]=area.value
   label.append(area);body.append(label)
  })
  body.append(btn('Nộp và chấm điểm',async()=>{
   const {answers,events,orders}=s
   if(!answers.some(x=>x.trim()))throw Error('Hãy nhập phần trả lời.')
   s.result=await api('finish',{answers,events,orders});render()
  },true))
 }
 function results(){
  body.append(title('Kết quả luyện tập · '+s.result.total+'/100'),el('p',s.answers.join('\n\n'),card))
  for(const [name,points,max,reason] of s.result.lines)body.append(el('p',points+'/'+max+' · '+name+'\n'+reason,card))
  body.append(title('Đối chiếu kịch bản'),el('div',s.result.solution.join('\n\n'),card))
  sheets()
 }
}
