import { Store } from '../common/Store';
import { BG, INK, MUTED, GREEN, SOFT, WHITE, RED, go, back, routeId, uid, today, toast, copyText } from '../common/Theme';
import { Header, SectionTitle, EmptyState, Metric, FieldLabel } from '../components/Common';
import { Note, NOTES } from '../common/Models';

@Entry
@Component
struct Notes {

  @State items:Note[]=[];
  @State query:string='';
  onPageShow():void{this.items=Store.get<Note[]>('notes',NOTES);}
  visible():Note[]{return this.items.filter((n:Note)=>(n.title+n.body).includes(this.query.trim()));}
  async remove(id:string):Promise<void>{const next=this.items.filter((n:Note)=>n.id!==id);if(await Store.save('notes',next)){this.items=next;}}

  build() {
    Column() {
      Header({ title: '学习笔记', subtitle: 'STUDY  /  灵感随手记' })
      Scroll() {
        Column({space:12}) {

          Search({value:this.query,placeholder:'搜索标题与正文'}).backgroundColor(WHITE).onChange((v:string)=>{this.query=v;})
          SectionTitle({title:'全部笔记',detail:this.items.length+' 篇'})
          ForEach(this.visible(),(n:Note)=>{
            Column({space:10}) {
              Row(){Text(n.title).fontSize(18).fontColor(INK).fontWeight(FontWeight.Bold).layoutWeight(1)
              Text(n.date).fontSize(11).fontColor(MUTED)}.width('100%')
              Text(n.body).fontSize(14).fontColor(MUTED).maxLines(3).textOverflow({overflow:TextOverflow.Ellipsis}).width('100%').onClick(()=>go('NoteEdit',n.id))
              Row({space:8}){Button('编辑').backgroundColor(SOFT).fontColor(GREEN).onClick(()=>go('NoteEdit',n.id))
              Button('复制').backgroundColor(SOFT).fontColor(GREEN).onClick(()=>copyText(n.title+'\n'+n.body))
              Button('删除').backgroundColor('#FBECEA').fontColor(RED).onClick(()=>this.remove(n.id))}
            }.width('100%').padding(16).backgroundColor(WHITE).borderRadius(18).alignItems(HorizontalAlign.Start)
          },(n:Note)=>n.id+':'+n.title+':'+n.body+':'+n.date)
          if(this.visible().length===0){EmptyState({message:'没有找到笔记，试试新增一篇'})}

        }.width('100%').padding({left:18,right:18,top:4,bottom:24}).alignItems(HorizontalAlign.Start)
      }.layoutWeight(1).width('100%').scrollBar(BarState.Off)
      Button('+ 新建笔记').width('90%').height(48).backgroundColor(GREEN).margin({bottom:12}).onClick(()=>go('NoteEdit'))
    }.width('100%').height('100%').backgroundColor(BG)
  }
}
