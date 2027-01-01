# 通用设计语言规范（Warm Ink & Signal System）

> 本规范提炼自 Showpane 的视觉与交互体系，已剥离具体业务与单一框架依赖，适用于 **iOS / macOS / Android / Web / Desktop** 各类 App。
> **给 AI 的用法**：先读取顶部「项目覆盖卡」，再用下文所有 Token、间距、组件、动效与交互规则生成界面。凡覆盖卡未改写的条目，一律遵循本规范默认值。

---

## 0. 项目覆盖卡（新项目只改这里）

复制文档到新项目后，只需填写以下变量，其余保持不变：

```yaml
app_name: "你的产品名"
category: "工具效率 | 内容阅读 | AI工作台 | 数据面板 | 生活消费" # 见 §10 适配表
platform: "iOS (SwiftUI) | Web (React/Tailwind) | Flutter | React Native | Desktop"
density: "comfortable" # compact | comfortable | airy
accent_preset: "signal-lime" # 可选见 §2.2，或自定义 hex
accent_primary: "#E8F034" # 主强调色
accent_pressed: "#D4DC1E" # 按压态
accent_wash: "#F5F7DB" # 浅底色（深色模式下调低明度）
accent_on: "#0E0E10" # 强调色上的文字/图标色（须满足 WCAG AA ≥ 4.5:1）
display_font: "Outfit" # 唯一展示字体；无特殊需求可用系统粗体或任意几何无衬线
default_theme: "system" # system | light | dark
```

---

## 1. 设计气质（Design Ethos）

1. **暖白底 + 墨色骨架 + 单一信号强调色**：画布用暖灰/暖白而非冷白蓝灰，文字与次级控件用近黑墨色建立秩序；强调色只作为**关键行动与活跃状态的信号**，不是页面装饰。
2. **靠底色分层次，不靠厚重阴影**：优先用 3–4 档相近明度的暖中性色区分画布、卡片与选项行，分割线极淡（墨色 8%），阴影克制到近乎隐形。
3. **平台原生优先**：导航栏、底部弹窗（Sheet）、系统提示框、开关、选择器优先采用目标平台的原生组件与手势，不为了“炫技”重写系统级容器。
4. **每屏一个主操作**：每个视图只允许一个视觉最高权重的行动点（Primary CTA），其余操作降级为次级或文本按钮。
5. **诚实与克制**：反馈有物理弹性但不拖沓，动效服务于空间因果；不滥用红点、弹窗与震动。

---

## 2. 色彩系统（Semantic Color Tokens）

所有界面只能引用语义 Token，禁止在组件里硬编码孤立色值。

### 2.1 中性色与功能色（默认全品类通用）

| Token | Light | Dark | 用途 |
| --- | --- | --- | --- |
| `bg.canvas` | `#FFFFFF` | `#0B0B0C` | 页面主画布、悬浮白卡片 |
| `bg.warm` | `#F4F3F0` | `#1C1C1E` | 暖底页面、分组底、展开 Sheet 内的卡片 |
| `bg.surface` | `#F4F2ED` | `#1C1C1E` | 选项行、功能卡片、输入框底 |
| `bg.surfaceElevated` | `#EDECE8` | `#2C2C2E` | 次级表面、标签底、悬浮态 |
| `text.primary` | `#0E0E10` | `#F5F5F7` | 标题、主正文、强视觉元素 |
| `text.secondary` | `#5C5C63` | `#B5B5BC` | 辅助说明、副标题、次级图标 |
| `text.tertiary` | `#8E8E95` | `#9C9CA6` | 占位符、禁用文案、时间戳 |
| `border.subtle` | `rgba(14,14,16,0.08)` | `rgba(245,245,247,0.10)` | 分割线、极淡描边 |
| `ink.fill` | `#0E0E10` | `#3A3A3C` | 次级实心按钮、徽标、深色圆片 |
| `ink.fillPressed` | `#5C5C63` | `#48484A` | `ink.fill` 按压态 |
| `status.success` | `#1FA64A` | `#30D158` | 成功状态 |
| `status.warning` | `#D98200` | `#FF9F0A` | 警告、需注意 |
| `status.danger` | `#C7362F` | `#FF453A` | 删除、停止、断开、错误 |
| `status.dangerWash` | `rgba(199,54,47,0.10)` | `rgba(255,69,58,0.16)` | 危险按钮浅底、错误横幅底 |
| `surface.night` | `#0B0B0C` | `#0B0B0C` | 沉浸模式（播放器/预览/无痕），始终深色 |
| `surface.nightElevated` | `#18181A` | `#18181A` | 沉浸模式浮层、Toast 底色 |

### 2.2 强调色（Accent，按产品气质替换）

| Token | 默认（Signal Lime） | 用途 |
| --- | --- | --- |
| `accent.primary` | `#E8F034` | 唯一主按钮、核心活跃状态点、关键 Undo |
| `accent.pressed` | `#D4DC1E` | 主按钮按压态 |
| `accent.wash` | `#F5F7DB` / Dark `#292D12` | 选中浅底、轻量高亮 |
| `accent.on` | `#0E0E10` | 强调色上的文字/图标 |
| `control.tint` | Light `#0E0E10` / Dark `accent.primary` | 原生控件勾选/激活态 |

**跨品类常用 Accent 预设参考**（替换时同步调整 `accent.on` 确保对比度）：
- **效率 / 工具 / 潮酷**：青柠 `#E8F034`（文字 `#0E0E10`）
- **科技 / AI / 协作**：钴蓝 `#2563EB`（文字 `#FFFFFF`）
- **生活 / 消费 / 温暖**：陶土橙 `#E85D2A`（文字 `#FFFFFF`）
- **金融 / 健康 / 稳健**：松绿 `#15803D`（文字 `#FFFFFF`）
- **极简 / 内容 / 阅读**：纯墨 `#0E0E10` / Dark `#F5F5F7`（无彩色强调）

### 2.3 用色铁律
- **面积克制**：强调色在单屏面积占比控制在 5%–10% 以内，只给最核心的行动与活跃状态；次级操作用 `ink.fill` 或透明按钮。
- **深色模式不丢轮廓**：浅色下的黑底按钮在深色模式下切为 `#3A3A3C`，避免融进 `#0B0B0C` 背景。
- **危险不刺眼**：常规危险操作优先用 `status.dangerWash` 浅底 + `status.danger` 文字，仅在不可逆高危确认时使用实心红。

---

## 3. 字体与排版（Typography）

采用 **1 个展示字体 + 系统默认无衬线字体** 策略，兼顾品牌辨识度与跨平台加载速度、多语言清晰度。

| 角色 | 字号 / 字重 | 字距（Tracking） | 行高 | 用途 |
| --- | --- | --- | --- | --- |
| `display` | 32–34 / SemiBold (600) | `-0.02em` | 1.15 | 页面主标题、引导页标题、品牌字标（唯一用 Display 字体） |
| `title` | 22 / SemiBold (600) | `-0.01em` | 1.25 | 卡片大标题、弹窗标题、区块标题 |
| `headline` | 17 / SemiBold (600) | `0` | 1.3 | 按钮文案、列表主标题、分段选中项 |
| `body` | 17 / Regular (400) | `0` | 1.45 | 正文内容（Web 端可微调为 15–16px） |
| `subhead` | 15 / Regular (400) | `0` | 1.4 | 卡片说明、列表副标题、Toast（配 `text.secondary`） |
| `footnote` | 13 / Regular (400) | `0` | 1.35 | 表单提示、条款、辅助元信息 |
| `caption` | 12 / Medium (500) | `+0.02em` | 1.2 | 步骤标签（`STEP 1 OF 3`）、徽标（`PRO` / `BETA`） |

**排版规则**：
- 按钮文字单行不换行；超长标识符（文件名、设备名、地址）采用**中间截断**。
- 金额、倒计时、进度百分比、表格数值一律启用**等宽数字**（`font-variant-numeric: tabular-nums` / `.monospacedDigit()`），防止跳动。
- 支持系统大字号 / 缩放：窄屏或大字号下横排卖点自动转竖排，允许纵向滚动，不截断关键文案。

---

## 4. 间距、尺寸与圆角（Layout & Geometry）

### 4.1 间距阶梯（4 的倍数）
`4 · 8 · 12 · 16 · 20 · 24 · 32 · 48`
- 移动端页面左右边距：`20`（桌面端 `24–32`）
- 卡片内边距：`16`（大卡片 `20`）
- 区块/设置分组间距：`24`
- 按钮图标与文字间距：`8`

### 4.2 关键控件尺寸
- 主行动按钮：高度 `52`（桌面端可 `44–48`），胶囊形；图标 `20`
- 最小可点击热区：`44 × 44`（视觉小图标须向外扩热区）
- 悬浮 Toast：高度 `46`，胶囊形

### 4.3 圆角阶梯（大圆角、柔和友好）

| Token | 数值 | 场景 |
| --- | --- | --- |
| `radius.full` | `9999` / Capsule | 按钮、Toast、分段控制器、徽标、搜索框 |
| `radius.card` | `20` | 标准卡片、选项行、输入框（最常用） |
| `radius.icon` | `16` | 行内图标底块、小模块 |
| `radius.media` | `12` | 缩略图、内嵌图片 |
| `radius.stage` | `24–28` | 大 Hero 卡片、视觉展示舞台 |
| `radius.sheet` | `32` | 底部弹窗容器 |

> **同心圆角原则**：嵌套圆角满足 `外圆角 ≈ 内圆角 + 内边距`（例如外卡 `20` + 内边距 `4–8` → 内块 `12–16`），避免视觉夹角不齐。

### 4.4 响应式列宽（按容器宽度，不按设备型号）
- 阅读 / 设置 / 引导页最大宽度：`640px`（居中）
- 主内容 / 卡片网格最大宽度：`820px`（宽屏工作台可放宽至 `1120–1280px`）
- 模态弹窗 / 表单卡片最大宽度：`540px`

---

## 5. 材质与层次（Elevation & Surfaces）

1. **三层底色法**：页面底用 `bg.warm`（或 `bg.canvas`），卡片用 `bg.canvas`（或 `bg.surface`），行内图标底块再反衬一层；两层之间不叠加粗边框。
2. **浮层 Toast**：`surface.nightElevated` 72–80% 透明度 + 背景模糊（`backdrop-filter: blur(16px)` / `ultraThinMaterial`）+ 1px `rgba(255,255,255,0.14)` 描边，白色文字，必要时右侧带 `accent.primary` 文字动作（如 Undo）。
3. **阴影白名单**：仅用于「分段控制器选中滑块」「悬浮操作条」「被拖拽的元素」。参数保持大模糊、极低透明度（如 `0 4px 16px rgba(14,14,16,0.08)`）。
4. **半透明玻璃**：仅在平台原生支持的导航条、悬浮圆形工具按钮上使用，不给正文大卡片套毛玻璃以免降低可读性。

---

## 6. 核心组件规范（Core Components）

| 组件 | 视觉与状态要点 |
| --- | --- |
| **Button** | 5 种变体：`primary`（`accent.primary` 底 + `accent.on` 字）、`secondary`（`ink.fill` 底 + 白字）、`tertiary`（透明底 + `text.primary` 字）、`destructive`（`status.dangerWash` 底 + `status.danger` 字）、`destructiveDark`（深色背景下的红字半透明底）。按压缩放 `0.97`（120ms），禁用 `40%` 透明度。 |
| **ChoiceRow（选项行）** | `bg.surface` 底、圆角 `20`、内边距 `14–16`；左侧 `bg.canvas` 圆角 `16` 图标块 + 中间 `headline`/`subhead` 双行文字 + 右侧披露箭头或状态。 |
| **Segmented（分段切换）** | 轨道 `rgba(14,14,16,0.07)`（深色白 10%）、内边距 `3`、胶囊形；选中块为 `bg.canvas` 胶囊 + 轻微投影 + `headline` 字重。 |
| **StatusDot（状态点）** | 直径 `8`，使用 `accent.primary` 或语义状态色；活跃时可配缓慢呼吸光晕，**每屏最多一个**活跃脉冲点。 |
| **NoticeCard（空态/错误卡）** | `bg.surface` 底、圆角 `20`，包含 `title/headline` + 1–2 行 `subhead` 说明 + 最多 1 个恢复动作按钮。 |
| **StepIndicator（步骤条）** | 引导/向导流程控制在 3 步以内，配 `caption` 级文字进度（如 `STEP 1 OF 3`）。 |
| **Toast** | 底部安全区上方悬浮，最多显示 1 条，2.5–4s 自动消失；带 Undo 时延长至 4–5s。 |

---

## 7. 动效与触感（Motion & Haptics）

### 7.1 动效曲线（物理弹簧 + Web 等效）

| 语义 | 原生弹簧（duration, bounce/damping） | CSS 等效参考 | 场景 |
| --- | --- | --- | --- |
| `press` | easeOut `120ms`（scale `0.97`） | `120ms cubic-bezier(0.2, 0, 0, 1)` | 按钮/卡片按压 |
| `snappy` | `spring(0.25s, damping: 0.90)` | `220ms cubic-bezier(0.22, 1, 0.36, 1)` | 选项切换、Segmented、开关 |
| `settle` | `spring(0.35s, damping: 0.86)` | `320ms cubic-bezier(0.16, 1, 0.3, 1)` | 面板展开、连接/提交落定 |
| `drop` | `spring(0.32s, damping: 0.82)` | `300ms cubic-bezier(0.34, 1.25, 0.64, 1)` | 拖拽放下、轻弹反馈 |
| `entrance` | `spring(0.50s, damping: 0.78)` | `400ms cubic-bezier(0.16, 1, 0.3, 1)` | 首次进场，元素上移 8–24px，错峰 30–60ms，总时长 ≤ 450ms |
| `pulse` | 2.4s 循环，缩放 `1.0 → 1.6`，透明度 `0.35 → 0` | `2.4s ease-out infinite` | 单个活跃 `StatusDot` |
| **Reduced Motion** | 全局退化为 `200ms` 交叉淡入淡出，取消位移与缩放 | `@media (prefers-reduced-motion: reduce)` | 强制遵循系统无障碍设置 |

### 7.2 触感反馈（移动端适用）
- **只确认“结果”或“物理手感”**：普通页面跳转、点按不震动；一次操作最多触发一次触感。
- **结果类必须等真实回执**：成功（Success）、可恢复失败（Warning）、输入校验错误（Error）在真实结果返回并与视觉关键帧同步时触发。
- **离散选择**（刻度、分段切换）用轻选震动（Selection）；**长按拾起**用中等冲击（Medium）；可撤销 Toast 用轻冲击（Light）。
- **克制边界**：命中限额/付费拦截不震；Reduce Motion 开启时可保留触感。

---

## 8. 交互底线（Interaction Guardrails）

1. **一屏一主责**：首屏与每个子页面都有明确的主行动，不把多个等权重的彩色按钮并排堆在一起。
2. **状态诚实**：异步操作先展示明确进行态，收到真实回执后再切换到完成态；失败不扣用户进度或额度。
3. **异常不推销**：网络失败、空数据、重连、权限被拒时，只给排查或重试路径，绝不顺带弹出付费墙、评分框或推广。
4. **破坏性操作可挽回**：删除、清空、断开等操作要么提供 Toast Undo，要么二次确认。
5. **引导不绑架**：新功能介绍只出现一次且可跳过，不在介绍页强索系统权限。

---

## 9. 跨品类适配矩阵（按 App 类型微调）

保留全部色彩结构、字体层级和交互原则，仅调整以下 4 项参数：

| App 类型 | 信息密度 | 卡片圆角 | Accent 建议 | 布局补充 |
| --- | --- | --- | --- | --- |
| **工具 / 效率（默认）** | Comfortable | `20` | 高辨识信号色（青柠/亮蓝/橙） | 强调单主按钮、清晰步骤与即时结果回执 |
| **内容 / 阅读 / 社区** | Airy | `16–20` | 极克制或纯墨色 | 正文行高提升至 `1.6–1.75`，减少卡片框线，让内容本身成为主角 |
| **AI 对话 / 工作台** | Comfortable | `16–20` | 钴蓝 / 信号青柠 / 纯墨 | 底部悬浮胶囊输入框，流式生成配克制状态点，弱化非必要外框 |
| **数据面板 / 金融 / SaaS** | Compact | `12–16` | 稳健蓝 / 松绿 | 桌面端允许 `1280px` 宽栏，强化 `tabular-nums` 与语义状态色（涨跌/告警） |

---

## 10. 给 AI 的跨平台落地映射

### Web（CSS Variables）
```css
:root {
  --bg-canvas: #ffffff;
  --bg-warm: #f4f3f0;
  --bg-surface: #f4f2ed;
  --text-primary: #0e0e10;
  --text-secondary: #5c5c63;
  --border-subtle: rgba(14, 14, 16, 0.08);
  --ink-fill: #0e0e10;
  --accent-primary: #e8f034; /* 按覆盖卡替换 */
  --accent-on: #0e0e10;
  --radius-card: 20px;
  --radius-full: 9999px;
}
```

### SwiftUI
```swift
// 页面骨架
ScrollView { content.padding(.horizontal, 20) }
    .background(Color.bgCanvas)
    .frame(maxWidth: 640) // 阅读/设置列宽

// 卡片
VStack(alignment: .leading, spacing: 12) { /* ... */ }
    .padding(16)
    .background(Color.bgSurface, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
```

### Flutter
```dart
// 卡片容器
Container(
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: AppColors.bgSurface,
    borderRadius: BorderRadius.circular(20),
  ),
  child: child,
)
```
