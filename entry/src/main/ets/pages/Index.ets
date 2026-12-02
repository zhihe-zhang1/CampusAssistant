import { Store } from '../common/Store';
import { BG, INK, MUTED, GREEN, SOFT, WHITE, RED, go, back, routeId, uid, today, toast, copyText } from '../common/Theme';
import { Header, SectionTitle, EmptyState, Metric, FieldLabel } from '../components/Common';
import { Task, TASKS, ProfileData, DEFAULT_PROFILE, Course, COURSES, Notice, NOTICES } from '../common/Models';
interface MenuItem { title: string; icon: string; page: string; detail: string; color: string; }
@Entry
@Component
struct Index {
  @State name: string = '同学';
  @State tasks: Task[] = [];
  @State courses: Course[] = [];
  @State query: string = '';
  @State tab: number = 0;
  @State focusCount: number = 0;
  @State notices: Notice[] = NOTICES;
  private menus: MenuItem[] = [
    {title:'我的课表',icon:'课',page:'Schedule',detail:'每周课程',color:'#DDEFE8'},
    {title:'待办事项',icon:'待',page:'Tasks',detail:'任务管理',color:'#FCE9D4'},
    {title:'学习笔记',icon:'记',page:'Notes',detail:'随时记录',color:'#E4E9FA'},
    {title:'校园账本',icon:'账',page:'Expenses',detail:'预算追踪',color:'#F9E2E0'},
    {title:'成绩分析',icon:'绩',page:'Grades',detail:'加权均分',color:'#E4E9FA'},
    {title:'校园公告',icon:'告',page:'Notices',detail:'校内动态',color:'#DDEFE8'},
    {title:'图书收藏',icon:'书',page:'Library',detail:'书目与收藏',color:'#FCE9D4'},
    {title:'失物招领',icon:'寻',page:'LostFound',detail:'发布与找回',color:'#F9E2E0'},
    {title:'校园导览',icon:'图',page:'CampusMap',detail:'校园设施',color:'#DDEFE8'},
    {title:'服务通讯',icon:'联',page:'Contacts',detail:'服务分机',color:'#E4E9FA'},
    {title:'专注计时',icon:'时',page:'Focus',detail:'学习番茄钟',color:'#FCE9D4'},
    {title:'校园相册',icon:'影',page:'Gallery',detail:'系统图库',color:'#F9E2E0'},
    {title:'个人中心',icon:'我',page:'Profile',detail:'资料与设置',color:'#DDEFE8'}
  ];
  onPageShow(): void {
    this.name = Store.get<ProfileData>('profile',DEFAULT_PROFILE).name;
    this.tasks = Store.get<Task[]>('tasks', TASKS);
    this.courses = Store.get<Course[]>('courses', COURSES);
    this.focusCount = Store.get<number>('focusCount',0);
  }
  filtered(): MenuItem[] { return this.menus.filter((m: MenuItem) => (m.title + m.detail).includes(this.query.trim())); }
  @Builder tile(m: MenuItem) {
    Column({space:8}) {
      Text(m.icon).fontSize(18).fontWeight(FontWeight.Bold).fontColor(GREEN).width(42).height(42).textAlign(TextAlign.Center).backgroundColor(m.color).borderRadius(14)
      Text(m.title).fontSize(14).fontWeight(FontWeight.Medium).fontColor(INK).maxLines(1)
      Text(m.detail).fontSize(11).fontColor(MUTED).maxLines(1)
    }.width('31.5%').margin({bottom:10}).padding({top:13,bottom:13}).backgroundColor(WHITE).borderRadius(16).onClick(() => go(m.page))
  }
  @Builder home() {
    Column({space:14}) {
      Row() {
        Column({space:3}) {
          Text('CAMPUS  /  校园助手').fontSize(12).fontColor(GREEN).fontWeight(FontWeight.Medium)
          Text('你好，' + this.name).fontSize(26).fontColor(INK).fontWeight(FontWeight.Bold)
        }.alignItems(HorizontalAlign.Start).layoutWeight(1)
        Text('我').width(45).height(45).backgroundColor(SOFT).borderRadius(23).textAlign(TextAlign.Center).fontColor(GREEN).onClick(() => go('Profile'))
      }.width('100%')
      Column({space:10}) {
        Text('MY CAMPUS DAY').fontSize(11).fontColor('#D2EAE1')
        Text('让校园生活井井有条').fontSize(23).fontWeight(FontWeight.Bold).fontColor(WHITE)
        Text(today() + '  ·  学习 / 生活 / 成长').fontSize(13).fontColor('#D2EAE1')
        Row({space:8}) {
          Button('查看课表').backgroundColor(WHITE).fontColor(GREEN).onClick(() => go('Schedule'))
          Button('开始专注').backgroundColor('#327E70').fontColor(WHITE).onClick(() => go('Focus'))
        }
      }.width('100%').padding(20).backgroundColor(GREEN).borderRadius(24).alignItems(HorizontalAlign.Start)
      Row({space:10}) {
        Metric({value:this.tasks.filter((t:Task)=>!t.done).length.toString(),label:'未完成待办'})
        Metric({value:this.courses.filter((c:Course)=>c.day===new Date().getDay()).length.toString(),label:'今日课程'})
        Metric({value:this.focusCount.toString(),label:'专注次数'})
      }.width('100%')
      Search({value:this.query,placeholder:'搜索校园功能'}).width('100%').height(45).backgroundColor(WHITE).onChange((v:string)=>{this.query=v;})
      SectionTitle({title:'校园服务',detail:'13 项功能'})
      Flex({wrap:FlexWrap.Wrap,justifyContent:FlexAlign.SpaceBetween}) {
        ForEach(this.filtered(), (m:MenuItem) => { this.tile(m) }, (m:MenuItem)=>m.page)
      }.width('100%')
      if (this.filtered().length === 0) { EmptyState({message:'未找到相关功能'}) }
      SectionTitle({title:'最新公告',detail:'查看全部 ›'})
      ForEach(this.notices.slice(0,2),(n:Notice)=>{
        Row({space:10}) {
          Text(n.category).fontSize(12).fontColor(GREEN).padding(8).backgroundColor(SOFT).borderRadius(8)
          Column({space:5}) { Text(n.title).fontSize(15).fontColor(INK)
               Text(n.date).fontSize(12).fontColor(MUTED) }.alignItems(HorizontalAlign.Start).layoutWeight(1)
          Text('›').fontColor(MUTED)
        }.width('100%').padding(14).backgroundColor(WHITE).borderRadius(16).onClick(()=>go('NoticeDetail',n.id))
      },(n:Notice)=>n.id)
    }.width('100%').padding(18)
  }
  @Builder tabPanel(title:string, list:MenuItem[]) {
    Column({space:14}) {
      Text(title).fontSize(27).fontWeight(FontWeight.Bold).fontColor(INK).width('100%')
      ForEach(list,(m:MenuItem)=>{
        Row({space:13}) {
          Text(m.icon).fontSize(20).fontColor(GREEN).width(48).height(48).backgroundColor(m.color).borderRadius(13).textAlign(TextAlign.Center)
          Column({space:5}) {Text(m.title).fontSize(17).fontColor(INK).fontWeight(FontWeight.Medium)
              Text(m.detail).fontSize(13).fontColor(MUTED)}.alignItems(HorizontalAlign.Start).layoutWeight(1)
          Text('›').fontSize(22).fontColor(MUTED)
        }.width('100%').padding(15).backgroundColor(WHITE).borderRadius(18).onClick(()=>go(m.page))
      },(m:MenuItem)=>m.page)
    }.width('100%').padding(18)
  }
  @Builder nav(label:string, glyph:string, index:number) {
    Column({space:4}) {
      Text(glyph).fontSize(21).fontColor(this.tab===index?GREEN:MUTED)
      Text(label).fontSize(12).fontColor(this.tab===index?GREEN:MUTED).fontWeight(this.tab===index?FontWeight.Bold:FontWeight.Normal)
    }.layoutWeight(1).padding(9).onClick(()=>{this.tab=index;})
  }
  build() {
    Column() {
      Scroll() {
        if (this.tab===0) { this.home() }
        else if (this.tab===1) { this.tabPanel('学习空间',this.menus.filter((m:MenuItem)=>['Schedule','Tasks','Notes','Grades','Library','Focus'].includes(m.page))) }
        else if (this.tab===2) { this.tabPanel('校园生活',this.menus.filter((m:MenuItem)=>['Expenses','Notices','LostFound','CampusMap','Contacts','Gallery'].includes(m.page))) }
        else { this.tabPanel('我的校园',this.menus.filter((m:MenuItem)=>['Profile','Notes','Tasks','Focus'].includes(m.page))) }
      }.layoutWeight(1).width('100%').scrollBar(BarState.Off)
      Row() {this.nav('首页','⌂',0)
              this.nav('学习','▤',1)
              this.nav('生活','◇',2)
              this.nav('我的','◎',3)}.width('100%').backgroundColor(WHITE).padding({bottom:5})
    }.width('100%').height('100%').backgroundColor(BG)
  }
}
