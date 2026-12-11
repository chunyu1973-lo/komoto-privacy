# komoto-privacy

KOMOTO 軟體與 App 的**通用隱私權政策**，用 GitHub Pages 公開成網頁。

**網址：https://chunyu1973-lo.github.io/komoto-privacy/**

所有 KOMOTO 的程式上架 (Microsoft Store、Google Play、App Store) 時，
「隱私權政策網址 (Privacy policy URL)」都填這個網址。

> 這個 repo 是**公開的** (免費帳號的 GitHub Pages 只能用公開 repo)。
> 這裡只放隱私權政策，**不要放程式碼或任何內部資料**。

## 檔案

| 檔案 | 說明 |
|---|---|
| `index.html` | 隱私權政策網頁 (中英文)，網址打開就是這一頁 |
| `.nojekyll` | 告訴 GitHub Pages 直接顯示 HTML，不要另外處理 (不要刪) |
| `setup_github_pages.sh` | 第一次建立 repo、開啟 GitHub Pages 用 (只執行一次) |

## 第一次設定

```bash
cd ~/D/rick/RS485/QtX.x/komoto-privacy
bash setup_github_pages.sh
```

約 1~3 分鐘後打開網址確認。

## 修改內容

1. 編輯 `index.html` (中文、英文兩段都要改)
2. 修改兩處「生效日期 / Effective date」
3. 上傳：
   ```bash
   git add -A
   git commit -m "更新隱私權政策"
   git push
   ```
4. 約 1~3 分鐘後網頁更新，**網址不變**，商店不用重新填

什麼時候要修改：有程式開始蒐集個人資料、連到伺服器 (雲端、帳號、統計、廣告)、
加入第三方 SDK，或公司名稱、地址、聯絡方式變更。修改前請主管或法務確認。

## 注意

- RS485_BLE_tools 專案的 `doc/store/privacy_policy.html` 是同一份內容的副本，
  **以這個 repo 為準**；這裡修改後，也把那份更新成一樣的內容。
- 這個 repo 在 `chunyu1973-lo` 個人帳號下。負責人異動時，用
  GitHub → Settings → Danger Zone → Transfer ownership 移交給新的負責人或公司的
  GitHub Organization。移交後網址會改變，所有商店的隱私權政策網址都要跟著更新。
- 之後如果公司網站有了正式的隱私權政策頁 (例如 https://www.komoto.com/privacy.html)，
  可以把各商店的網址改成公司網站的，這個 repo 就可以停用。
