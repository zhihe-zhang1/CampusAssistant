import { Store } from '../common/Store';
import { BG, INK, MUTED, GREEN, SOFT, WHITE, RED, go, back, routeId, uid, today, toast, copyText } from '../common/Theme';
import { Header, SectionTitle, EmptyState, Metric, FieldLabel } from '../components/Common';
import { Task, TASKS } from '../common/Models';

@Entry
@Component
struct Tasks {

  @State items: Task[] = [];
  @State query:string='';
  @State filter:number=0;
  onPageShow():void{this.items=Store.get<Task[]>('tasks',TASKS);}
  completed():number{return this.items.filter((t:Task)=>t.done).length;}
  visible():Task[]{return this.items.filter((t:Task)=>(t.title+t.detail).includes(this.query.trim())&&(this.filter===0||(this.filter===1&&!t.done)||(this.filter===2&&t.done)));}
  async toggle(id:string,done:boolean):Promise<void>{
    const next=this.items.map((t:Task):Task=>{return {id:t.id,title:t.title,due:t.due,priority:t.priority,detail:t.detail,done:t.id===id?done:t.done};});
    if(await Store.save('tasks',next)){this.items=next;}
  }
  async remove(id:string):Promise<void>{const next=this.items.filter((t:Task)=>t.id!==id);if(await Store.save('tasks',next)){this.items=next;toast('已删除');}}

  build() {
    Column() {
      Header({ title: '待办事项', subtitle: 'STUDY  /  任务清单' })
      Scroll() {
        Column({space:12}) {

          Column({space:10}) {
            Text('任务完成进度').fontSize(14).fontColor(MUTED)
            Text(this.completed()+' / '+this.items.length).fontSize(28).fontColor(GREEN).fontWeight(FontWeight.Bold)
            Progress({value:this.completed(),total:Math.max(this.items.length,1),type:ProgressType.Linear}).color(GREEN).width('100%')
          }.width('100%').padding(16).backgroundColor(WHITE).borderRadius(18).alignItems(HorizontalAlign.Start)
          Search({value:this.query,placeholder:'搜索任务'}).backgroundColor(WHITE).onChange((v:string)=>{this.query=v;})
          Row({space:8}) {
            ForEach(['全部','未完成','已完成'],(s:string,i:number)=>{Button(s).layoutWeight(1).backgroundColor(this.filter===i?GREEN:WHITE).fontColor(this.filter===i?WHITE:GREEN).onClick(()=>{this.filter=i;})},(s:string)=>s)
          }.width('100%')
          ForEach(this.visible(),(t:Task)=>{
            Row({space:9}) {
              Checkbox({name:t.id,group:'tasks'}).select(t.done).selectedColor(GREEN).onChange((v:boolean)=>{this.toggle(t.id,v);})
              Column({space:6}) {
                Text(t.title).fontSize(16).fontColor(INK).decoration({type:t.done?TextDecorationType.LineThrough:TextDecorationType.None})
                Text(t.due+'  ·  '+t.priority+'优先级').fontSize(12).fontColor(t.priority==='高'?RED:MUTED)
                Text(t.detail).fontSize(12).fontColor(MUTED).maxLines(2)
              }.layoutWeight(1).alignItems(HorizontalAlign.Start).onClick(()=>go('TaskEdit',t.id))
              Column({space:5}) {Button('编辑').fontSize(12).backgroundColor(SOFT).fontColor(GREEN).onClick(()=>go('TaskEdit',t.id))
              Button('删除').fontSize(12).backgroundColor('#FBECEA').fontColor(RED).onClick(()=>this.remove(t.id))}
            }.width('100%').padding(12).backgroundColor(WHITE).borderRadius(16)
          },(t:Task)=>t.id+':'+t.done+':'+t.title+':'+t.due+':'+t.priority+':'+t.detail)
          if(this.visible().length===0){EmptyState({message:'暂无匹配任务'})}

        }.width('100%').padding({left:18,right:18,top:4,bottom:24}).alignItems(HorizontalAlign.Start)
      }.layoutWeight(1).width('100%').scrollBar(BarState.Off)
      Button('+ 新建待办').width('90%').height(48).backgroundColor(GREEN).margin({bottom:12}).onClick(()=>go('TaskEdit'))
    }.width('100%').height('100%').backgroundColor(BG)
  }
}
