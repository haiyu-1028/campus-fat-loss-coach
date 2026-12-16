#!/usr/bin/env bash
# 大学生减脂教练 - 安装脚本
# 适用：macOS / Linux。Windows 请手动复制，见 README。
set -euo pipefail

SKILL_NAME="campus-fat-loss-coach"
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST_DIR="${HOME}/Doubao/skills/${SKILL_NAME}"

echo "== 大学生减脂教练 安装 =="
echo "源目录：${SRC_DIR}"
echo "目标目录：${DEST_DIR}"
echo

if [ ! -f "${SRC_DIR}/SKILL.md" ]; then
  echo "错误：当前目录下找不到 SKILL.md，请在仓库根目录运行本脚本。" >&2
  exit 1
fi

mkdir -p "${DEST_DIR}"

cp "${SRC_DIR}/SKILL.md" "${DEST_DIR}/SKILL.md"
echo "已复制 SKILL.md"

if [ -f "${SRC_DIR}/SKILL-EN.md" ]; then
  cp "${SRC_DIR}/SKILL-EN.md" "${DEST_DIR}/SKILL-EN.md"
  echo "已复制 SKILL-EN.md"
fi

echo
echo "安装完成。"
echo "下一步：重开一个对话，选中「大学生减脂教练」技能。"
echo
echo "提示：若你的客户端技能目录不在 ~/Doubao/skills，"
echo "      请手动把上面两个 .md 复制到正确位置，目录名保持 ${SKILL_NAME}。"
