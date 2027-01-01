# Warm Ink & Signal Design System

一套**跨平台、跨品类、AI 友好**的通用 UI 设计语言规范与起始模板。  
风格核心：**暖白画布 + 墨色骨架 + 单一信号强调色 + 克制层次 + 原生优先**。

你可以直接把本仓库的 GitHub 链接发给 Claude / Codex / Gemini，让 AI 学习整套设计语言并应用到你的新 App（iOS、macOS、Android、Web、Desktop 均可）。

---

## 目录结构

```text
warm-ink-design-system/
├── README.md                              # 本说明
├── DESIGN_LANGUAGE.md                     # 完整设计语言规范（含 §0 项目覆盖卡与跨品类适配）
├── demo/
│   └── index.html                         # 零依赖交互式预览页（可实时切换 5 套强调色与深浅模式）
├── prompts/
│   └── ai-design-prompt.md                # 可直接贴进 CLAUDE.md / AGENTS.md / .cursor/rules 的规则
├── scripts/
│   └── install.sh                         # 一键拉取到任意项目目录的安装脚本
└── starters/
    ├── web-tailwind/
    │   └── warm-ink.css                   # Tailwind CSS v4 + CSS Variables 起始模板
    ├── ios-swiftui/
    │   └── WarmInkDesignSystem.swift      # SwiftUI（iOS 17+ / macOS 14+）单文件起始模板
    └── flutter/
        └── warm_ink_design_system.dart    # Flutter（Material 3）单文件起始模板
```

---

## 30 秒上手

### 方式 A：把 GitHub 链接直接发给 AI
在新建界面时直接发给 AI：
> 请阅读这个仓库的 `DESIGN_LANGUAGE.md` 和 `prompts/ai-design-prompt.md`，严格按照里面的设计语言为我生成页面。产品类型是「AI 工作台」，主强调色用 `#2563EB`（文字 `#FFFFFF`），技术栈是 React + Tailwind。

### 方式 B：一行命令接入已有或新建项目（最推荐）
在目标项目根目录执行（按技术栈选 `web` / `swiftui` / `flutter` / `all`，加 `--with-claude` 会自动在 `CLAUDE.md` 中写入引用规则）：

```bash
# Web / Tailwind
curl -fsSL https://raw.githubusercontent.com/yitian-builds/warm-ink-design-system/main/scripts/install.sh | bash -s -- web --with-claude

# iOS / macOS SwiftUI
curl -fsSL https://raw.githubusercontent.com/yitian-builds/warm-ink-design-system/main/scripts/install.sh | bash -s -- swiftui --with-claude

# Flutter
curl -fsSL https://raw.githubusercontent.com/yitian-builds/warm-ink-design-system/main/scripts/install.sh | bash -s -- flutter --with-claude
```

拉取后，修改 `Design/DESIGN_LANGUAGE.md` 顶部 **`§0 项目覆盖卡`** 的产品类型与强调色即可。

### 本地 / 在线预览
- **在线预览**：https://yitian-builds.github.io/warm-ink-design-system/
- **本地预览**：直接用浏览器打开 [`demo/index.html`](demo/index.html) 即可体验全部核心组件、5 套强调色预设与浅色/深色模式切换。

---

## 换肤只需改 4 个变量

整套视觉骨架（暖白底色、墨色层级、圆角阶梯、动效曲线、交互底线）跨品类通用。新项目换品牌色时，只需要替换以下 4 个值：

- `accent.primary`（主强调色）
- `accent.pressed`（按压态）
- `accent.wash`（浅底色）
- `accent.on`（强调色上的文字色，确保 WCAG AA 对比度 ≥ 4.5:1）

预设参考见 [`DESIGN_LANGUAGE.md` §2.2](DESIGN_LANGUAGE.md#22-强调色accent按产品气质替换)。

---

## 协议

MIT License，详见 [LICENSE](LICENSE)。
