# 插图说明

本文档说明博客文章中需要的各个截图应该包含什么内容。

## 📸 截图指南

### 1. cover.png - 封面图
**建议内容**：
- 标题：Ubuntu 上配置 OpenClaw + GLM-4.7 + QQ Bot
- 副标题：打造你的个人 AI 助手
- 背景图：Ubuntu Logo + OpenClaw Logo + QQ Logo
- 设计风格：现代、科技感

**制作建议**：使用 Canva、Photoshop 或 Figma 制作

---

### 2. architecture.png - 系统架构图
**应该展示**：
```
用户终端/QQ
    ↓
QQ Bot
    ↓
OpenClaw Gateway
    ↓
智谱 AI GLM-4.7 API
```

**包含元素**：
- 用户与 QQ Bot 的交互箭头
- OpenClaw Gateway 的处理流程
- API 调用的双向箭头
- 数据存储（可选）

**制作建议**：使用 draw.io、Mermaid 或 Lucidchart

---

### 3. system-check.png - 系统检查
**命令**：
```bash
node --version
npm --version
sudo -v
```

**截图内容**：终端窗口显示三个命令的输出结果

---

### 4. nodejs-install.png - Node.js 安装
**命令**：
```bash
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt-get install -y nodejs
```

**截图内容**：完整的安装过程输出

---

### 5. nvm-install.png - nvm 安装
**命令**：
```bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
source ~/.bashrc
nvm install 22
```

**截图内容**：nvm 安装和 Node.js 安装的输出

---

### 6. openclaw-install-script.png - OpenClaw 安装脚本
**命令**：
```bash
curl -fsSL https://openclaw.ai/install.sh | bash
```

**截图内容**：安装脚本的下载和执行过程

---

### 7. openclaw-onboard.png - OpenClaw 配置向导
**命令**：
```bash
openclaw onboard --install-daemon
```

**截图内容**：配置向导启动时的欢迎界面

---

### 8. config-options.png - 配置选项
**应该展示**：
- "I understand this is powerful..." 选项
- "Onboarding mode" 选择
- "Model/auth provider" 选择 "Z.AI"

**截图内容**：配置向导的选项界面

---

### 9. enter-apikey.png - 输入 API Key
**应该展示**：
- 配置向导提示输入 API Key
- 实际的 API Key 输入（可以打码）
- 确认提示

**截图内容**：API Key 输入界面

---

### 10. finish-config.png - 完成配置
**应该展示**：
- "Select channel" 选项
- "Configure skills" 选项
- 完成设置的提示

**截图内容**：配置完成界面

---

### 11. install-qqbot.png - 安装 QQ Bot 插件
**命令**：
```bash
openclaw plugins install @openclaw/qqbot
```

**截图内容**：QQ Bot 插件的安装过程

---

### 12. restart-gateway.png - 重启 Gateway
**命令**：
```bash
openclaw gateway restart
```

**截图内容**：Gateway 重启的输出信息

---

### 13. qqbot-config.png - QQ Bot 配置
**命令**：
```bash
openclaw qqbot config
```

**截图内容**：QQ Bot 配置命令的启动界面

---

### 14. qqbot-config-detail.png - QQ Bot 配置详情
**应该展示**：
- 配置文件的 JSON 结构
- uin、password、protocol 等字段
- 保存成功的提示

**截图内容**：填写配置信息后的界面

---

### 15. qqbot-start.png - 启动 QQ Bot
**命令**：
```bash
openclaw qqbot start
```

**截图内容**：QQ Bot 启动成功的日志输出

---

### 16. system-status.png - 系统状态检查
**命令**：
```bash
openclaw status
openclaw doctor
```

**截图内容**：系统状态和健康检查的输出

---

### 17. qqbot-test.png - QQ Bot 测试
**应该展示**：
- QQ 聊天界面
- 向机器人发送消息
- 机器人的回复
- 可以使用手机 QQ 或 PC QQ 截图

**截图内容**：实际的 QQ 对话截图

---

### 18. web-ui.png - Web UI
**应该展示**：
- OpenClaw 的 Web UI 界面
- 仪表板概览
- 会话列表
- 或其他主要功能页面

**截图内容**：浏览器中的 Web UI 界面

---

### 19. model-fallback.png - 模型降级配置
**应该展示**：
- `~/.openclaw/openclaw.json` 文件内容
- model 配置部分
- primary 和 fallbacks 字段

**截图内容**：配置文件编辑器中的配置

---

### 20. clawhub.png - ClawHub 使用
**应该展示**：
- 搜索命令：`clawhub search weather`
- 安装命令：`clawhub install weather`
- 或 ClawHub 网站界面

**截图内容**：ClawHub 的使用过程或网站界面

---

### 21. zai-platform.png - 智谱 AI 平台
**应该展示**：
- 智谱 AI 开放平台首页
- 登录界面
- 或用户控制台

**截图内容**：浏览器中的智谱 AI 平台界面

---

### 22. apikey-create.png - API Key 创建
**应该展示**：
- API Keys 管理页面
- 创建 API Key 的按钮或表单
- 创建成功后的 API Key（可以打码）

**截图内容**：API Key 创建过程的截图

---

### 23. ending.png - 结束图
**建议内容**：
- 感谢使用
- 联系方式或社区链接
- 鼓励性的话语

**制作建议**：与封面图风格一致

---

## 📸 截图技巧

### 终端截图
1. 使用浅色主题，便于阅读
2. 保持窗口大小适中（不要太大）
3. 使用等宽字体（如 Fira Code、JetBrains Mono）
4. 如果需要，可以高亮关键命令或输出

### 网页截图
1. 使用浏览器截图工具或系统截图工具
2. 隐藏浏览器地址栏中的敏感信息
3. 可以打码处理敏感数据（如 API Key）
4. 保持页面清晰可读

### QQ 对话截图
1. 隐私保护：隐藏真实用户信息
2. 可以使用测试账号进行演示
3. 保持对话内容清晰
4. 可以多张截图展示不同的功能

## 🎨 图片编辑建议

- **格式**：推荐 PNG，保持高质量
- **大小**：单个图片不超过 500KB
- **宽度**：建议 800-1200px
- **压缩**：使用 TinyPNG 或类似工具优化
- **标注**：可以添加箭头、圈圈等标注关键元素

## 🚀 快速生成方案

如果你没有实际的环境，可以：

1. **使用虚拟机**：在 VirtualBox 或 VMware 中安装 Ubuntu
2. **使用云服务器**：在阿里云、腾讯云等租用临时服务器
3. **使用 Mock 图片**：使用类似 "Placehold.co" 的占位符服务
4. **手绘示意图**：对于架构图等，可以用手绘方式制作

## 📝 注意事项

- 确保所有截图与文档内容一致
- 敏感信息（API Key、密码等）必须打码
- 保持截图风格统一
- 截图中的文字应该清晰可读
- 建议使用中文界面截图
