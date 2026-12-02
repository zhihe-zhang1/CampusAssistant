import { Store } from '../common/Store';
import { BG, INK, MUTED, GREEN, SOFT, WHITE, RED, go, back, routeId, uid, today, toast, copyText } from '../common/Theme';
import { Header, SectionTitle, EmptyState, Metric, FieldLabel } from '../components/Common';
import { Task, TASKS } from '../common/Models';

@Entry
@Component
struct TaskEdit {

  @State taskId:string='';
  @State title:string='';
  @State due:string=today();
  @State priority:string='中';
  @State detail:string='';
  @State done:boolean=false;
  @State chooseDate:boolean=false;
  aboutToAppear():void{
    this.taskId=routeId();
    const t=Store.get<Task[]>('tasks',TASKS).find((x:Task)=>x.id===this.taskId);
    if(t){this.title=t.title;this.due=t.due;this.priority=t.priority;this.detail=t.detail;this.done=t.done;}
  }
  async save():Promise<void>{
    if(!this.title.trim()||!this.due.trim()){toast('请输入任务名称和日期');return;}
    const list=Store.get<Task[]>('tasks',TASKS);
    const item:Task={id:this.taskId||uid(),title:this.title.trim(),due:this.due,priority:this.priority,detail:this.detail.trim(),done:this.done};
    const next=list.filter((t:Task)=>t.id!==item.id).concat([item]);
    if(await Store.save('tasks',next)){toast('任务已保存');back();}
  }

  build() {
    Column() {
      Header({ title: '任务编辑', subtitle: 'STUDY  /  新建或修改' })
      Scroll() {
        Column({space:12}) {

          Column({space:12}) {
            FieldLabel({value:'任务名称 *'})
               TextInput({text:this.title,placeholder:'输入任务名称'}).maxLength(80).onChange((v:string)=>{this.title=v;})
            FieldLabel({value:'截止日期 *'})
               Row({space:8}) {Text(this.due).fontColor(INK).layoutWeight(1)
              Button('选择日期').backgroundColor(SOFT).fontColor(GREEN).onClick(()=>{this.chooseDate=!this.chooseDate;})}.width('100%')
            if(this.chooseDate){DatePicker({start:new Date(2020,0,1),end:new Date(2099,11,31),selected:new Date(this.due+'T00:00:00')}).onDateChange((d:Date)=>{this.due=d.getFullYear()+'-'+('0'+(d.getMonth()+1)).slice(-2)+'-'+('0'+d.getDate()).slice(-2);}).height(150)}
            FieldLabel({value:'优先级'})
              Row({space:12}) {ForEach(['低','中','高'],(s:string)=>{Row({space:3}) {Radio({value:s,group:'priority'}).checked(this.priority===s).onChange((v:boolean)=>{if(v){this.priority=s;}})
              Text(s).fontColor(INK)}} ,(s:string)=>s)}.width('100%')
            FieldLabel({value:'任务备注'})
              TextArea({text:this.detail,placeholder:'输入任务描述'}).height(120).maxLength(1000).onChange((v:string)=>{this.detail=v;})
            Row(){Text('标记已完成').fontColor(INK).layoutWeight(1)
              Toggle({type:ToggleType.Switch,isOn:this.done}).selectedColor(GREEN).onChange((v:boolean)=>{this.done=v;})}.width('100%')
          }.width('100%').padding(16).backgroundColor(WHITE).borderRadius(18).alignItems(HorizontalAlign.Start)
          Button('保存任务').width('100%').height(46).backgroundColor(GREEN).fontColor(WHITE).borderRadius(14).onClick(()=>this.save())

        }.width('100%').padding({left:18,right:18,top:4,bottom:24}).alignItems(HorizontalAlign.Start)
      }.layoutWeight(1).width('100%').scrollBar(BarState.Off)

    }.width('100%').height('100%').backgroundColor(BG)
  }
}
