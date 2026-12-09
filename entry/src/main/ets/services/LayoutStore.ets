import { preferences } from '@kit.ArkData';
import { common } from '@kit.AbilityKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { Logger } from '../common/Logger';

export class LayoutState {
  sideBarWidth: number = 240;
  navBarWidth: number = 300;
  sideBarShown: boolean = true;
  tabIndex: number = 0;
}

export class LayoutStore {
  private store: preferences.Preferences;

  constructor(context: common.Context) {
    this.store = preferences.getPreferencesSync(context, { name: 'layout' });
  }

  load(): LayoutState {
    const state: LayoutState = new LayoutState();
    try {
      state.sideBarWidth = this.store.getSync('sideBarWidth', state.sideBarWidth) as number;
      state.navBarWidth = this.store.getSync('navBarWidth', state.navBarWidth) as number;
      state.sideBarShown = this.store.getSync('sideBarShown', state.sideBarShown) as boolean;
      state.tabIndex = this.store.getSync('tabIndex', state.tabIndex) as number;
    } catch (error) {
      const err: BusinessError = error as BusinessError;
      Logger.warn('LayoutStore', `load failed: ${err.code} ${err.message}`);
    }
    return state;
  }

  save(state: LayoutState): void {
    try {
      this.store.putSync('sideBarWidth', state.sideBarWidth);
      this.store.putSync('navBarWidth', state.navBarWidth);
      this.store.putSync('sideBarShown', state.sideBarShown);
      this.store.putSync('tabIndex', state.tabIndex);
      this.store.flushSync();
      Logger.info('LayoutStore', `saved sidebar=${Math.round(state.sideBarWidth)} ` +
        `list=${Math.round(state.navBarWidth)} shown=${state.sideBarShown} tab=${state.tabIndex}`);
    } catch (error) {
      const err: BusinessError = error as BusinessError;
      Logger.error('LayoutStore', `save failed: ${err.code} ${err.message}`);
    }
  }
}
