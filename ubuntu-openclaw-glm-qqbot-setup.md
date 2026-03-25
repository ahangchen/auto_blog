# Ubuntu 上配置 OpenClaw + GLM-4.7 + QQ Bot 完整指南

> 本教程将带你一步步在 Ubuntu 系统上搭建属于自己的 AI 助手，集成 OpenClaw、智谱 GLM-4.7 模型和 QQ 机器人！

## 目录

- [前言](#前言)
- [准备工作](#准备工作)
- [安装 Node.js](#安装-nodejs)
- [安装 OpenClaw](#安装-openclaw)
- [配置智谱 AI](#配置智谱-ai)
- [创建 QQ Bot](#创建-qq-bot)
- [安装和配置 QQ Bot 插件](#安装和配置-qq-bot-插件)
- [验证和测试](#验证和测试)
- [常见问题](#常见问题)
- [进阶配置](#进阶配置)
- [总结](#总结)

---

## 前言

OpenClaw 是一个强大的本地 AI 助手框架，支持多平台集成。通过结合智谱 GLM-4.7 模型和 QQ 机器人，你可以：

- 在 QQ 中与 AI 助手对话
- 自动执行系统任务
- 定时检查和提醒
- 通过 Skill 机制扩展功能

**工作原理：**

```
QQ 用户消息
     │
     ▼
┌───────────────────────────────┐
│         QQ Bot 插件            │
│    (QQ Open Platform 连接)     │
└──────────────┬────────────────┘
               │
               ▼
┌───────────────────────────────┐
│       OpenClaw Gateway         │
│       (控制平面)                │
│     ws://127.0.0.1:18789      │
└──────────────┬────────────────┘
               │
               ├─ Pi agent (AI 核心)
               ├─ Z.AI GLM-4.7 模型
               └─ 工具和技能系统
```

---

## 准备工作

### 系统要求

- **操作系统**: Ubuntu 20.04 或更高版本
- **Node.js**: v22 或更高版本
- **内存**: 至少 2GB RAM（推荐 4GB+）
- **磁盘**: 至少 500MB 可用空间

### 必要权限

确保你的用户有 sudo 权限：

```bash
# 检查 Node.js 版本
node --version  # 应该是 v22 或更高

# 检查 npm 版本
npm --version   # 应该是 v10 或更高
```

---

## 安装 Node.js

Ubuntu 默认的 Node.js 版本可能较旧，我们需要安装最新版本。

### 方法一：使用 NodeSource（推荐）

```bash
# 下载并运行 NodeSource 安装脚本
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -

# 安装 Node.js
sudo apt-get install -y nodejs

# 验证安装
node --version
npm --version
```

### 方法二：使用 nvm

```bash
# 安装 nvm
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash

# 重新加载 shell 配置
source ~/.bashrc

# 安装 Node.js v22
nvm install 22
nvm use 22
nvm alias default 22
```

---

## 安装 OpenClaw

### 使用安装脚本安装

```bash
# 下载并运行安装脚本
curl -fsSL https://openclaw.ai/install.sh | bash
```

### 手动安装（备选方案）

```bash
# 使用 npm 全局安装
npm install -g openclaw@latest

# 或使用 pnpm（推荐）
pnpm add -g openclaw@latest
pnpm approve-builds -g
```

---

## 配置智谱 AI

### 步骤 1：获取 API Key

1. 访问 [智谱 AI 开放平台](https://z.ai/model-api)
2. 注册或登录账号
3. 进入 [API Keys 管理页面](https://z.ai/manage-apikey/apikey-list)
4. 创建新的 API Key
5. 确保订阅了 [GLM Coding Plan](https://z.ai/model-api/glm-coding-plan)

### 步骤 2：启动 OpenClaw 配置向导

```bash
openclaw onboard --install-daemon
```

### 步骤 3：选择配置选项

配置向导会询问以下问题：

1. **I understand this is powerful and inherently risky. Continue?** → 选择 `Yes`
2. **Onboarding mode** → 选择 `Quick Start`
3. **Model/auth provider** → 选择 `Z.AI`
4. **Select coding plan** → 选择 `Coding-Plan-Global`

### 步骤 4：输入 API Key

粘贴刚才创建的 API Key 并按回车。

### 步骤 5：完成基础配置

- 选择需要的频道 - 暂时可以跳过，稍后配置 QQ Bot
- 安装需要的 Skill - 可以根据需要选择
- 完成设置后，选择 `Hatch in TUI (recommended)` 开始与 Bot 交互

---

## 创建 QQ Bot

> 重要：这里使用的是腾讯 QQ 开放平台的官方机器人，需要先注册和创建。

![QQ 开放平台](./images/qq-open-platform.png)

### 步骤 1：注册 QQ 开放平台账号

1. 访问 [腾讯 QQ 开放平台](https://qun.qq.com/) 官方网站
2. 注意：默认不能直接使用个人 QQ 账号登录，需要注册新的 QQ 开放平台账号
3. 初始注册后，按照平台指引设置超级管理员
4. 使用手机 QQ 扫描二维码完成验证
5. 填写主体信息（以"个人"为例）：姓名、身份证号、手机号和验证码
6. 使用手机 QQ 扫码进行人脸识别
7. 等待审核通过后，即可登录 QQ 开放平台

### 步骤 2：创建 QQ Bot

在 QQ 开放平台的 QQ Bot 页面，创建一个新的机器人：

![创建 QQ Bot](./images/create-qq-bot.png)

### 步骤 3：获取 AppID 和 AppSecret

在 QQ Bot 管理页面，获取当前机器人的 **AppID** 和 **AppSecret**：

![获取凭证](./images/get-appid-secret.png)

> 注意：出于安全原因，QQ Bot 的 AppSecret 不会明文存储，首次查看或遗忘需要重新生成。请复制并妥善保存。

### 步骤 4：配置沙盒环境

在 QQ Bot 的「开发管理」页面，「沙盒配置」区域设置私聊：

1. 选择「在消息列表中配置」
2. 添加测试成员，然后使用该成员的 QQ 扫码添加机器人

> 注意：此时添加机器人到 QQ 后，还无法正常与它对话。会收到「机器人去火星了，请稍后再试」的提示。这是因为 QQ Bot 还没有与 OpenClaw 应用连接。

---

## 安装和配置 QQ Bot 插件

### 步骤 1：安装 QQ Bot 插件

```bash
# 通过 OpenClaw 插件命令安装
openclaw plugins install @sliverp/qqbot@latest
```

或从源码安装：

```bash
git clone https://github.com/sliverp/qqbot.git && cd qqbot
openclaw plugins install .
```

### 步骤 2：配置 QQ Bot 频道

**方法一：通过向导配置（推荐）**

```bash
openclaw channels add --channel qqbot --token "AppID:AppSecret"
```

例如，如果你的 AppID 是 `123456`，AppSecret 是 `abcdef`，则：

```bash
openclaw channels add --channel qqbot --token "123456:abcdef"
```

**方法二：通过配置文件配置**

编辑 `~/.openclaw/openclaw.json`：

```json
{
  "channels": {
    "qqbot": {
      "enabled": true,
      "appId": "你的AppID",
      "clientSecret": "你的AppSecret"
    }
  }
}
```

### 步骤 3：启动 Gateway

```bash
# 启动 Gateway
openclaw gateway --port 18789 --verbose

# 或者如果已安装为守护进程
openclaw gateway restart
```

---

## 验证和测试

### 步骤 1：检查系统状态

```bash
# 检查 OpenClaw 状态
openclaw status

# 检查配置
openclaw doctor
```

### 步骤 2：测试 QQ Bot

使用之前在沙盒配置中添加的 QQ 账号向机器人发送消息：

![QQ Bot 测试](./images/qqbot-test.png)

如果一切正常，机器人应该能够正常回复你的消息了！

### 步骤 3：访问 Web UI（可选）

```bash
openclaw dashboard
```

终端会显示 Web UI 的访问链接，点击即可打开管理界面。

---

## 常见问题

### 问题 1：Node.js 版本不兼容

```bash
# 检查当前版本
node --version

# 如果低于 v22，使用 nvm 升级
nvm install 22
nvm use 22
```

### 问题 2：API Key 认证失败

1. 检查 API Key 是否正确复制
2. 确认已订阅 GLM Coding Plan
3. 检查 API Key 是否有足够的余额

### 问题 3：QQ Bot 无法回复

1. 确认已正确配置 AppID 和 AppSecret
2. 检查 OpenClaw Gateway 是否正在运行
3. 确认已在沙盒配置中添加测试账号
4. 查看 Gateway 日志排查具体错误：`openclaw gateway logs --follow`

### 问题 4：模型响应缓慢

配置模型降级（在 `~/.openclaw/openclaw.json` 中）：

```json
{
  "agents": {
    "defaults": {
      "model": {
        "primary": "zai/glm-4.7",
        "fallbacks": ["zai/glm-4.7-flash"]
      }
    }
  }
}
```

---

## 进阶配置

### 使用 ClawHub 安装 Skills

```bash
# 安装 ClawHub
npm i -g clawhub

# 搜索 Skills
clawhub search "postgres backups"

# 安装 Skill
clawhub install my-skill-pack
```

### 升级 QQ Bot 插件

```bash
# 使用 OpenClaw/npm 升级
openclaw plugins upgrade @sliverp/qqbot@latest
```

---

## 总结

通过本教程，你已经成功在 Ubuntu 上搭建了完整的 OpenClaw + GLM-4.7 + QQ Bot 系统！

### 你现在可以：

- 在 QQ 中与 AI 助手对话
- 使用 GLM-4.7 的强大能力
- 通过扩展 Skills 添加更多功能
- 配置定时任务和提醒

### 资源链接

- **OpenClaw 官网**: https://openclaw.ai/
- **OpenClaw 文档**: https://docs.openclaw.ai/
- **OpenClaw GitHub**: https://github.com/openclaw/openclaw
- **智谱 AI 开发者文档**: https://docs.z.ai/
- **QQ Bot 插件**: https://github.com/sliverp/qqbot
- **QQ 开放平台**: https://qun.qq.com/

---

**作者**: Auto Blog | **发布日期**: 2026-02-20 | **版本**: 2.0.0
