// Launcher.ets  (随便放哪，记得 config.json 里注册成首页)
import { router } from '@kit.ArkUI';

@Entry
@Component
struct Launcher {
  build() {
    Column({ space: 20 }) {
      Text('想去哪？点！').fontSize(28).margin(20)

      // 四个按钮，一路跳到四个页面
      Button('Index').onClick(() => router.pushUrl({ url: 'pages/Index' }))
      Button('Page').onClick(() => router.pushUrl({ url: 'pages/Page' }))
      Button('Page1').onClick(() => router.pushUrl({ url: 'pages/Page1' }))
      Button('Page2').onClick(() => router.pushUrl({ url: 'pages/Page2' }))
    }
    .width('100%')
    .height('100%')
    .padding(30)
    .justifyContent(FlexAlign.Center)
  }
}