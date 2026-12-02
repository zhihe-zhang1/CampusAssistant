import { UIAbility } from '@kit.AbilityKit';
import { window } from '@kit.ArkUI';
import { Store } from '../common/Store';
export default class EntryAbility extends UIAbility {
  onCreate(): void { Store.init(this.context); }
  onWindowStageCreate(windowStage: window.WindowStage): void {
    windowStage.loadContent('pages/Index', (err) => {
      if (err.code) { console.error('loadContent: ' + err.message); }
    });
  }
}
