import { Store } from '../common/Store';
import { BG, INK, MUTED, GREEN, SOFT, WHITE, RED, go, back, routeId, uid, today, toast, copyText } from '../common/Theme';
import { Header, SectionTitle, EmptyState, Metric, FieldLabel } from '../components/Common';
import { Place, PLACES } from '../common/Models';

@Entry
@Component
struct CampusMap {

  @State selected:string='p1';
  @State query:string='';
  visible():Place[]{return PLACES.filter((p:Place)=>(p.name+p.description).includes(this.query.trim()));}
  current():Place{return PLACES.find((p:Place)=>p.id===this.selected)||PLACES[0];}
  @Builder building(id:string,label:string,color:string){Text(label).fontSize(14).fontColor(this.selected===id?WHITE:INK).fontWeight(FontWeight.Medium).layoutWeight(1).height(60).backgroundColor(this.selected===id?GREEN:color).borderRadius(10).textAlign(TextAlign.Center).onClick(()=>{this.selected=id;})}

  build() {
    Column() {
      Header({ title: '校园导览', subtitle: 'LIFE  /  校园设施示意' })
      Scroll() {
        Column({space:12}) {

          Column({space:10}){
            Row(){Text('校园平面示意').fontSize(16).fontWeight(FontWeight.Bold).fontColor(INK).layoutWeight(1)
              Text('↑ 北').fontSize(13).fontColor(MUTED)}.width('100%')
            Row({space:8}){this.building('p1','图书馆','#DDEFE8')
              this.building('p2','教学楼 A','#E4E9FA')
              this.building('p3','实验楼','#FCE9D4')}.width('100%')
            Text('━━━━  校园主干道  ━━━━').fontSize(12).fontColor(MUTED).width('100%').textAlign(TextAlign.Center)
            Row({space:8}){this.building('p4','学生食堂','#F9E2E0')
              this.building('p5','体育馆','#DDEFE8')
              this.building('p6','服务中心','#E4E9FA')}.width('100%')
            Text('南门  /  校园入口').fontSize(12).fontColor(MUTED).width('100%').textAlign(TextAlign.Center)
          }.width('100%').padding(16).backgroundColor('#E8EFEB').borderRadius(20)
          Column({space:9}){Text(this.current().name).fontSize(23).fontWeight(FontWeight.Bold).fontColor(INK)
              Text('开放时间（示例） '+this.current().hours).fontSize(13).fontColor(GREEN)
              Text(this.current().description).fontSize(14).fontColor(MUTED)
              Button('复制地点名称').backgroundColor(SOFT).fontColor(GREEN).onClick(()=>copyText(this.current().name))}.width('100%').padding(16).backgroundColor(WHITE).borderRadius(18).alignItems(HorizontalAlign.Start)
          Search({value:this.query,placeholder:'搜索校园设施'}).backgroundColor(WHITE).onChange((v:string)=>{this.query=v;})
          ForEach(this.visible(),(p:Place)=>{Row(){Text(p.name).fontSize(16).fontColor(INK).layoutWeight(1)
              Text(p.hours).fontSize(12).fontColor(MUTED)
              Text(' ›').fontColor(GREEN)}.width('100%').padding(15).backgroundColor(WHITE).borderRadius(14).onClick(()=>{this.selected=p.id;})},(p:Place)=>p.id)
          if(this.visible().length===0){EmptyState({message:'没有匹配地点'})}
          Text('示意图并非真实地理地图，不提供 GPS 或实时导航。').fontSize(12).fontColor(MUTED)

        }.width('100%').padding({left:18,right:18,top:4,bottom:24}).alignItems(HorizontalAlign.Start)
      }.layoutWeight(1).width('100%').scrollBar(BarState.Off)

    }.width('100%').height('100%').backgroundColor(BG)
  }
}
