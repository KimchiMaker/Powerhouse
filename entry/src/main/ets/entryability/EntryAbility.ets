import { AbilityConstant, UIAbility, Want } from '@kit.AbilityKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { display, window } from '@kit.ArkUI';

export default class EntryAbility extends UIAbility {

  /**
   * HarmonyOS 5.0.0 即API12时
   * 成员变量必须初始化或者在构造函数中进行赋值，否认会报错
   **/
  private curBp: string;
  private windowObj: window.Window;

  constructor(curBp: string,windowObj: window.Window) {
    super();
    this.curBp = curBp
    this.windowObj = windowObj
  }

  // private windowObj: window.Window = ''
  // private curBp: string;
  /**
   * 根据当前窗口尺寸更新断点
   * @param windowWidth 窗口尺寸大小
   */
  private updateBreakpoint(windowWidth: number) {
    // 将长度的单位由px换算为vp
    let windowWidthVp = windowWidth / (display.getDefaultDisplaySync().densityDPI / 160)
    let newBp: string = ''
    // 根据尺寸大小划分断点
    if (windowWidthVp < 320) {
      newBp = 'xs'
      // 加入日志信息，方便调试
      hilog.info(0x0000, 'newBp', '%{public}s', newBp);
    } else if (windowWidthVp < 600) {
      newBp = 'sm'
      hilog.info(0x0000, 'newBp', '%{public}s', newBp);
    } else if (windowWidthVp < 840) {
      newBp = 'md'
      hilog.info(0x0000, 'newBp', '%{public}s', newBp);
    } else {
      newBp = 'lg'
      hilog.info(0x0000, 'newBp', '%{public}s', newBp);
    }
    if (this.curBp !== newBp) {
      this.curBp = newBp
      // 使用状态变量记录当前断点值，存储在AppStorage中
      // api12 函数变成了setOrCreate，而不是SetOrCreate
      AppStorage.setOrCreate('currentBreakpoint', this.curBp)
    }
  }

  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onCreate');
  }

  onDestroy(): void {
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onDestroy');
  }

  onWindowStageCreate(windowStage: window.WindowStage): void {

    windowStage.getMainWindow().then((windowObj) => {
      this.windowObj = windowObj
      hilog.info(0x0000, 'this.windowObj', '%{public}s', this.windowObj);
      // 获取应用启动时的窗口尺寸
      this.updateBreakpoint(windowObj.getWindowProperties().windowRect.width)
      // 注册回调函数，监听窗口尺寸变化
      windowObj.on('windowSizeChange', (windowSize) => {
        this.updateBreakpoint(windowSize.width)
      })
    });

    // Main window is created, set main page for this ability
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onWindowStageCreate');

    windowStage.loadContent('pages/Power1', (err) => {
      if (err.code) {
        hilog.error(0x0000, 'testTag', 'Failed to load the content. Cause: %{public}s', JSON.stringify(err) ?? '');
        return;
      }
      hilog.info(0x0000, 'testTag', 'Succeeded in loading the content.');
    });
  }

  onWindowStageDestroy(): void {
    // 窗口销毁时，取消窗口尺寸变化监听
    if (this.windowObj) {
      this.windowObj.off('windowSizeChange')
    }
    // Main window is destroyed, release UI related resources
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onWindowStageDestroy');
  }

  onForeground(): void {
    // Ability has brought to foreground
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onForeground');
  }

  onBackground(): void {
    // Ability has back to background
    hilog.info(0x0000, 'testTag', '%{public}s', 'Ability onBackground');
  }
}