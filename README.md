# 鸿蒙 AI 对话机器人

我用 ArkTS 写的鸿蒙聊天应用：底部两个页签，首页是轮播图加功能入口，聊天页输入问题，机器人异步调用 AI 接口自动回复。

## 怎么运行

1. 用 DevEco Studio 打开这个文件夹。
2. 把 `entry/src/main/ets/model/ChatService.ets` 里的 `API_KEY` 换成你自己的 DeepSeek API 密钥。
3. 连接模拟器或真机，点运行。

## 功能

- 首页：Swiper 轮播卡片自动轮换，Grid 网格放四个功能入口，点「开始聊天」跳到聊天页
- 聊天页：消息气泡区分左右（我发的在右、机器人回的在左），等待回复时显示「机器人思考中…」
- 异步调用：`askAI` 用 async/await 等接口返回，拿到回复再更新列表，界面不会卡住
- 异常处理：状态码不对或断网时，气泡里会给出能看懂的提示

## 代码结构

- `entry/src/main/ets/pages/Index.ets`：主页面，Tabs 组织首页和聊天页
- `entry/src/main/ets/model/ChatService.ets`：调用 AI 接口的地方，请求、解析、异常处理都在这里
- `entry/src/main/ets/entryability/EntryAbility.ets`：应用入口，加载主页面
