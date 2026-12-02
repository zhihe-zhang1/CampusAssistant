import { Store } from '../common/Store';
import { BG, INK, MUTED, GREEN, SOFT, WHITE, RED, go, back, routeId, uid, today, toast, copyText } from '../common/Theme';
import { Header, SectionTitle, EmptyState, Metric, FieldLabel } from '../components/Common';
import { Notice, NOTICES } from '../common/Models';

@Entry
@Component
struct NoticeDetail {

  @State title:string='公告不存在';
  @State category:string='';
  @State date:string='';
  @State content:string='';
  @State favorite:boolean=false;
  private noticeId:string='';
  aboutToAppear():void{
    this.noticeId=routeId();const n=NOTICES.find((x:Notice)=>x.id===this.noticeId);
    if(n){this.title=n.title;this.category=n.category;this.date=n.date;this.content=n.body;const read=Store.get<string[]>('readNotices',[]);if(!read.includes(n.id)){Store.save('readNotices',read.concat([n.id]));}this.favorite=Store.get<string[]>('noticeFavorites',[]).includes(n.id);}
  }
  async toggle():Promise<void>{if(!this.content){return;}const current=Store.get<string[]>('noticeFavorites',[]);const next=this.favorite?current.filter((s:string)=>s!==this.noticeId):current.concat([this.noticeId]);if(await Store.save('noticeFavorites',next)){this.favorite=!this.favorite;}}

  build() {
    Column() {
      Header({ title: '公告详情', subtitle: 'LIFE  /  资讯阅读' })
      Scroll() {
        Column({space:12}) {

          Column({space:15}){Text(this.category).fontSize(13).fontColor(GREEN).padding(8).backgroundColor(SOFT).borderRadius(9)
              Text(this.title).fontSize(26).fontWeight(FontWeight.Bold).fontColor(INK)
              Text(this.date+'  ·  校园助手演示资讯').fontSize(12).fontColor(MUTED)
              Divider().color('#E2EAE7')
              Text(this.content).fontSize(17).lineHeight(29).fontColor(INK).width('100%')}.width('100%').padding(16).backgroundColor(WHITE).borderRadius(18).alignItems(HorizontalAlign.Start)
          if(this.content){Row({space:10}){Button(this.favorite?'取消收藏':'收藏公告').layoutWeight(1).backgroundColor(GREEN).onClick(()=>this.toggle())
              Button('复制公告').layoutWeight(1).backgroundColor(SOFT).fontColor(GREEN).onClick(()=>copyText(this.title+'\n'+this.content))}.width('100%')}

        }.width('100%').padding({left:18,right:18,top:4,bottom:24}).alignItems(HorizontalAlign.Start)
      }.layoutWeight(1).width('100%').scrollBar(BarState.Off)

    }.width('100%').height('100%').backgroundColor(BG)
  }
}
