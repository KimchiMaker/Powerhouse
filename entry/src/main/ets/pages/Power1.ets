@Entry
@Component
struct Power1 {
  // 获取断点信息
  @StorageProp('currentBreakpoint') curBp: string = 'sm'
  /**
   * @Builder 自定义构建函数 swiperItem
   * @param imgName 图片名
   */
  @Builder swiperItem(imgName: string) {
    Column({ space: 8 }) {
      Text(imgName)
        .fontSize(30)
      Image($r('app.media.startIcon')) // 没有icon图片了
        .objectFit(ImageFit.Contain)
    }
  }

  build() {
    Column() {
      // 图片轮播效果
      Swiper() {
        this.swiperItem("图1")
        this.swiperItem("图2")
        this.swiperItem("图3")
        this.swiperItem("图4")
      }
      .height(300)
      // 根据不同的屏幕尺寸，图片轮播展示数不同
      .displayCount(this.curBp === 'sm' ? 1 : (this.curBp === "md" ? 3 : 4))
    }
    .width('100%')
    .height('100%')
  }
}