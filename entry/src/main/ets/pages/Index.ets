@Entry
@Component
struct Index {
  @State message: string = 'Hello World';
  @State itemAlign: HorizontalAlign = HorizontalAlign.Start
  build() {
    Column(){
      Text('显式动画')
        .fontSize(35)
      Button('动画执行')
        .width(100)
        .height(50)
        .onClick(() => {
        animateTo({
          duration: 1000,
          iterations: -1,
          curve : Curve.EaseInOut
        },()=> {
          this.itemAlign = HorizontalAlign.End;
        }
        )
      })
    }
    .alignItems(this.itemAlign)
    .height('100%')
    .width('100%')
  }
}