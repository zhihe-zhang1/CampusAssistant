import { Store } from '../common/Store';
import { BG, INK, MUTED, GREEN, SOFT, WHITE, RED, go, back, routeId, uid, today, toast, copyText } from '../common/Theme';
import { Header, SectionTitle, EmptyState, Metric, FieldLabel } from '../components/Common';
import { Expense, EXPENSES, ProfileData, DEFAULT_PROFILE } from '../common/Models';

@Entry
@Component
struct Expenses {

  @State items:Expense[]=[];
  @State budget:number=800;
  @State name:string='';
  @State amount:string='';
  @State category:string='餐饮';
  @State filter:string='全部';
  private categories:string[]=['餐饮','学习','交通','购物','其他'];
  onPageShow():void{this.items=Store.get<Expense[]>('expenses',EXPENSES);this.budget=Store.get<ProfileData>('profile',DEFAULT_PROFILE).budget;}
  monthItems():Expense[]{return this.items.filter((e:Expense)=>e.date.slice(0,7)===today().slice(0,7));}
  total():number{return this.monthItems().reduce((sum:number,e:Expense)=>sum+e.amount,0);}
  visible():Expense[]{return this.items.filter((e:Expense)=>this.filter==='全部'||e.category===this.filter);}
  async add():Promise<void>{const n=Number(this.amount);if(!this.name.trim()||!Number.isFinite(n)||n<=0||n>100000){toast('请输入有效名称及金额');return;}const e:Expense={id:uid(),name:this.name.trim(),category:this.category,amount:Math.round(n*100)/100,date:today()};const next=[e].concat(this.items);if(await Store.save('expenses',next)){this.items=next;this.name='';this.amount='';toast('已记账');}}
  async remove(id:string):Promise<void>{const next=this.items.filter((e:Expense)=>e.id!==id);if(await Store.save('expenses',next)){this.items=next;}}

  build() {
    Column() {
      Header({ title: '校园账本', subtitle: 'LIFE  /  消费与预算' })
      Scroll() {
        Column({space:12}) {

          Column({space:10}) {
            Text('本月支出 · 元').fontColor('#D5ECE5').fontSize(13)
            Text('¥ '+this.total().toFixed(2)).fontSize(32).fontColor(WHITE).fontWeight(FontWeight.Bold)
            Progress({value:Math.min(this.total(),this.budget),total:Math.max(this.budget,1),type:ProgressType.Linear}).color('#BCE9D8').backgroundColor('#387B71').width('100%')
            Text('预算 ¥'+this.budget+'   剩余 ¥'+(this.budget-this.total()).toFixed(2)).fontSize(13).fontColor(WHITE)
          }.width('100%').padding(20).backgroundColor(GREEN).borderRadius(20).alignItems(HorizontalAlign.Start)
          SectionTitle({title:'消费分类',detail:'本月'})
          Column({space:10}) {
            ForEach(this.categories,(s:string)=>{
              Row({space:8}) {Text(s).fontSize(13).fontColor(INK).width(45)
              Progress({value:this.monthItems().filter((e:Expense)=>e.category===s).reduce((a:number,e:Expense)=>a+e.amount,0),total:Math.max(this.total(),1),type:ProgressType.Linear}).layoutWeight(1).color(GREEN)
              Text(this.monthItems().filter((e:Expense)=>e.category===s).reduce((a:number,e:Expense)=>a+e.amount,0).toFixed(2)).fontSize(12).fontColor(MUTED).width(62).textAlign(TextAlign.End)}.width('100%')
            },(s:string)=>s)
          }.width('100%').padding(16).backgroundColor(WHITE).borderRadius(18).alignItems(HorizontalAlign.Start)
          SectionTitle({title:'新增支出'})
          Column({space:9}) {
            TextInput({text:this.name,placeholder:'消费名称'}).onChange((v:string)=>{this.name=v;})
            TextInput({text:this.amount,placeholder:'金额（元）'}).type(InputType.NUMBER_DECIMAL).onChange((v:string)=>{this.amount=v;})
            Select([{value:'餐饮'},{value:'学习'},{value:'交通'},{value:'购物'},{value:'其他'}]).value(this.category).onSelect((i:number,v:string)=>{this.category=v;}).width('100%')
            Button('添加记录').width('100%').height(46).backgroundColor(GREEN).fontColor(WHITE).borderRadius(14).onClick(()=>this.add())
          }.width('100%').padding(16).backgroundColor(WHITE).borderRadius(18).alignItems(HorizontalAlign.Start)
          SectionTitle({title:'账单明细',detail:'全部日期'})
          Select([{value:'全部'},{value:'餐饮'},{value:'学习'},{value:'交通'},{value:'购物'},{value:'其他'}]).value(this.filter).onSelect((i:number,v:string)=>{this.filter=v;})
          ForEach(this.visible(),(e:Expense)=>{
            Row({space:8}){Column({space:5}){Text(e.name).fontSize(16).fontColor(INK)
              Text(e.category+' · '+e.date).fontSize(12).fontColor(MUTED)}.layoutWeight(1).alignItems(HorizontalAlign.Start)
              Text('-¥'+e.amount.toFixed(2)).fontColor(RED).fontWeight(FontWeight.Medium)
              Button('删除').fontSize(12).fontColor(RED).backgroundColor('#FBECEA').onClick(()=>this.remove(e.id))}.width('100%').padding(13).backgroundColor(WHITE).borderRadius(15)
          },(e:Expense)=>e.id)
          if(this.visible().length===0){EmptyState({message:'没有消费记录'})}

        }.width('100%').padding({left:18,right:18,top:4,bottom:24}).alignItems(HorizontalAlign.Start)
      }.layoutWeight(1).width('100%').scrollBar(BarState.Off)

    }.width('100%').height('100%').backgroundColor(BG)
  }
}
