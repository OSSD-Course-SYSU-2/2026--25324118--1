import { UIAbility, AbilityConstant, Want } from '@kit.AbilityKit'
import { hilog } from '@kit.PerformanceAnalysisKit'
import { window } from '@kit.ArkUI'

export default class EntryAbility extends UIAbility {
  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    hilog.info(0x0000, 'DC_Xueban', 'EntryAbility onCreate')
  }

  onDestroy(): void {
    hilog.info(0x0000, 'DC_Xueban', 'EntryAbility onDestroy')
  }

  onWindowStageCreate(windowStage: window.WindowStage): void {
    hilog.info(0x0000, 'DC_Xueban', 'EntryAbility onWindowStageCreate')

    windowStage.loadContent('pages/Index', (err, data) => {
      if (err.code) {
        hilog.error(0x0000, 'DC_Xueban', 'Failed to load content. Cause: %{public}s',
          JSON.stringify(err) ?? '')
        return
      }
      hilog.info(0x0000, 'DC_Xueban', 'Succeeded in loading content')
    })
  }

  onWindowStageDestroy(): void {
    hilog.info(0x0000, 'DC_Xueban', 'EntryAbility onWindowStageDestroy')
  }

  onForeground(): void {
    hilog.info(0x0000, 'DC_Xueban', 'EntryAbility onForeground')
  }

  onBackground(): void {
    hilog.info(0x0000, 'DC_Xueban', 'EntryAbility onBackground')
  }
}