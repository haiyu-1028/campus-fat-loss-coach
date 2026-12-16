# 大学生减脂教练 · Campus Fat-Loss Coach

一个面向**在校大学生**的减脂技能。不算玄学，只算数字：你的 TDEE、食堂这盘菜的热量区间、今天还剩多少额度、蛋白还差几克。

默认你住宿舍、吃食堂、办不起健身卡、周三课最多。

<p>
  <img src="demo/小红书-01.png" width="270" alt="封面">
  <img src="demo/小红书-02.png" width="270" alt="它是什么">
  <br>
  <img src="demo/小红书-03.png" width="216" alt="算目标">
  <img src="demo/小红书-04.png" width="216" alt="认菜单">
  <img src="demo/小红书-05.png" width="216" alt="记账">
  <img src="demo/小红书-06.png" width="216" alt="运动">
  <img src="demo/小红书-07.png" width="216" alt="周复盘">
</p>

---

## 它能做什么

| 能力 | 输入 | 输出 |
|---|---|---|
| 画像与安全筛查 | 性别、年龄、身高、体重、步数、作息、健康史 | BMR / TDEE / 每日热量区间 / 蛋白目标 / 4周预期 |
| 食堂菜单识别 | 一张菜单或窗口照片，或文字菜名 | 菜名、份量假设、热量区间、蛋白估值、红黄绿灯、2–3 套搭配 |
| 当日饮食账本 | "中午黄焖鸡加米饭" 这样一句话 | 累计摄入区间、剩余额度、蛋白缺口、下一餐建议 |
| 碎片化运动 | 宿舍 / 操场 / 考试周 | 15 分钟循环、30 分钟方案、降级版 |
| 周复盘 | 体重、腰围、执行度 | 是否调整热量或步数，平台期怎么处理 |

内置约 10 大类菜品的热量区间库（主食饭类、烧腊、粉面米线、卤味炖菜、汉堡炸鸡、麻辣烫称重、家常炒菜、轻食沙拉、汤粥早餐、饮品甜品），查不到的菜按「归类 → 判做法 → 判主料 → 套份量」插值估算。

---

## 三条规矩

这是它和普通"少吃多动"建议的区别：

1. **只给区间，不给点值。** 食堂油盐差异极大，任何声称"这碗正好 620 kcal"的都是在骗人。
2. **不把你推到安全线以下。** 女性每日不低于 1200 kcal，男性不低于 1500 kcal，低于这个数不再提供减脂方案。
3. **该看医生时立刻停。** BMI < 18.5、月经紊乱、持续头晕乏力、暴食催吐、运动时胸痛晕厥、连续三天摄入低于下限 —— 直接建议去校医院 / 营养科 / 心理中心，而不是继续教你算热量。

减重速度上限是 **每周 0.3–0.7 kg**。更快不是本事，是拿肌肉换数字。

---

## 安装

### 方式一：不会命令行（推荐给大多数人）

1. 打开 [`SKILL.md`](SKILL.md)，点右上角 `Raw`，全选复制
2. 在豆包里说：「用这个文件内容创建一个技能」，然后粘贴
3. 技能名填「大学生减脂教练」

不需要装环境，也不需要 git。

### 方式二：命令行（macOS 已实测）

```bash
git clone https://github.com/haiyu-1028/campus-fat-loss-coach.git
cd campus-fat-loss-coach
chmod +x install.sh && ./install.sh
```

`install.sh` 实际只做一件事：把 `SKILL.md`、`SKILL-EN.md` 复制到本地技能目录 `~/Doubao/skills/campus-fat-loss-coach/`。

也可以手动拷贝：

```bash
mkdir -p ~/Doubao/skills/campus-fat-loss-coach
cp SKILL.md SKILL-EN.md ~/Doubao/skills/campus-fat-loss-coach/
```

装好后重开一个对话，选中「大学生减脂教练」技能即可。

### Windows

**路径未实测**，请先在你的客户端里确认本地技能目录的位置（一般在设置 → 技能 / 扩展里能看到"技能目录"一项），再把两个 `.md` 放进 `<技能目录>/campus-fat-loss-coach/`。

`install.sh` 仅适用于 macOS / Linux，不要直接在 Windows 上跑。

### 方式三：手机（不需要装任何东西）

手机上读不到本地技能目录，所以走「粘进指令」这条路。有两个版本，按需要选：

| 版本 | 文件 | 篇幅 | 内容 |
|---|---|---|---|
| 全量版 | [`mobile/SKILL-full.md`](mobile/SKILL-full.md) | 约 4600 字符 | 与 SKILL.md 一致，含完整菜品库、运动方案、安全阀；表格已压成单行 |
| 精简版 | [`mobile/SKILL-mobile.md`](mobile/SKILL-mobile.md) | 约 840 字符 | 只保留算目标、认菜单、记账、周复盘 |

步骤：
1. 打开对应文件，复制「---」以下的正文；
2. 手机豆包新建自己的智能体，粘进「人设与指令」，保存；
3. 以后打开这个智能体，拍菜单、报餐次都能用。

先试全量版。如果输入框有字数限制、粘贴被截断，就退回精简版；日常只用来记账和认菜单的话，精简版够用。

---

## 快速开始

装好后直接说这几句，就能看出它是不是你要的：

```
男，20岁，185cm，91kg，日均7000步，周六骑一下午车
```
→ 会给你 TDEE、热量区间、蛋白线、4周预期

```
[发一张食堂菜单照片]
```
→ 会给菜名、热量区间、红黄绿灯、搭配建议；看不清会要求你用文字补录，不会硬猜

```
中午吃了清汤牛肉米线加一个煎蛋
```
→ 会累加今天的账，报剩余额度和蛋白缺口

更多实拍对话见 [`examples/`](examples/)。

---

## 目录结构

```
campus-fat-loss-coach/
├── SKILL.md              # 主技能文件（中文）
├── SKILL-EN.md           # 英文版
├── README.md             # 本文件
├── UPLOAD.md             # 上传到 GitHub 的步骤
├── LICENSE               # CC BY-NC 4.0 + 附加条款
├── install.sh            # macOS / Linux 安装脚本
├── mobile/
│   ├── SKILL-full.md     # 全量版指令（约 4600 字符，含完整菜品库）
│   └── SKILL-mobile.md   # 精简版指令（约 840 字符）
├── examples/
│   ├── 食堂菜单识别示例.md
│   └── 一日账本示例.md
└── demo/
    ├── 小红书-01.png ~ 07.png   # 展示图（1080×1440）
    ├── 01.html ~ 07.html        # 渲染源，改数字后可重新出图
    └── style.css
```

重新出图的命令：

```bash
cd demo
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  --headless=new --hide-scrollbars --force-device-scale-factor=2 \
  --window-size=1080,1440 --screenshot=raw-01.png "file://$PWD/01.html"
sips --resampleWidth 1080 raw-01.png --out 小红书-01.png
```

---

## 边界与免责

- 本技能**不诊断疾病、不开药、不替代医生或营养师**。
- 所有热量数值均为**按常规份量的估算区间**，不是精确测量值，不构成营养处方。
- 不鼓励极端节食、催吐、泻药、减肥药或过量有氧。
- 孕哺期、进食障碍史、严重慢病、胸痛晕厥者不适用，请就医。
- 使用者需自行对自身健康状况负责。

---

## 许可证

[CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/deed.zh) + 附加条款，详见 [LICENSE](LICENSE)。

可以自由使用、修改、分享，**不可商用**；转载或 fork 时必须保留「边界与免责」章节。

---

## 贡献

欢迎提 Issue 补充你们学校食堂的菜品和价格，特别是这两类：

- 常见但库里没有的菜（带来区间不准）
- 各地食堂的特殊搭配（比如"打饭阿姨手抖系数"）

PR 请只改 `SKILL.md` 里的菜品区间库，并注明依据来源。
