import { router, promptAction } from '@kit.ArkUI';
import { pasteboard } from '@kit.BasicServicesKit';
export const BG: string = '#F3F6F5';
export const INK: string = '#152F2B';
export const MUTED: string = '#647A75';
export const GREEN: string = '#185B52';
export const SOFT: string = '#DDEFE8';
export const WHITE: string = '#FFFFFF';
export const RED: string = '#B54738';
export function toast(message: string): void { promptAction.showToast({ message: message }); }
export interface RouteData { id: string; }
export function go(page: string, id: string = ''): void {
  const params: RouteData = { id: id };
  router.pushUrl({ url: 'pages/' + page, params: params }).catch(() => { toast('页面打开失败'); });
}
export function back(): void { router.back(); }
export function routeId(): string {
  const params = router.getParams() as RouteData;
  return params ? params.id : '';
}
export function uid(): string { return Date.now().toString() + '-' + Math.floor(Math.random()*100000).toString(); }
export function today(): string {
  const d = new Date();
  return d.getFullYear() + '-' + ('0' + (d.getMonth()+1)).slice(-2) + '-' + ('0' + d.getDate()).slice(-2);
}
export async function copyText(text: string): Promise<void> {
  try {
    const data = pasteboard.createData(pasteboard.MIMETYPE_TEXT_PLAIN, text);
    await pasteboard.getSystemPasteboard().setData(data);
    toast('已复制到系统剪贴板');
  } catch (e) { toast('复制失败，请重试'); }
}
