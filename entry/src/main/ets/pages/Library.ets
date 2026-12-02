import { Store } from '../common/Store';
import { BG, INK, MUTED, GREEN, SOFT, WHITE, RED, go, back, routeId, uid, today, toast, copyText } from '../common/Theme';
import { Header, SectionTitle, EmptyState, Metric, FieldLabel } from '../components/Common';
import { Book, BOOKS } from '../common/Models';

@Entry
@Component
struct Library {

  @State query:string='';
  @State onlyFavorite:boolean=false;
  @State favorites:string[]=[];
  onPageShow():void{this.favorites=Store.get<string[]>('books',[]);}
  visible():Book[]{return BOOKS.filter((b:Book)=>(b.title+b.author).includes(this.query.trim())&&(!this.onlyFavorite||this.favorites.includes(b.id)));}
  async toggle(id:string):Promise<void>{const next=this.favorites.includes(id)?this.favorites.filter((s:string)=>s!==id):this.favorites.concat([id]);if(await Store.save('books',next)){this.favorites=next;}}

  build() {
    Column() {
      Header({ title: '图书收藏', subtitle: 'STUDY  /  校园图书' })
      Scroll() {
        Column({space:12}) {

          Row({space:10}){Metric({value:BOOKS.length.toString(),label:'示例书目'})
              Metric({value:this.favorites.length.toString(),label:'我的收藏'})}.width('100%')
          Search({value:this.query,placeholder:'搜索书名或作者'}).backgroundColor(WHITE).onChange((v:string)=>{this.query=v;})
          Row(){Text('仅显示收藏').fontColor(INK).layoutWeight(1)
              Toggle({type:ToggleType.Switch,isOn:this.onlyFavorite}).selectedColor(GREEN).onChange((v:boolean)=>{this.onlyFavorite=v;})}.width('100%').padding(14).backgroundColor(WHITE).borderRadius(16)
          ForEach(this.visible(),(b:Book)=>{
            Row({space:13}){Column({space:6}){Text('BOOK').fontSize(10).fontColor('#CDEBE0')
              Text(b.title.slice(0,4)).fontSize(16).fontWeight(FontWeight.Bold).fontColor(WHITE)}.width(76).height(104).justifyContent(FlexAlign.Center).backgroundColor(GREEN).borderRadius(12)
              Column({space:6}){Text(b.title).fontSize(17).fontWeight(FontWeight.Bold).fontColor(INK)
              Text(b.author).fontSize(12).fontColor(MUTED)
              Text(b.location).fontSize(12).fontColor(GREEN)
              Button(this.favorites.includes(b.id)?'★ 已收藏':'☆ 收藏').fontSize(12).backgroundColor(SOFT).fontColor(GREEN).onClick(()=>this.toggle(b.id))}.layoutWeight(1).alignItems(HorizontalAlign.Start)}.width('100%').padding(14).backgroundColor(WHITE).borderRadius(18)
          },(b:Book)=>b.id+':'+this.favorites.includes(b.id))
          if(this.visible().length===0){EmptyState({message:'暂无匹配图书'})}
          Text('书目与馆藏位置为演示数据，不连接学校借阅系统。').fontSize(12).fontColor(MUTED)

        }.width('100%').padding({left:18,right:18,top:4,bottom:24}).alignItems(HorizontalAlign.Start)
      }.layoutWeight(1).width('100%').scrollBar(BarState.Off)

    }.width('100%').height('100%').backgroundColor(BG)
  }
}
