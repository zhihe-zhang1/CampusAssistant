import { Store } from '../common/Store';
import { BG, INK, MUTED, GREEN, SOFT, WHITE, RED, go, back, routeId, uid, today, toast, copyText } from '../common/Theme';
import { Header, SectionTitle, EmptyState, Metric, FieldLabel } from '../components/Common';
import { Course, COURSES } from '../common/Models';

@Entry
@Component
struct Schedule {

  @State courses: Course[] = [];
  @State day: number = new Date().getDay() || 7;
  @State title: string = '';
  @State time: string = '';
  @State room: string = '';
  @State teacher: string = '';
  @State showForm: boolean = false;
  private days: string[] = ['一','二','三','四','五','六','日'];
  onPageShow(): void { this.courses=Store.get<Course[]>('courses',COURSES); }
  visible(): Course[] { return this.courses.filter((c:Course)=>c.day===this.day); }
  async add(): Promise<void> {
    if (!this.title.trim() || !this.time.trim() || !this.room.trim()) { toast('请输入课程、时间和教室'); return; }
    const item:Course={id:uid(),title:this.title.trim(),day:this.day,time:this.time.trim(),room:this.room.trim(),teacher:this.teacher.trim()};
    const next=this.courses.concat([item]);
    if(await Store.save('courses',next)){this.courses=next;this.title='';this.time='';this.room='';this.teacher='';this.showForm=false;toast('课程已添加');}
  }
  async remove(id:string):Promise<void>{const next=this.courses.filter((c:Course)=>c.id!==id);if(await Store.save('courses',next)){this.courses=next;}}

  build() {
    Column() {
      Header({ title: '我的课表', subtitle: 'STUDY  /  每周课程' })
      Scroll() {
        Column({space:12}) {

          Row({space:5}) {
            ForEach(this.days,(d:string,i:number)=>{
              Button(d).layoutWeight(1).height(42).fontSize(14).padding(0).backgroundColor(this.day===i+1?GREEN:WHITE).fontColor(this.day===i+1?WHITE:GREEN).onClick(()=>{this.day=i+1;})
            },(d:string)=>d)
          }.width('100%')
          Row({space:10}) { Metric({value:this.visible().length.toString(),label:'当天课程'})
               Metric({value:this.courses.length.toString(),label:'全部课程'}) }.width('100%')
          SectionTitle({title:'星期'+this.days[this.day-1]+'课程',detail:'点击复制教室'})
          ForEach(this.visible(),(c:Course)=>{
            Row({space:12}) {
              Column({space:6}) {Text(c.time).fontSize(13).fontColor(GREEN).fontWeight(FontWeight.Bold)
              Text(c.title).fontSize(18).fontColor(INK).fontWeight(FontWeight.Bold)
              Text(c.room+'  ·  '+c.teacher).fontSize(13).fontColor(MUTED)}.alignItems(HorizontalAlign.Start).layoutWeight(1).onClick(()=>copyText(c.room))
              Button('删除').fontSize(12).fontColor(RED).backgroundColor('#FBECEA').onClick(()=>this.remove(c.id))
            }.width('100%').padding(16).backgroundColor(WHITE).borderRadius(16)
          },(c:Course)=>c.id)
          if(this.visible().length===0){EmptyState({message:'今天没有安排，享受学习时光'})}
          Button(this.showForm?'收起表单':'+ 新增课程').width('100%').backgroundColor(GREEN).onClick(()=>{this.showForm=!this.showForm;})
          if(this.showForm){
            Column({space:10}) {
              FieldLabel({value:'课程名称'})
              TextInput({text:this.title,placeholder:'例如：操作系统'}).onChange((v:string)=>{this.title=v;})
              FieldLabel({value:'上课时间'})
              TextInput({text:this.time,placeholder:'例如：08:00–09:40'}).onChange((v:string)=>{this.time=v;})
              FieldLabel({value:'教室 / 教师'})
              TextInput({text:this.room,placeholder:'教室'}).onChange((v:string)=>{this.room=v;})
              TextInput({text:this.teacher,placeholder:'教师（选填）'}).onChange((v:string)=>{this.teacher=v;})
              Button('保存到星期'+this.days[this.day-1]).width('100%').backgroundColor(GREEN).onClick(()=>this.add())
            }.width('100%').padding(16).backgroundColor(WHITE).borderRadius(18).alignItems(HorizontalAlign.Start)
          }

        }.width('100%').padding({left:18,right:18,top:4,bottom:24}).alignItems(HorizontalAlign.Start)
      }.layoutWeight(1).width('100%').scrollBar(BarState.Off)

    }.width('100%').height('100%').backgroundColor(BG)
  }
}
