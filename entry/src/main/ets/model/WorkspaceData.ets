export class WorkItem {
  id: number;
  title: string;
  owner: string;

  constructor(id: number, title: string, owner: string) {
    this.id = id;
    this.title = title;
    this.owner = owner;
  }
}

export class Folder {
  name: string;
  items: WorkItem[];

  constructor(name: string, items: WorkItem[]) {
    this.name = name;
    this.items = items;
  }
}

export const FOLDERS: Folder[] = [
  new Folder('Inbox', [
    new WorkItem(1, 'Replace docking station', 'Selin'),
    new WorkItem(2, 'Install DevEco Studio', 'Mert'),
    new WorkItem(3, 'Grant VPN access', 'Ece')
  ]),
  new Folder('Projects', [
    new WorkItem(4, 'Desk Records workspace', 'Can'),
    new WorkItem(5, 'Release checklist', 'Selin')
  ]),
  new Folder('Archive', [
    new WorkItem(6, 'Q3 hardware audit', 'Mert')
  ])
];

export const TAB_NAMES: string[] = ['Details', 'Activity', 'Files'];
