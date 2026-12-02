import { BG, INK, MUTED, GREEN, SOFT, WHITE, back } from '../common/Theme';
@Component
export struct Header {
  @Prop title: string = '';
  @Prop subtitle: string = '';
  build() {
    Row({space:12}) {
      Button('‹').fontSize(30).fontColor(GREEN).backgroundColor(WHITE).width(46).height(46).onClick(() => back())
      Column({space:3}) {
        Text(this.title).fontSize(24).fontWeight(FontWeight.Bold).fontColor(INK)
        Text(this.subtitle).fontSize(12).fontColor(MUTED).maxLines(1)
      }.alignItems(HorizontalAlign.Start).layoutWeight(1)
    }.width('100%').padding({left:18,right:18,top:14,bottom:12})
  }
}
@Component
export struct SectionTitle {
  @Prop title: string = '';
  @Prop detail: string = '';
  build() {
    Row() {
      Text(this.title).fontSize(18).fontWeight(FontWeight.Bold).fontColor(INK).layoutWeight(1)
      Text(this.detail).fontSize(12).fontColor(MUTED)
    }.width('100%').margin({top:8,bottom:2})
  }
}
@Component
export struct EmptyState {
  @Prop message: string = '暂无记录';
  build() {
    Column({space:8}) {
      Text('○').fontSize(30).fontColor(GREEN)
      Text(this.message).fontColor(MUTED).fontSize(14).textAlign(TextAlign.Center)
    }.width('100%').padding(26).backgroundColor(WHITE).borderRadius(18)
  }
}
@Component
export struct Metric {
  @Prop value: string = '';
  @Prop label: string = '';
  build() {
    Column({space:5}) {
      Text(this.value).fontSize(23).fontWeight(FontWeight.Bold).fontColor(GREEN).maxLines(1)
      Text(this.label).fontSize(12).fontColor(MUTED)
    }.layoutWeight(1).padding(15).backgroundColor(WHITE).borderRadius(16).alignItems(HorizontalAlign.Start)
  }
}
@Component
export struct FieldLabel {
  @Prop value: string = '';
  build() { Text(this.value).fontSize(13).fontWeight(FontWeight.Medium).fontColor(INK).width('100%') }
}
