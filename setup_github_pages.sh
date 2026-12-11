#!/bin/bash
# =====================================================================
#  setup_github_pages.sh — 第一次建立 komoto-privacy 公開 repo 並開啟 GitHub Pages
#  (只需要執行一次；需要已經 gh auth login)
#
#  用法：cd komoto-privacy && bash setup_github_pages.sh
#  完成後網址：https://<GitHub 帳號>.github.io/komoto-privacy/
# =====================================================================
set -e
cd "$(dirname "$0")"
REPO=komoto-privacy

command -v gh  >/dev/null || { echo "✘ 找不到 gh，請先安裝 GitHub CLI"; exit 1; }
command -v git >/dev/null || { echo "✘ 找不到 git"; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "✘ gh 還沒登入，請先執行：gh auth login"; exit 1; }
OWNER="$(gh api user --jq .login)"
echo "==> GitHub 帳號：$OWNER"

# ---- 本機 git ----
if [ ! -d .git ]; then
    git init -q -b main
fi
git add -A
git diff --cached --quiet || git commit -q -m "KOMOTO 軟體與 App 通用隱私權政策"
git branch -M main

# ---- 建立公開 repo 並上傳 ----
if gh repo view "$OWNER/$REPO" >/dev/null 2>&1; then
    echo "==> repo $OWNER/$REPO 已經存在，直接上傳"
    git remote get-url origin >/dev/null 2>&1 || git remote add origin "https://github.com/$OWNER/$REPO.git"
    git push -u origin main
else
    echo "==> 建立公開 repo：$OWNER/$REPO"
    gh repo create "$REPO" --public \
        --description "KOMOTO software and app privacy policy" \
        --source . --remote origin --push
fi

# ---- 開啟 GitHub Pages (main 分支根目錄) ----
if gh api "repos/$OWNER/$REPO/pages" >/dev/null 2>&1; then
    echo "==> GitHub Pages 已經開啟"
else
    echo "==> 開啟 GitHub Pages"
    gh api -X POST "repos/$OWNER/$REPO/pages" \
        -f "source[branch]=main" -f "source[path]=/" >/dev/null
fi

URL="https://$OWNER.github.io/$REPO/"
echo
echo "✔ 完成。約 1~3 分鐘後打開確認：$URL"
echo "  上架時「隱私權政策網址 (Privacy policy URL)」填這個網址"
