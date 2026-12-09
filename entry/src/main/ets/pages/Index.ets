import { common } from '@kit.AbilityKit';
import { Logger } from '../common/Logger';
import { TabPanel } from '../components/TabPanel';
import { FOLDERS, Folder, TAB_NAMES, WorkItem } from '../model/WorkspaceData';
import { LayoutState, LayoutStore } from '../services/LayoutStore';

const DETAIL_ROUTE: string = 'Detail';
const SAVE_DELAY_MS: number = 500;

@Entry
@ComponentV2
struct Index {
  @Local sideBarWidth: number = 240;
  @Local navBarWidth: number = 300;
  @Local sideBarShown: boolean = true;
  @Local activeTab: number = 0;
  @Local folderIndex: number = 0;
  @Local selected: WorkItem | undefined = undefined;
  @Local tick: number = 0;
  private pathStack: NavPathStack = new NavPathStack();
  private store: LayoutStore | undefined = undefined;
  private tabs: TabsController = new TabsController();
  private ticker: number = -1;
  private saveTimer: number = -1;

  aboutToAppear(): void {
    const context: common.Context = this.getUIContext().getHostContext()!;
    this.store = new LayoutStore(context);
    const state: LayoutState = this.store.load();
    this.sideBarWidth = state.sideBarWidth;
    this.navBarWidth = state.navBarWidth;
    this.sideBarShown = state.sideBarShown;
    this.activeTab = state.tabIndex;
    Logger.info('Index',
      `restored sidebar=${Math.round(state.sideBarWidth)} list=${Math.round(state.navBarWidth)} tab=${state.tabIndex}`);
    this.open(FOLDERS[0].items[0]);
    this.ticker = setInterval(() => {
      this.tick++;
    }, 1000);
  }

  aboutToDisappear(): void {
    clearInterval(this.ticker);
  }

  @Monitor('sideBarWidth', 'navBarWidth', 'sideBarShown', 'activeTab')
  onLayoutChange(): void {
    if (this.saveTimer >= 0) {
      clearTimeout(this.saveTimer);
    }
    this.saveTimer = setTimeout(() => {
      this.saveTimer = -1;
      const state: LayoutState = new LayoutState();
      state.sideBarWidth = this.sideBarWidth;
      state.navBarWidth = this.navBarWidth;
      state.sideBarShown = this.sideBarShown;
      state.tabIndex = this.activeTab;
      this.store?.save(state);
    }, SAVE_DELAY_MS);
  }

  folder(): Folder {
    return FOLDERS[this.folderIndex];
  }

  open(item: WorkItem): void {
    this.selected = item;
    this.pathStack.replacePathByName(DETAIL_ROUTE, item, false);
  }

  @Builder
  detailPage(name: string) {
    if (name === DETAIL_ROUTE && this.selected !== undefined) {
      NavDestination() {
        Tabs({ index: this.activeTab, controller: this.tabs }) {
          ForEach(TAB_NAMES, (tabName: string) => {
            TabContent() {
              TabPanel({ tabName: tabName, item: this.selected!, tick: this.tick })
            }
            .tabBar(tabName)
          }, (tabName: string) => tabName)
        }
        .onChange((index: number) => {
          this.activeTab = index;
        })
      }
      .title(this.selected.title)
    }
  }

  @Builder
  folderEntries() {
    Text('Folders')
      .fontSize(14)
      .fontColor($r('app.color.text_secondary'))
      .padding({ left: 16, top: 88, bottom: 8 })
    ForEach(FOLDERS, (folder: Folder, index: number) => {
      Text(`${folder.name} (${folder.items.length})`)
        .width('100%')
        .padding({ left: 16, top: 10, bottom: 10 })
        .fontSize(15)
        .fontColor($r('app.color.text_primary'))
        .backgroundColor(index === this.folderIndex ? $r('app.color.row_selected') : Color.Transparent)
        .onClick(() => {
          this.folderIndex = index;
        })
    }, (folder: Folder) => folder.name)
  }

  @Builder
  folderItemList() {
    List({ space: 4 }) {
      ForEach(this.folder().items, (item: WorkItem) => {
        ListItem() {
          Text(item.title)
            .width('100%')
            .padding(12)
            .fontSize(15)
            .fontColor($r('app.color.text_primary'))
            .borderRadius(8)
            .backgroundColor(this.selected?.id === item.id ? $r('app.color.row_selected') :
              $r('app.color.card_background'))
        }
        .onClick(() => this.open(item))
      }, (item: WorkItem) => `${item.id}`)
    }
    .padding(12)
  }

  @Builder
  workspaceStatusBar() {
    Row({ space: 16 }) {
      Text(this.selected !== undefined ? `${this.folder().name} › ${this.selected.title}` : this.folder().name)
        .fontSize(13)
        .fontColor($r('app.color.text_primary'))
      Blank()
      Text(`Sidebar ${Math.round(this.sideBarWidth)} vp · List ${Math.round(this.navBarWidth)} vp · ` +
        `Tab ${TAB_NAMES[this.activeTab]} · Tick ${this.tick}`)
        .fontSize(13)
        .fontColor($r('app.color.text_secondary'))
    }
    .width('100%')
    .height(32)
    .padding({ left: 16, right: 16 })
    .backgroundColor($r('app.color.status_background'))
  }

  build() {
    Column() {
      SideBarContainer(SideBarContainerType.Embed) {
        Column({ space: 4 }) {
          this.folderEntries()
        }
        .height('100%')
        .alignItems(HorizontalAlign.Start)
        .backgroundColor($r('app.color.sidebar_background'))

        Navigation(this.pathStack) {
          this.folderItemList()
        }
        .title(this.folder().name)
        .mode(NavigationMode.Split)
        .navBarWidth(this.navBarWidth!!)
        .navBarWidthRange([220, 420])
        .minContentWidth(360)
        .navDestination(this.detailPage)
      }
      .layoutWeight(1)
      .showSideBar(this.sideBarShown)
      .sideBarWidth(this.sideBarWidth!!)
      .minSideBarWidth(180)
      .maxSideBarWidth(320)
      .minContentWidth(600)
      .autoHide(false)
      .onChange((shown: boolean) => {
        this.sideBarShown = shown;
      })

      this.workspaceStatusBar()
    }
    .width('100%')
    .height('100%')
    .backgroundColor($r('app.color.page_background'))
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }
}
