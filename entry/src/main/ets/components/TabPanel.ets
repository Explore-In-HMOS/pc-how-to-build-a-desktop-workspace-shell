import { Logger } from '../common/Logger';
import { WorkItem } from '../model/WorkspaceData';

@ComponentV2({ freezeWhenInactive: true })
export struct TabPanel {
  @Param @Require tabName: string;
  @Param @Require item: WorkItem;
  @Param tick: number = 0;
  @Local updates: number = 0;

  @Monitor('tick')
  onTick(): void {
    this.updates++;
    Logger.debug('TabPanel', `${this.tabName} updated at tick ${this.tick}`);
  }

  build() {
    Column({ space: 12 }) {
      Text(`${this.tabName} · ${this.item.title}`)
        .fontSize(18)
        .fontWeight(FontWeight.Medium)
        .fontColor($r('app.color.text_primary'))
      Text(`Owner: ${this.item.owner}`)
        .fontSize(14)
        .fontColor($r('app.color.text_secondary'))
      Text(`Updates received while visible: ${this.updates}`)
        .fontSize(14)
        .fontColor($r('app.color.accent'))
    }
    .width('100%')
    .height('100%')
    .padding(20)
    .alignItems(HorizontalAlign.Start)
  }
}
