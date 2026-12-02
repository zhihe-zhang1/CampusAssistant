import { Store } from '../common/Store';
import { BG, INK, MUTED, GREEN, SOFT, WHITE, RED, go, back, routeId, uid, today, toast, copyText } from '../common/Theme';
import { Header, SectionTitle, EmptyState, Metric, FieldLabel } from '../components/Common';
import { Notice, NOTICES } from '../common/Models';

@Entry
@Component
struct Notices {

  @State query:string='';
  @State category:string='全部';
  @State read:string[]=[];
  @State favorites:string[]=[];
  @State onlyFavorite:boolean=false;
  onPageShow():void{this.read=Store.get<string[]>('readNotices',[]);this.favorites=Store.get<string[]>('noticeFavorites',[]);}
  visible():Notice[]{return NOTICES.filter((n:Notice)=>(this.category==='全部'||n.category===this.category)&&(n.title+n.body).includes(this.query.trim())&&(!this.onlyFavorite||this.favorites.includes(n.id)));}

  build() {
    Column() {
      Header({ title: '校园公告', subtitle: 'LIFE  /  校园资讯' })
      Scroll() {
        Column({space:12}) {

          Row({space:10}){Metric({value:NOTICES.length.toString(),label:'全部公告'})
              Metric({value:NOTICES.filter((n:Notice)=>!this.read.includes(n.id)).length.toString(),label:'未读公告'})}.width('100%')
          Search({value:this.query,placeholder:'搜索校园公告'}).backgroundColor(WHITE).onChange((v:string)=>{this.query=v;})
          Row({space:6}){ForEach(['全部','教务','活动','生活'],(s:string)=>{Button(s).layoutWeight(1).backgroundColor(this.category===s?GREEN:WHITE).fontColor(this.category===s?WHITE:GREEN).onClick(()=>{this.category=s;})},(s:string)=>s)}.width('100%')
          Row(){Text('仅显示收藏公告').fontColor(INK).layoutWeight(1)
              Toggle({type:ToggleType.Switch,isOn:this.onlyFavorite}).selectedColor(GREEN).onChange((v:boolean)=>{this.onlyFavorite=v;})}.width('100%').padding(14).backgroundColor(WHITE).borderRadius(16)
          ForEach(this.visible(),(n:Notice)=>{
            Column({space:10}){Row(){Text(n.category).fontSize(12).fontColor(GREEN).padding(7).backgroundColor(SOFT).borderRadius(8)
              Blank()
              Text(this.read.includes(n.id)?'已读':'● 未读').fontSize(12).fontColor(this.read.includes(n.id)?MUTED:RED)}.width('100%')
              Text(n.title).fontSize(18).fontWeight(FontWeight.Bold).fontColor(INK)
              Text(n.body).fontSize(13).fontColor(MUTED).maxLines(2).textOverflow({overflow:TextOverflow.Ellipsis})
              Text(n.date+'    阅读详情 ›').fontSize(12).fontColor(GREEN)}.width('100%').padding(16).backgroundColor(WHITE).borderRadius(18).alignItems(HorizontalAlign.Start).onClick(()=>go('NoticeDetail',n.id))
          },(n:Notice)=>n.id+':'+this.read.includes(n.id))
          if(this.visible().length===0){EmptyState({message:'暂无匹配公告'})}
          Text('公告均为演示数据，非学校实时发布。').fontSize(12).fontColor(MUTED)

        }.width('100%').padding({left:18,right:18,top:4,bottom:24}).alignItems(HorizontalAlign.Start)
      }.layoutWeight(1).width('100%').scrollBar(BarState.Off)

    }.width('100%').height('100%').backgroundColor(BG)
  }
}
