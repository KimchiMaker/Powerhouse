@Entry
@Component
struct Page {
    @State flag:boolean = true


  build() {
    Column(){
      Text('组件内转场动画')
        .fontSize(35)
      Button('动画控制')
        .fontSize(45)
        .margin(30)
        .onClick(()=>{
          animateTo({
            duration: 1000
          },()=>{
            this.flag = !this.flag
          }
          )
        })
      if (this.flag){
        Image($rawfile('1.jpg')).width(300).height(300)
          .transition({type:TransitionType.Insert,scale:{x:1,y:9.0}})
          .transition({type:TransitionType.Delete,rotate:{angle:720}})
      }
    }
    .height('100%')
    .width('100%')
  }
}