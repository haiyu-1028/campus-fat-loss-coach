#!/usr/bin/env bash
# 把本地仓库推送到 GitHub
# 用法：
#   bash push.sh                                   # 默认推到 campus-fat-loss-coach
#   bash push.sh "https://github.com/haiyu-1028/校园-减肥教练.git"   # 指定仓库地址

set -euo pipefail

REPO_URL="${1:-https://github.com/haiyu-1028/campus-fat-loss-coach.git}"

cd "$(dirname "$0")"

echo "== 准备推送 =="
echo "本地目录：$(pwd)"
echo "远端地址：${REPO_URL}"
echo

git branch -M main
git remote remove origin >/dev/null 2>&1 || true
git remote add origin "${REPO_URL}"

# macOS 记住凭据，下次不用再输
git config --global credential.helper osxkeychain

echo "== 开始推送 =="
echo "提示：用户名填 haiyu-1028，密码位置要填 Personal Access Token（不是登录密码）"
echo

if git push -u origin main; then
  echo
  echo "完成。打开 ${REPO_URL%.git} 看看文件在不在。"
else
  echo
  echo "== 推送被拒绝 =="
  echo "原因通常是：远端建仓时勾了「Add a README」，两边历史对不上。"
  echo "如果远端那个 README 你不需要保留，执行下面这行强制覆盖："
  echo
  echo "  cd \"$(pwd)\" && git push -f -u origin main"
  exit 1
fi
