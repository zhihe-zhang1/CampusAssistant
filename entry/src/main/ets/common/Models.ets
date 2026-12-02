export interface Task { id: string; title: string; due: string; priority: string; detail: string; done: boolean; }
export interface Note { id: string; title: string; body: string; date: string; }
export interface Course { id: string; title: string; day: number; time: string; room: string; teacher: string; }
export interface Expense { id: string; name: string; category: string; amount: number; date: string; }
export interface Grade { id: string; subject: string; score: number; credit: number; }
export interface Notice { id: string; title: string; category: string; date: string; body: string; }
export interface Book { id: string; title: string; author: string; location: string; }
export interface LostItem { id: string; title: string; type: string; location: string; contact: string; date: string; resolved: boolean; }
export interface Place { id: string; name: string; hours: string; description: string; }
export interface Contact { name: string; number: string; detail: string; }
export interface ProfileData { name: string; studentId: string; major: string; budget: number; remind: boolean; }
export const DEFAULT_PROFILE: ProfileData = { name: '同学', studentId: '', major: '软件工程', budget: 800, remind: true };
export const TASKS: Task[] = [
  { id:'t1', title:'完成鸿蒙课程实验', due:'2026-12-05', priority:'高', detail:'完成界面、事件绑定和测试记录', done:false },
  { id:'t2', title:'归还图书馆借阅书籍', due:'2026-12-10', priority:'中', detail:'图书馆二楼自助还书机', done:false },
  { id:'t3', title:'整理本周学习笔记', due:'2026-11-28', priority:'低', detail:'复习 ArkTS 基础', done:true }
];
export const NOTES: Note[] = [{ id:'n1', title:'ArkTS 学习记录', body:'@State 用于驱动界面刷新；页面路由可携带参数。', date:'2026-11-28' }];
export const COURSES: Course[] = [
 { id:'c1', title:'面向对象程序设计',day:1,time:'08:00–09:40',room:'教学楼 A203',teacher:'李老师' },
 { id:'c2', title:'高等数学',day:1,time:'10:00–11:40',room:'教学楼 B105',teacher:'张老师' },
 { id:'c3', title:'鸿蒙应用开发',day:2,time:'14:00–15:40',room:'实验楼 C302',teacher:'陈老师' },
 { id:'c4', title:'大学英语',day:3,time:'08:00–09:40',room:'教学楼 A101',teacher:'王老师' },
 { id:'c5', title:'数据库原理',day:4,time:'10:00–11:40',room:'实验楼 C201',teacher:'周老师' },
 { id:'c6', title:'计算机网络',day:5,time:'14:00–15:40',room:'教学楼 B202',teacher:'刘老师' }
];
export const EXPENSES: Expense[] = [ {id:'e1',name:'午餐',category:'餐饮',amount:18,date:'2026-11-28'}, {id:'e2',name:'实验笔记本',category:'学习',amount:12.5,date:'2026-11-28'} ];
export const GRADES: Grade[] = [{id:'g1',subject:'程序设计',score:92,credit:4},{id:'g2',subject:'高等数学',score:86,credit:5},{id:'g3',subject:'大学英语',score:88,credit:3}];
export const NOTICES: Notice[] = [
 {id:'a1',title:'期末考试安排说明',category:'教务',date:'2026-11-28',body:'请关注学院发布的正式考试安排，提前核对课程、考场及考试时间。此公告为课程项目演示数据。'},
 {id:'a2',title:'图书馆阅读主题活动',category:'活动',date:'2026-11-26',body:'本周开展校园阅读交流活动，欢迎同学分享读书心得。具体安排以学校通知为准。'},
 {id:'a3',title:'校园网络维护提示',category:'生活',date:'2026-11-25',body:'校园网络可能进行例行维护。请提前保存学习资料。本信息为演示数据。'},
 {id:'a4',title:'创新实践作品征集',category:'活动',date:'2026-11-24',body:'欢迎提交课程实践、软件开发等创新作品，与同学开展交流。'}
];
export const BOOKS: Book[] = [ {id:'b1',title:'计算机网络',author:'谢希仁',location:'二楼 · TP 区'}, {id:'b2',title:'数据库系统概论',author:'王珊、萨师煊',location:'二楼 · TP 区'}, {id:'b3',title:'软件工程导论',author:'张海藩',location:'三楼 · 软件区'}, {id:'b4',title:'高等数学',author:'同济大学数学系',location:'一楼 · O 区'} ];
export const LOST: LostItem[] = [{id:'l1',title:'蓝色水杯',type:'失物',location:'教学楼 A203',contact:'示例：校园服务台',date:'2026-11-28',resolved:false}];
export const PLACES: Place[] = [{id:'p1',name:'图书馆',hours:'08:00–22:00',description:'学习、自习、借阅与电子资源服务。'}, {id:'p2',name:'教学楼 A',hours:'07:00–22:00',description:'公共课教室与自习区域。'}, {id:'p3',name:'实验楼',hours:'08:00–21:00',description:'计算机实验室与创新实践空间。'}, {id:'p4',name:'学生食堂',hours:'07:00–20:00',description:'校园餐饮服务与休息区域。'}, {id:'p5',name:'体育馆',hours:'09:00–21:00',description:'室内运动和校园体育活动。'}, {id:'p6',name:'学生服务中心',hours:'09:00–17:00',description:'学籍、咨询和校园事务服务。'}];
export const CONTACTS: Contact[] = [{name:'教务处',number:'示例分机 1001',detail:'选课、成绩及学籍咨询'}, {name:'图书馆',number:'示例分机 1002',detail:'借阅、自习与资源服务'}, {name:'学生服务中心',number:'示例分机 1003',detail:'校园事务办理'}, {name:'网络服务中心',number:'示例分机 1004',detail:'校园网连接问题'}];
