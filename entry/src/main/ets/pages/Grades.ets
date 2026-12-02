import { Store } from '../common/Store';
import { BG, INK, MUTED, GREEN, SOFT, WHITE, RED, go, back, routeId, uid, today, toast, copyText } from '../common/Theme';
import { Header, SectionTitle, EmptyState, Metric, FieldLabel } from '../components/Common';
import { Grade, GRADES } from '../common/Models';

@Entry
@Component
struct Grades {

  @State items:Grade[]=[];
  @State subject:string='';
  @State score:string='';
  @State credit:string='';
  onPageShow():void{this.items=Store.get<Grade[]>('grades',GRADES);}
  credits():number{return this.items.reduce((s:number,g:Grade)=>s+g.credit,0);}
  average():number{return this.credits()>0?this.items.reduce((s:number,g:Grade)=>s+g.score*g.credit,0)/this.credits():0;}
  async add():Promise<void>{const s=Number(this.score);const c=Number(this.credit);if(!this.subject.trim()||!this.score.trim()||!Number.isFinite(s)||s<0||s>100||!Number.isFinite(c)||c<=0||c>30){toast('成绩须在0–100，学分须在0–30之间且大于0');return;}const item:Grade={id:uid(),subject:this.subject.trim(),score:s,credit:c};const next=this.items.concat([item]);if(await Store.save('grades',next)){this.items=next;this.subject='';this.score='';this.credit='';}}
  async remove(id:string):Promise<void>{const next=this.items.filter((g:Grade)=>g.id!==id);if(await Store.save('grades',next)){this.items=next;}}

  build() {
    Column() {
      Header({ title: '成绩分析', subtitle: 'STUDY  /  学业表现' })
      Scroll() {
        Column({space:12}) {

          Row({space:9}){Metric({value:this.average().toFixed(2),label:'学分加权均分'})
              Metric({value:this.credits().toString(),label:'录入学分'})
              Metric({value:this.items.length.toString(),label:'课程数'})}.width('100%')
          SectionTitle({title:'成绩分布',detail:'满分 100'})
          ForEach(this.items,(g:Grade)=>{
            Column({space:9}){Row(){Text(g.subject).fontSize(16).fontColor(INK).fontWeight(FontWeight.Medium).layoutWeight(1)
              Text(g.score.toFixed(1)).fontSize(20).fontColor(GREEN)}.width('100%')
              Progress({value:g.score,total:100,type:ProgressType.Linear}).color(g.score>=60?GREEN:RED).width('100%')
              Row(){Text(g.credit+' 学分 · '+(g.score>=60?'及格':'未及格')).fontSize(12).fontColor(MUTED).layoutWeight(1)
              Button('删除').fontSize(12).backgroundColor('#FBECEA').fontColor(RED).onClick(()=>this.remove(g.id))}.width('100%')}.width('100%').padding(16).backgroundColor(WHITE).borderRadius(18).alignItems(HorizontalAlign.Start)
          },(g:Grade)=>g.id)
          if(this.items.length===0){EmptyState({message:'请添加成绩'})}
          SectionTitle({title:'录入成绩'})
          Column({space:10}){TextInput({text:this.subject,placeholder:'科目名称'}).onChange((v:string)=>{this.subject=v;})
              TextInput({text:this.score,placeholder:'分数 0–100'}).type(InputType.NUMBER_DECIMAL).onChange((v:string)=>{this.score=v;})
              TextInput({text:this.credit,placeholder:'学分'}).type(InputType.NUMBER_DECIMAL).onChange((v:string)=>{this.credit=v;})
              Button('保存成绩').width('100%').height(46).backgroundColor(GREEN).fontColor(WHITE).borderRadius(14).onClick(()=>this.add())}.width('100%').padding(16).backgroundColor(WHITE).borderRadius(18).alignItems(HorizontalAlign.Start)
          Text('计算口径：Σ(成绩 × 学分) / Σ学分，非学校官方 GPA。').fontSize(12).fontColor(MUTED)

        }.width('100%').padding({left:18,right:18,top:4,bottom:24}).alignItems(HorizontalAlign.Start)
      }.layoutWeight(1).width('100%').scrollBar(BarState.Off)

    }.width('100%').height('100%').backgroundColor(BG)
  }
}
