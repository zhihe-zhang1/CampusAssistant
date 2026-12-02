import { Store } from '../common/Store';
import { BG, INK, MUTED, GREEN, SOFT, WHITE, RED, go, back, routeId, uid, today, toast, copyText } from '../common/Theme';
import { Header, SectionTitle, EmptyState, Metric, FieldLabel } from '../components/Common';
import { photoAccessHelper } from '@kit.MediaLibraryKit';
import { fileIo as fs, fileUri } from '@kit.CoreFileKit';
import { common } from '@kit.AbilityKit';

@Entry
@Component
struct Gallery {

  @State images:string[]=[];
  @State busy:boolean=false;
  onPageShow():void{this.images=Store.get<string[]>('photos',[]);}
  async pick():Promise<void>{
    if(this.busy){return;}this.busy=true;
    try{
      const options=new photoAccessHelper.PhotoSelectOptions();options.MIMEType=photoAccessHelper.PhotoViewMIMETypes.IMAGE_TYPE;options.maxSelectNumber=3;
      const picker=new photoAccessHelper.PhotoViewPicker();const result=await picker.select(options);
      const context=getContext(this) as common.UIAbilityContext;
      const next=this.images.slice();
      for(const uri of result.photoUris){
        const path=context.filesDir+'/campus_'+uid()+'.jpg';
        const source=fs.openSync(uri,fs.OpenMode.READ_ONLY);
        try{await fs.copyFile(source.fd,path);}finally{fs.closeSync(source);}
        next.unshift(path);
      }
      if(result.photoUris.length>0&&await Store.save('photos',next)){this.images=next;toast('照片已保存至应用沙箱');}
    }catch(e){toast('未能导入图片，请检查图库或文件权限');}finally{this.busy=false;}
  }
  async remove(path:string):Promise<void>{const next=this.images.filter((s:string)=>s!==path);if(await Store.save('photos',next)){this.images=next;try{fs.unlinkSync(path);}catch(e){console.error('Photo cleanup failed');}}}

  build() {
    Column() {
      Header({ title: '校园相册', subtitle: 'LIFE  /  系统图库选择' })
      Scroll() {
        Column({space:12}) {

          Column({space:8}){Text('记录校园生活').fontSize(24).fontWeight(FontWeight.Bold).fontColor(WHITE)
              Text('系统 PhotoViewPicker · 本地相册').fontSize(13).fontColor('#D5ECE5')
              Text('已导入 '+this.images.length+' 张照片').fontSize(13).fontColor(WHITE)}.width('100%').padding(20).backgroundColor(GREEN).borderRadius(22).alignItems(HorizontalAlign.Start)
          Button(this.busy?'正在选择…':'+ 从手机图库选择照片').width('100%').height(46).backgroundColor(GREEN).fontColor(WHITE).borderRadius(14).enabled(!this.busy).onClick(()=>this.pick())
          if(this.images.length===0){EmptyState({message:'暂无照片。请先在模拟器或真机图库准备图片。'})}
          ForEach(this.images,(path:string)=>{Column({space:8}){Image(fileUri.getUriFromPath(path)).width('100%').height(190).objectFit(ImageFit.Contain).borderRadius(12).backgroundColor('#E8EFEB')
              Row(){Text('校园照片').fontSize(14).fontColor(INK).layoutWeight(1)
              Button('删除').fontSize(12).backgroundColor('#FBECEA').fontColor(RED).onClick(()=>this.remove(path))}.width('100%')}.width('100%').padding(16).backgroundColor(WHITE).borderRadius(18).alignItems(HorizontalAlign.Start)},(path:string)=>path)
          Text('仅访问用户主动选择的图片，复制到应用私有目录，重启后仍可查看。').fontSize(12).fontColor(MUTED)

        }.width('100%').padding({left:18,right:18,top:4,bottom:24}).alignItems(HorizontalAlign.Start)
      }.layoutWeight(1).width('100%').scrollBar(BarState.Off)

    }.width('100%').height('100%').backgroundColor(BG)
  }
}
