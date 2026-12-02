import { Store } from '../common/Store';
import { BG, INK, MUTED, GREEN, SOFT, WHITE, RED, go, back, routeId, uid, today, toast, copyText } from '../common/Theme';
import { Header, SectionTitle, EmptyState, Metric, FieldLabel } from '../components/Common';
import { LostItem, LOST } from '../common/Models';

@Entry
@Component
struct LostFound {

  @State items:LostItem[]=[];
  @State query:string='';
  @State filter:string='全部';
  @State title:string='';
  @State type:string='失物';
  @State location:string='';
  @State contact:string='';
  @State showForm:boolean=false;
  onPageShow():void{this.items=Store.get<LostItem[]>('lost',LOST);}
  visible():LostItem[]{return this.items.filter((x:LostItem)=>(x.title+x.location).includes(this.query.trim())&&(this.filter==='全部'||x.type===this.filter));}
  async add():Promise<void>{if(!this.title.trim()||!this.location.trim()||!this.contact.trim()){toast('请填写物品、地点及联系方式');return;}const item:LostItem={id:uid(),title:this.title.trim(),type:this.type,location:this.location.trim(),contact:this.contact.trim(),date:today(),resolved:false};const next=[item].concat(this.items);if(await Store.save('lost',next)){this.items=next;this.title='';this.location='';this.contact='';this.showForm=false;toast('已发布到本机记录');}}
  async resolve(id:string):Promise<void>{const next=this.items.map((x:LostItem):LostItem=>{return {id:x.id,title:x.title,type:x.type,location:x.location,contact:x.contact,date:x.date,resolved:x.id===id?!x.resolved:x.resolved};});if(await Store.save('lost',next)){this.items=next;}}
  async remove(id:string):Promise<void>{const next=this.items.filter((x:LostItem)=>x.id!==id);if(await Store.save('lost',next)){this.items=next;}}

  build() {
    Column() {
      Header({ title: '失物招领', subtitle: 'LIFE  /  校园互助' })
      Scroll() {
        Column({space:12}) {

          Row({space:10}){Metric({value:this.items.filter((x:LostItem)=>!x.resolved).length.toString(),label:'待处理'})
              Metric({value:this.items.filter((x:LostItem)=>x.resolved).length.toString(),label:'已解决'})}.width('100%')
          Search({value:this.query,placeholder:'搜索物品或地点'}).backgroundColor(WHITE).onChange((v:string)=>{this.query=v;})
          Row({space:8}){ForEach(['全部','失物','招领'],(s:string)=>{Button(s).layoutWeight(1).backgroundColor(this.filter===s?GREEN:WHITE).fontColor(this.filter===s?WHITE:GREEN).onClick(()=>{this.filter=s;})},(s:string)=>s)}.width('100%')
          Button(this.showForm?'收起发布表单':'+ 发布失物或招领').width('100%').height(46).backgroundColor(GREEN).fontColor(WHITE).borderRadius(14).onClick(()=>{this.showForm=!this.showForm;})
          if(this.showForm){Column({space:9}){Select([{value:'失物'},{value:'招领'}]).value(this.type).onSelect((i:number,v:string)=>{this.type=v;})
              TextInput({text:this.title,placeholder:'物品名称'}).onChange((v:string)=>{this.title=v;})
              TextInput({text:this.location,placeholder:'地点'}).onChange((v:string)=>{this.location=v;})
              TextInput({text:this.contact,placeholder:'联系方式'}).onChange((v:string)=>{this.contact=v;})
              Button('发布到本机').width('100%').height(46).backgroundColor(GREEN).fontColor(WHITE).borderRadius(14).onClick(()=>this.add())}.width('100%').padding(16).backgroundColor(WHITE).borderRadius(18).alignItems(HorizontalAlign.Start)}
          ForEach(this.visible(),(x:LostItem)=>{
            Column({space:9}){Row(){Text(x.type).fontSize(12).fontColor(GREEN).padding(6).backgroundColor(SOFT).borderRadius(8)
              Blank()
              Text(x.resolved?'已解决':'待处理').fontSize(12).fontColor(x.resolved?GREEN:RED)}.width('100%')
              Text(x.title).fontSize(20).fontWeight(FontWeight.Bold).fontColor(INK)
              Text('地点：'+x.location+'  ·  '+x.date).fontSize(13).fontColor(MUTED)
              Text('联系：'+x.contact).fontSize(13).fontColor(MUTED)
              Row({space:6}){Button(x.resolved?'重新打开':'标记解决').fontSize(12).backgroundColor(GREEN).onClick(()=>this.resolve(x.id))
              Button('复制联系').fontSize(12).backgroundColor(SOFT).fontColor(GREEN).onClick(()=>copyText(x.contact))
              Button('删除').fontSize(12).backgroundColor('#FBECEA').fontColor(RED).onClick(()=>this.remove(x.id))}}.width('100%').padding(16).backgroundColor(WHITE).borderRadius(18).alignItems(HorizontalAlign.Start)
          },(x:LostItem)=>x.id+':'+x.resolved)
          if(this.visible().length===0){EmptyState({message:'没有匹配记录'})}
          Text('本地演示模式：发布内容仅保存在当前设备，不会公开给其他同学。').fontSize(12).fontColor(MUTED)

        }.width('100%').padding({left:18,right:18,top:4,bottom:24}).alignItems(HorizontalAlign.Start)
      }.layoutWeight(1).width('100%').scrollBar(BarState.Off)

    }.width('100%').height('100%').backgroundColor(BG)
  }
}
