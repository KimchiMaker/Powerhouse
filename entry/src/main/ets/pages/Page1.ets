import { router } from '@kit.ArkUI';

@Entry
@Component
struct Page1 {
  @State message: string = 'Hello World';
  @State scale1: number = 1

  pageTransition() {
    PageTransitionEnter({ duration: 1200, curve: Curve.Linear })
      .onEnter((type: RouteType, progress: number) => {
        this.scale1 = progress      // 0→1
      })

    PageTransitionExit({ duration: 600, curve: Curve.Ease })
      .onExit((type: RouteType, progress: number) => {
        this.scale1 = 1 - progress  // 1→0
      })
  }

  build() {
    Column({space: 10 }){
      Image($rawfile('1.jpg'))
        .width('100%')
        .height('50%')
        .margin({top: 50})
      Button('动画执行').fontSize(35)
        .onClick(()=>{
          router.pushUrl({ url:'pages/Launcher'})
        })

    }
    .scale({x:this.scale1})

    .height('100%')
    .width('100%')
  }
}