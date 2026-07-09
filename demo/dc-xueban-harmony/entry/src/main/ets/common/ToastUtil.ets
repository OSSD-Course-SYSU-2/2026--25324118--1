import { promptAction } from '@kit.ArkUI'

export function showToast(context: object, msg: string): void {
  try {
    let uiContext = (context as Record<string, object>)['getUIContext']
      ? (context as Record<string, () => object>).getUIContext()
      : undefined
    if (uiContext) {
      let prompt = uiContext.getPromptAction()
      prompt.showToast({ message: msg, duration: 2000 })
    } else {
      promptAction.showToast({ message: msg, duration: 2000 })
    }
  } catch (e) {
    promptAction.showToast({ message: msg, duration: 2000 })
  }
}