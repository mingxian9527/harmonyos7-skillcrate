// SkillCrate：HarmonyOS 7 Skills 装箱与路由界面示例（离线模拟，不连接真实小艺服务）

interface SkillSpec {
  id: number;
  code: string;
  name: string;
  group: string;
  accent: string;
  sentence: string;
  reply: string;
}

const SKILLS: SkillSpec[] = [
  { id: 0, code: '01', name: '通勤播报', group: '出行', accent: '#FDE047', sentence: '看看今天怎么回家最顺', reply: '已读取示例路况：地铁 1 号线换乘少，预计 32 分钟。' },
  { id: 1, code: '02', name: '会议便签', group: '办公', accent: '#5EEAD4', sentence: '帮我把 14:00 的方案评审记成待办', reply: '已整理会议标题、时间与地点，写入日历草稿并生成 3 条前置待办。' },
  { id: 2, code: '03', name: '睡前关灯', group: '家居', accent: '#C4B5FD', sentence: '我躺下了，把卧室灯关掉', reply: '已调用家居场景：卧室主灯关闭，夜灯调到 8% 暖光。' }
];

@Entry
@Component
struct Index {
  @State loaded: number = 1;
  @State selected: number = 0;
  @State testing: boolean = false;
  @State log: string = '技能盒里只有 1 枚技能，先把「通勤播报」放进了第一个槽位';

  private loadAll(): void {
    if (this.loaded < SKILLS.length) {
      this.loaded = SKILLS.length;
      this.selected = 1;
      this.testing = true;
      this.log = '3 枚 Skills 一次装填，试跑「会议便签」命中，路由耗时 180 ms';
    } else {
      this.loaded = 1;
      this.selected = 0;
      this.testing = false;
      this.log = '技能盒已清空，只留下「通勤播报」作为默认入口';
    }
  }

  private nextSkill(): void {
    if (this.loaded === 1) {
      this.log = '目前只有「通勤播报」可用，先点一次「一键装填」把另外两枚放进来';
      return;
    }
    this.selected = (this.selected + 1) % this.loaded;
    this.testing = true;
    this.log = '当前试跑「' + SKILLS[this.selected].name + '」，输入句与返回结果同步换成了这一枚的内容';
  }

  @Builder
  Header() {
    Column({ space: 6 }) {
      Row() {
        Text('SKILL CRATE / ROUTER LAB')
          .fontSize(10)
          .letterSpacing(1.3)
          .fontColor('#FDE047')
        Blank()
        Text('API 20')
          .fontSize(8)
          .fontWeight(FontWeight.Bold)
          .fontColor('#0B1020')
          .padding({ left: 8, right: 8, top: 4, bottom: 4 })
          .backgroundColor('#FDE047')
          .borderRadius(10)
      }
      .width('100%')

      Text('把日常动作，装进小艺的技能盒')
        .fontSize(23)
        .fontWeight(FontWeight.Bold)
        .fontColor('#F8FAFC')
      Text('Skills 装配台草图：哪一枚技能已经就位、用户这句话会落到哪枚技能、返回结果从哪来，都摆在同一屏里。')
        .fontSize(10)
        .lineHeight(16)
        .fontColor('#94A3B8')
    }
    .width('100%')
    .alignItems(HorizontalAlign.Start)
  }

  @Builder
  SlotCard(k: SkillSpec) {
    Column({ space: 8 }) {
      Row({ space: 10 }) {
        Column() {
          Text(k.code)
            .fontSize(13)
            .fontWeight(FontWeight.Bold)
            .fontColor('#0B1020')
        }
        .width(34)
        .height(34)
        .justifyContent(FlexAlign.Center)
        .backgroundColor(k.accent)
        .borderRadius(12)

        Column({ space: 2 }) {
          Row({ space: 6 }) {
            Text(k.name)
              .fontSize(13)
              .fontWeight(FontWeight.Bold)
              .fontColor('#F8FAFC')
            Text(k.group)
              .fontSize(8)
              .fontColor(k.accent)
              .padding({ left: 6, right: 6, top: 2, bottom: 2 })
              .backgroundColor('#1E293B')
              .borderRadius(8)
          }
          Text(k.sentence)
            .fontSize(8)
            .fontColor('#94A3B8')
            .maxLines(1)
            .width('100%')
        }
        .layoutWeight(1)
        .alignItems(HorizontalAlign.Start)
        .margin({ left: 2 })

        Text(k.id < this.loaded ? '已装填' : '空槽位')
          .fontSize(8)
          .fontWeight(FontWeight.Bold)
          .fontColor(k.id < this.loaded ? k.accent : '#64748B')
      }
      .width('100%')

      Row({ space: 6 }) {
        Row()
          .width(k.id < this.loaded ? 216 : 24)
          .height(4)
          .borderRadius(2)
          .backgroundColor(k.accent)
        Text(k.id < this.loaded ? 'READY' : 'LOCKED')
          .fontSize(7)
          .fontColor(k.id < this.loaded ? k.accent : '#475569')
      }
      .width('100%')
    }
    .width('100%')
    .padding(12)
    .backgroundColor('#111A2E')
    .borderRadius(16)
    .border({ width: this.selected === k.id && k.id < this.loaded ? 2 : 1, color: this.selected === k.id && k.id < this.loaded ? k.accent : '#26334D' })
    .opacity(k.id < this.loaded ? 1 : 0.42)
  }

  @Builder
  Tray() {
    Column({ space: 8 }) {
      Row() {
        Text('SKILL SLOTS')
          .fontSize(9)
          .letterSpacing(1)
          .fontColor('#94A3B8')
        Blank()
        Text(this.loaded.toString() + ' / ' + SKILLS.length.toString())
          .fontSize(11)
          .fontWeight(FontWeight.Bold)
          .fontColor('#FDE047')
      }
      .width('100%')

      ForEach(SKILLS, (k: SkillSpec) => {
        this.SlotCard(k)
      }, (k: SkillSpec) => k.id.toString())
    }
    .width('100%')
    .padding(12)
    .backgroundColor('#0E1628')
    .borderRadius(22)
    .border({ width: 1, color: '#243250' })
  }

  @Builder
  RouterBox() {
    Column({ space: 8 }) {
      Row() {
        Text('ROUTER TRACE')
          .fontSize(9)
          .letterSpacing(1)
          .fontColor('#94A3B8')
        Blank()
        Text(this.testing ? '命中' : '等待输入')
          .fontSize(9)
          .fontWeight(FontWeight.Bold)
          .fontColor(this.testing ? '#5EEAD4' : '#64748B')
      }
      .width('100%')

      Text('> ' + SKILLS[this.selected].sentence)
        .fontSize(11)
        .lineHeight(17)
        .fontColor('#E2E8F0')
        .width('100%')
      Divider().color('#26334D').strokeWidth(1)

      if (this.testing) {
        Text(SKILLS[this.selected].reply)
          .fontSize(11)
          .lineHeight(18)
          .fontColor('#F8FAFC')
          .width('100%')
        Row({ space: 6 }) {
          Text('命中：' + SKILLS[this.selected].name)
            .fontSize(8)
            .fontColor('#0B1020')
            .padding({ left: 7, right: 7, top: 3, bottom: 3 })
            .backgroundColor(SKILLS[this.selected].accent)
            .borderRadius(8)
          Text('置信度 0.92')
            .fontSize(8)
            .fontColor('#94A3B8')
          Text('180 ms')
            .fontSize(8)
            .fontColor('#94A3B8')
        }
        .width('100%')
      } else {
        Text('把另外两枚技能装进槽位后，这里会显示小艺技能路由的模拟命中结果。')
          .fontSize(9)
          .lineHeight(15)
          .fontColor('#64748B')
          .width('100%')
      }
    }
    .width('100%')
    .padding(14)
    .backgroundColor('#0E1628')
    .borderRadius(20)
    .border({ width: 1, color: '#243250' })
  }

  build() {
    Scroll() {
      Column({ space: 11 }) {
        this.Header()
        this.Tray()
        this.RouterBox()

        Row({ space: 8 }) {
          Button(this.loaded < SKILLS.length ? '一键装填' : '清空重来')
            .fontSize(13)
            .fontWeight(FontWeight.Bold)
            .fontColor('#0B1020')
            .backgroundColor('#FDE047')
            .height(42)
            .layoutWeight(1)
            .borderRadius(13)
            .onClick(() => {
              this.loadAll();
            })
          Button('换一枚试跑')
            .fontSize(13)
            .fontWeight(FontWeight.Bold)
            .fontColor('#C7D2FE')
            .backgroundColor('#1E293B')
            .height(42)
            .layoutWeight(1)
            .borderRadius(13)
            .onClick(() => {
              this.nextSkill();
            })
        }
        .width('100%')

        Text(this.log)
          .fontSize(9)
          .fontColor('#A5B4FC')
          .width('100%')
          .textAlign(TextAlign.Center)
          .padding({ left: 10, right: 10, top: 8, bottom: 8 })
          .backgroundColor('#111A2E')
          .borderRadius(12)

        Text('SkillCrate · HarmonyOS 7 · API 20 · Skills 装箱与路由均为离线模拟')
          .fontSize(8)
          .fontColor('#475569')
          .width('100%')
          .textAlign(TextAlign.Center)
      }
      .width('100%')
      .padding({ left: 14, right: 14, top: 14, bottom: 22 })
      .backgroundColor('#0A0F1C')
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#0A0F1C')
  }
}