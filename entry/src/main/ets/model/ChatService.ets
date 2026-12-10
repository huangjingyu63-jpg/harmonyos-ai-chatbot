// ChatService.ets —— 负责调用 AI 对话接口
// 核心点：网络请求是异步的，用 async/await 等结果回来再返回，
// 调用方不用写回调，代码读起来和同步代码一样顺。

import http from '@ohos.net.http';

// 用之前把这里换成你自己的 DeepSeek API 密钥
const API_KEY: string = '在这里填你的API密钥';
const API_URL: string = 'https://api.deepseek.com/chat/completions';

// 接口返回的 JSON 结构（只取我们要用的部分）
interface ChatResponse {
  choices: Array<{ message: { content: string } }>;
}

export async function askAI(question: string): Promise<string> {
  const httpRequest = http.createHttp();
  try {
    const response = await httpRequest.request(API_URL, {
      method: http.RequestMethod.POST,
      header: {
        'Content-Type': 'application/json',
        'Authorization': `Bearer ${API_KEY}`,
      },
      extraData: JSON.stringify({
        model: 'deepseek-chat',
        messages: [
          { role: 'system', content: '你是一个友好的中文聊天机器人，回答简短自然。' },
          { role: 'user', content: question },
        ],
        stream: false,
      }),
      connectTimeout: 10000,
      readTimeout: 30000,
    });
    if (response.responseCode === 200) {
      const data: ChatResponse = JSON.parse(response.result as string) as ChatResponse;
      return data.choices[0].message.content;
    }
    return `请求失败，状态码 ${response.responseCode}，检查一下密钥对不对`;
  } catch (err) {
    return '网络出错了，检查一下网络再试';
  } finally {
    httpRequest.destroy();
  }
}
