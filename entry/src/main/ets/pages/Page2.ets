// Index.ets  ← 被 push 进来的页面
@Entry
@Component
struct Page2 {
  @State rotateAngle: number = 0   // 实时旋转角度
  @State scaleDex: number = 1         // 实时缩放比例

  /* 1. 页面转场声明：只要写一次，系统就会自动调用 */
  pageTransition() {
    // 进场动画：2000 ms 线性
    PageTransitionEnter({ duration: 2000, curve: Curve.Linear })
      .onEnter((type: RouteType, progress: number) => {
        // 系统每帧给你两个值：
        // type  = RouteType.Push 或 RouteType.Pop
        // progress = 0.00 → 1.00
        this.rotateAngle = progress * 360   // 进度 0~1 映射成 0~360°
        this.scaleDex = progress               // 进度 0~1 映射成 0~1 倍
      })

    // 退场动画：1000 ms 加速
    PageTransitionExit({ duration: 1000, curve: Curve.EaseIn })
      .onExit((type: RouteType, progress: number) => {
        this.rotateAngle = (1 - progress) * 360   // 反着转回去
        this.scaleDex = 1 - progress                 // 缩回去
      })
  }

  build() {
    Column() {
      Image($rawfile('1.jpg'))
        .width(200)
        .height(200)
        .rotate({ angle: this.rotateAngle })   // 实时转
        .scale({ x: this.scaleDex, y: this.scaleDex }) // 实时缩
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }
}