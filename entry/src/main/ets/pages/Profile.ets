import { Store } from '../common/Store';
import { BG, INK, MUTED, GREEN, SOFT, WHITE, RED, go, back, routeId, uid, today, toast, copyText } from '../common/Theme';
import { Header, SectionTitle, EmptyState, Metric, FieldLabel } from '../components/Common';
import { ProfileData, DEFAULT_PROFILE } from '../common/Models';

@Entry
@Component
struct Profile {

  @State name:string='同学';
  @State studentId:string='';
  @State major:string='软件工程';
  @State budget:number=800;
  @State remind:boolean=true;
  onPageShow():void{const p=Store.get<ProfileData>('profile',DEFAULT_PROFILE);this.name=p.name;this.studentId=p.studentId;this.major=p.major;this.budget=p.budget;this.remind=p.remind;}
  async save():Promise<void>{if(!this.name.trim()||!this.major.trim()){toast('姓名和专业不能为空');return;}const p:ProfileData={name:this.name.trim(),studentId:this.studentId.trim(),major:this.major.trim(),budget:this.budget,remind:this.remind};if(await Store.save('profile',p)){toast('资料已保存');}}

  build() {
    Column() {
      Header({ title: '个人中心', subtitle: 'ME  /  资料与偏好' })
      Scroll() {
        Column({space:12}) {

          Column({space:8}){Text(this.name.slice(0,1)||'我').fontSize(30).fontWeight(FontWeight.Bold).fontColor(GREEN).width(75).height(75).backgroundColor(SOFT).borderRadius(38).textAlign(TextAlign.Center)
              Text(this.name||'同学').fontSize(24).fontWeight(FontWeight.Bold).fontColor(INK)
              Text(this.major).fontSize(14).fontColor(MUTED)}.width('100%').padding(20).backgroundColor(WHITE).borderRadius(22)
          SectionTitle({title:'个人资料'})
          Column({space:10}){FieldLabel({value:'昵称'})
              TextInput({text:this.name,placeholder:'昵称'}).maxLength(20).onChange((v:string)=>{this.name=v;})
              FieldLabel({value:'学号（选填）'})
              TextInput({text:this.studentId,placeholder:'学号'}).maxLength(30).onChange((v:string)=>{this.studentId=v;})
              FieldLabel({value:'专业'})
              TextInput({text:this.major,placeholder:'专业名称'}).onChange((v:string)=>{this.major=v;})}.width('100%').padding(16).backgroundColor(WHITE).borderRadius(18).alignItems(HorizontalAlign.Start)
          SectionTitle({title:'应用设置'})
          Column({space:10}){Row(){Text('每月消费预算').fontColor(INK).layoutWeight(1)
              Text('¥ '+this.budget).fontWeight(FontWeight.Bold).fontColor(GREEN)}.width('100%')
              Slider({value:this.budget,min:100,max:3000,step:50}).blockColor(GREEN).selectedColor(GREEN).onChange((v:number)=>{this.budget=v;})
              Row(){Text('专注结束提示').fontColor(INK).layoutWeight(1)
              Toggle({type:ToggleType.Switch,isOn:this.remind}).selectedColor(GREEN).onChange((v:boolean)=>{this.remind=v;})}.width('100%')
              Text('预算与校园账本同步；提示开关控制专注完成的应用内 Toast。').fontSize(12).fontColor(MUTED)}.width('100%').padding(16).backgroundColor(WHITE).borderRadius(18).alignItems(HorizontalAlign.Start)
          Button('保存资料与设置').width('100%').height(46).backgroundColor(GREEN).fontColor(WHITE).borderRadius(14).onClick(()=>this.save())
          Text('Campus Assistant 1.0  ·  本地存储 · 无第三方账号').fontSize(12).fontColor(MUTED).width('100%').textAlign(TextAlign.Center)

        }.width('100%').padding({left:18,right:18,top:4,bottom:24}).alignItems(HorizontalAlign.Start)
      }.layoutWeight(1).width('100%').scrollBar(BarState.Off)

    }.width('100%').height('100%').backgroundColor(BG)
  }
}
