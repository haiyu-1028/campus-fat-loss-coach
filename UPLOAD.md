# 上传到 GitHub

三种方式，按你手边的工具选一个。

---

## 方式一：网页上传（不用命令行）

1. 打开 https://github.com/new
2. **Repository name** 填 `campus-fat-loss-coach`
3. 选 **Public**
4. **不要勾** "Add a README file"、"Add .gitignore"、"Choose a license"（勾了后面推代码会冲突）
5. 点 Create repository
6. 进入空仓库页面，点 **uploading an existing file**
7. 把 `campus-fat-loss-coach` 文件夹里的**内容**（不是文件夹本身）拖进去
   - 注意：`.git` 文件夹不要拖，网页上传用不上
   - `demo/` 里只需要 `*.png`、`*.html`、`style.css`
8. Commit message 填 `init: 大学生减脂教练 v1.0`
9. 点 Commit changes

上传后确认这 4 个文件在位：`SKILL.md`、`README.md`、`LICENSE`、`install.sh`。

---

## 方式二：命令行（推荐，后续更新方便）

```bash
cd campus-fat-loss-coach
git remote add origin https://github.com/haiyu-1028/campus-fat-loss-coach.git
git branch -M main
git push -u origin main
```

如果远端仓库建的时候勾了 README，先拉一次再推：

```bash
git pull --rebase origin main
git push -u origin main
```

---

## 方式三：GitHub Desktop

1. 打开 GitHub Desktop → File → Add local repository → 选 `campus-fat-loss-coach`
2. 右上角 **Publish repository**
3. 取消勾选 "Keep this code private"，点 Publish

---

## 上传后做三件事

1. **填仓库简介**：Settings 上方的 Description 里写
   `面向在校大学生的减脂技能：算 TDEE、认食堂菜、记热量账、给宿舍方案`
2. **加 Topics**：`weight-loss`、`nutrition`、`college-students`、`ai-skill`、`chinese`
3. **检查图片显示**：README 顶部的四张预览图如果裂了，说明 `demo/` 没上传完整

---

## 后续更新的固定流程

```bash
# 改完文件后
git add -A
git commit -m "update: 补充 XX 食堂菜品"
git push
```

---

## 几个容易踩的坑

| 现象 | 原因 | 处理 |
|---|---|---|
| push 报 `rejected` | 远端已有提交（建仓时勾了 README） | `git pull --rebase origin main` 后再 push |
| push 报 `src refspec main does not match any` | 本地分支叫 master | `git branch -M main` |
| 图片不显示 | `demo/` 目录没传全，或文件名被改 | 保持 `小红书-01.png` 原名 |
| 中文文件名在链接里乱码 | 正常现象，GitHub 会自动 URL 编码 | 不用改 |
| 页面出现 `.DS_Store` | macOS 自动生成 | 已在 `.gitignore` 里，别手动加 |
