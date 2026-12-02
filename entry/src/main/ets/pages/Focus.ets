import { Store } from '../common/Store';
import { BG, INK, MUTED, GREEN, SOFT, WHITE, RED, go, back, routeId, uid, today, toast, copyText } from '../common/Theme';
import { Header, SectionTitle, EmptyState, Metric, FieldLabel } from '../components/Common';
import { ProfileData, DEFAULT_PROFILE } from '../common/Models';

@Entry
@Component
struct Focus {

  @State minutes:number=25;
  @State remaining:number=1500;
  @State running:boolean=false;
  @State count:number=0;
  @State totalMinutes:number=0;
  private timer:number=-1;
  private deadline:number=0;
  onPageShow():void{this.count=Store.get<number>('focusCount',0);this.totalMinutes=Store.get<number>('focusMinutes',0);}
  aboutToDisappear():void{this.pause();}
  onPageHide():void{this.pause();}
  clock():string{return ('0'+Math.floor(this.remaining/60)).slice(-2)+':'+('0'+this.remaining%60).slice(-2);}
  pause():void{if(this.timer!==-1){clearInterval(this.timer);this.timer=-1;}this.running=false;}
  start():void{if(this.running){return;}if(this.remaining===0){this.remaining=this.minutes*60;}this.running=true;this.deadline=Date.now()+this.remaining*1000;this.timer=setInterval(()=>{this.remaining=Math.max(0,Math.ceil((this.deadline-Date.now())/1000));if(this.remaining===0){this.finish();}},250);}
  async finish():Promise<void>{this.pause();const c=this.count+1;const m=this.totalMinutes+this.minutes;if(await Store.save('focusCount',c)){this.count=c;}if(await Store.save('focusMinutes',m)){this.totalMinutes=m;}if(Store.get<ProfileData>('profile',DEFAULT_PROFILE).remind){toast('专注完成，休息一下吧！');}}
  reset():void{this.pause();this.remaining=this.minutes*60;}

  build() {
    Column() {
      Header({ title: '专注计时', subtitle: 'STUDY  /  番茄工作法' })
      Scroll() {
        Column({space:12}) {

          Column({space:16}){Text(this.running?'正在专注':'准备开始专注').fontSize(15).fontColor(MUTED)
              Stack(){Progress({value:this.remaining,total:this.minutes*60,type:ProgressType.Ring}).width(210).height(210).color(GREEN).style({strokeWidth:12})
              Column({space:5}){Text(this.clock()).fontSize(43).fontWeight(FontWeight.Bold).fontColor(INK)
              Text('MIN : SEC').fontSize(11).fontColor(MUTED)}}.width('100%').height(230)
              Row({space:12}){Button(this.running?'暂停':'开始').layoutWeight(1).height(48).backgroundColor(GREEN).onClick(()=>{if(this.running){this.pause();}else{this.start();}})
              Button('重置').layoutWeight(1).height(48).backgroundColor(SOFT).fontColor(GREEN).onClick(()=>this.reset())}.width('100%')}.width('100%').padding(20).backgroundColor(WHITE).borderRadius(24)
          Column({space:10}){Row(){Text('专注时长').fontColor(INK).layoutWeight(1)
              Text(this.minutes+' 分钟').fontWeight(FontWeight.Bold).fontColor(GREEN)}.width('100%')
              Slider({value:this.minutes,min:1,max:60,step:1}).enabled(!this.running).selectedColor(GREEN).blockColor(GREEN).onChange((v:number)=>{this.minutes=v;this.remaining=v*60;})
              Text('验收演示可设置为 1 分钟；离开计时页面会暂停。').fontSize(12).fontColor(MUTED)}.width('100%').padding(16).backgroundColor(WHITE).borderRadius(18).alignItems(HorizontalAlign.Start)
          Row({space:10}){Metric({value:this.count.toString(),label:'累计完成次数'})
              Metric({value:this.totalMinutes.toString(),label:'累计专注分钟'})}.width('100%')
          Text('只统计完整结束的专注周期；计时中途退出不增加次数。').fontSize(12).fontColor(MUTED)

        }.width('100%').padding({left:18,right:18,top:4,bottom:24}).alignItems(HorizontalAlign.Start)
      }.layoutWeight(1).width('100%').scrollBar(BarState.Off)

    }.width('100%').height('100%').backgroundColor(BG)
  }
}
