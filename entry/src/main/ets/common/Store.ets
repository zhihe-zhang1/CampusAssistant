import { preferences } from '@kit.ArkData';
import { common } from '@kit.AbilityKit';
import { promptAction } from '@kit.ArkUI';

// Preferences stores JSON for lightweight, offline-first campus records.
export class Store {
  private static db: preferences.Preferences | undefined = undefined;
  static init(context: common.UIAbilityContext): void {
    try { Store.db = preferences.getPreferencesSync(context, { name: 'campus_v1' }); }
    catch (e) { console.error('Preferences init failed: ' + JSON.stringify(e)); }
  }
  static get<T>(key: string, fallback: T): T {
    try {
      if (Store.db) {
        const value = Store.db.getSync(key, '') as string;
        if (value !== '') { return JSON.parse(value) as T; }
      }
    } catch (e) { console.error('Read failed: ' + key); }
    return fallback;
  }
  static async save<T>(key: string, value: T): Promise<boolean> {
    try {
      if (Store.db) {
        Store.db.putSync(key, JSON.stringify(value));
        await Store.db.flush();
        return true;
      }
    } catch (e) { console.error('Save failed: ' + key); }
    promptAction.showToast({ message: '本地存储失败，请重试' });
    return false;
  }
}
