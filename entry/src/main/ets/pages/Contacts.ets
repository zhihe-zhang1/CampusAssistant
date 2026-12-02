import { Store } from '../common/Store';
import { BG, INK, MUTED, GREEN, SOFT, WHITE, RED, go, back, routeId, uid, today, toast, copyText } from '../common/Theme';
import { Header, SectionTitle, EmptyState, Metric, FieldLabel } from '../components/Common';
import { Contact, CONTACTS } from '../common/Models';

@Entry
@Component
struct Contacts {

  @State query:string='';
  visible():Contact[]{return CONTACTS.filter((c:Contact)=>(c.name+c.detail+c.number).includes(this.query.trim()));}

  build() {
    Column() {
      Header({ title: '服务通讯', subtitle: 'LIFE  /  校园办事' })
      Scroll() {
        Column({space:12}) {

          Column({space:8}){Text('校园服务，一键联系').fontSize(23).fontWeight(FontWeight.Bold).fontColor(WHITE)
              Text('使用系统剪贴板复制服务信息').fontSize(13).fontColor('#D5ECE5')}.width('100%').padding(20).backgroundColor(GREEN).borderRadius(20).alignItems(HorizontalAlign.Start)
          Search({value:this.query,placeholder:'搜索部门或服务'}).backgroundColor(WHITE).onChange((v:string)=>{this.query=v;})
          ForEach(this.visible(),(c:Contact)=>{Row({space:12}){Text(c.name.slice(0,1)).fontSize(22).fontColor(GREEN).width(50).height(50).backgroundColor(SOFT).borderRadius(15).textAlign(TextAlign.Center)
              Column({space:6}){Text(c.name).fontSize(17).fontWeight(FontWeight.Bold).fontColor(INK)
              Text(c.detail).fontSize(12).fontColor(MUTED)
              Text(c.number).fontSize(13).fontColor(GREEN)}.layoutWeight(1).alignItems(HorizontalAlign.Start)
              Button('复制').fontSize(12).backgroundColor(SOFT).fontColor(GREEN).onClick(()=>copyText(c.name+' '+c.number))}.width('100%').padding(14).backgroundColor(WHITE).borderRadius(16)},(c:Contact)=>c.name)
          if(this.visible().length===0){EmptyState({message:'暂无匹配服务'})}
          Text('分机均为虚构演示数据，请以学校官网公布的联系方式为准。').fontSize(12).fontColor(MUTED)

        }.width('100%').padding({left:18,right:18,top:4,bottom:24}).alignItems(HorizontalAlign.Start)
      }.layoutWeight(1).width('100%').scrollBar(BarState.Off)

    }.width('100%').height('100%').backgroundColor(BG)
  }
}
