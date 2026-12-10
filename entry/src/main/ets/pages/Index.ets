// Index.ets —— 主页面：底部 Tabs 两个页签
// 首页：Swiper 轮播图 + Grid 功能入口
// 聊天页：输入问题，await AI 回复后显示到对话列表

import { askAI } from '../model/ChatService';

interface ChatItem {
  role: string;    // 'user' 是我发的，'ai' 是机器人回的
  content: string;
}

@Entry
@Component
struct Index {
  @State currentTab: number = 0;
  @State inputText: string = '';
  @State chatList: ChatItem[] = [
    { role: 'ai', content: '你好，我是聊天机器人，有什么想聊的？' },
  ];
  @State waiting: boolean = false;

  // 发消息：先把我的话放进列表，再 await AI 的回复
  async sendMessage() {
    const question = this.inputText.trim();
    if (question.length === 0 || this.waiting) {
      return;
    }
    this.chatList.push({ role: 'user', content: question });
    this.inputText = '';
    this.waiting = true;
    const answer = await askAI(question);
    this.chatList.push({ role: 'ai', content: answer });
    this.waiting = false;
  }

  @Builder
  homePage() {
    Column() {
      // 轮播图：三张卡片自动轮换
      Swiper() {
        ForEach(['🤖 AI 聊天', '💬 智能问答', '✨ 随时陪聊'], (text: string) => {
          Text(text)
            .fontSize(28)
            .fontWeight(FontWeight.Bold)
            .fontColor(Color.White)
            .width('100%')
            .height(160)
            .textAlign(TextAlign.Center)
            .backgroundColor('#5B8DEF')
            .borderRadius(12)
        })
      }
      .autoPlay(true)
      .interval(3000)
      .width('100%')
      .height(160)

      Text('功能入口')
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .margin({ top: 20, bottom: 10 })

      // Grid 网格：四个入口，点「开始聊天」跳到聊天页
      Grid() {
        GridItem() {
          Column() {
            Text('💬').fontSize(30)
            Text('开始聊天').fontSize(14)
          }
          .onClick(() => { this.currentTab = 1; })
        }
        GridItem() {
          Column() {
            Text('📖').fontSize(30)
            Text('使用说明').fontSize(14)
          }
        }
        GridItem() {
          Column() {
            Text('⭐').fontSize(30)
            Text('我的收藏').fontSize(14)
          }
        }
        GridItem() {
          Column() {
            Text('⚙️').fontSize(30)
            Text('设置').fontSize(14)
          }
        }
      }
      .columnsTemplate('1fr 1fr')
      .rowsGap(12)
      .columnsGap(12)
      .height(200)
    }
    .padding(16)
    .width('100%')
    .height('100%')
  }

  @Builder
  chatPage() {
    Column() {
      List() {
        ForEach(this.chatList, (item: ChatItem) => {
          ListItem() {
            Row() {
              if (item.role === 'user') {
                Blank()
              }
              Text(item.content)
                .fontSize(16)
                .padding(10)
                .backgroundColor(item.role === 'user' ? '#5B8DEF' : '#EEEEEE')
                .fontColor(item.role === 'user' ? Color.White : Color.Black)
                .borderRadius(10)
                .constraintSize({ maxWidth: '75%' })
              if (item.role === 'ai') {
                Blank()
              }
            }
            .width('100%')
          }
        })
      }
      .layoutWeight(1)
      .width('100%')

      if (this.waiting) {
        Text('机器人思考中…')
          .fontSize(13)
          .fontColor(Color.Gray)
          .margin({ bottom: 6 })
      }

      Row() {
        TextInput({ placeholder: '输入消息', text: this.inputText })
          .layoutWeight(1)
          .onChange((value: string) => { this.inputText = value; })
          .onSubmit(() => { this.sendMessage(); })
        Button('发送')
          .margin({ left: 8 })
          .onClick(() => { this.sendMessage(); })
      }
      .width('100%')
    }
    .padding(12)
    .width('100%')
    .height('100%')
  }

  build() {
    Tabs({ index: this.currentTab }) {
      TabContent() {
        this.homePage()
      }
      .tabBar('首页')

      TabContent() {
        this.chatPage()
      }
      .tabBar('聊天')
    }
    .onChange((index: number) => { this.currentTab = index; })
    .width('100%')
    .height('100%')
  }
}
