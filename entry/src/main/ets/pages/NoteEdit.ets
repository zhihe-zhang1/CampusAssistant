import { Store } from '../common/Store';
import { BG, INK, MUTED, GREEN, SOFT, WHITE, RED, go, back, routeId, uid, today, toast, copyText } from '../common/Theme';
import { Header, SectionTitle, EmptyState, Metric, FieldLabel } from '../components/Common';
import { Note, NOTES } from '../common/Models';

@Entry
@Component
struct NoteEdit {

  @State noteId:string='';
  @State title:string='';
  @State content:string='';
  aboutToAppear():void{this.noteId=routeId();const n=Store.get<Note[]>('notes',NOTES).find((x:Note)=>x.id===this.noteId);if(n){this.title=n.title;this.content=n.body;}}
  async save():Promise<void>{if(!this.title.trim()||!this.content.trim()){toast('标题和正文不能为空');return;}const item:Note={id:this.noteId||uid(),title:this.title.trim(),body:this.content.trim(),date:today()};const next=[item].concat(Store.get<Note[]>('notes',NOTES).filter((n:Note)=>n.id!==item.id));if(await Store.save('notes',next)){toast('笔记已保存');back();}}

  build() {
    Column() {
      Header({ title: '笔记编辑', subtitle: 'STUDY  /  记录知识' })
      Scroll() {
        Column({space:12}) {

          Column({space:12}) {
            FieldLabel({value:'标题'})
              TextInput({text:this.title,placeholder:'笔记标题'}).maxLength(80).onChange((v:string)=>{this.title=v;})
            FieldLabel({value:'正文'})
              TextArea({text:this.content,placeholder:'写下今天的学习收获…'}).height(260).maxLength(5000).onChange((v:string)=>{this.content=v;})
            Text(this.content.length+' / 5000 字').fontSize(12).fontColor(MUTED)
          }.width('100%').padding(16).backgroundColor(WHITE).borderRadius(18).alignItems(HorizontalAlign.Start)
          Button('保存笔记').width('100%').height(46).backgroundColor(GREEN).fontColor(WHITE).borderRadius(14).onClick(()=>this.save())
          Button('复制正文').width('100%').backgroundColor(SOFT).fontColor(GREEN).onClick(()=>copyText(this.content))

        }.width('100%').padding({left:18,right:18,top:4,bottom:24}).alignItems(HorizontalAlign.Start)
      }.layoutWeight(1).width('100%').scrollBar(BarState.Off)

    }.width('100%').height('100%').backgroundColor(BG)
  }
}
