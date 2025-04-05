# Flutter Avatar Connex 提示指令集

## 新增簡單功能頁面

### 創建基本頁面 (無數據層)

```
參考： lib\README.md 及 Template 相關，我要建立一個新的 feature: hello, State 是空的，沒有 Repo 在 ViewModel, Page 只有一行text, 並把它設成第一頁
```

這個指令會：
1. 創建一個新的 feature 目錄結構 (hello)
2. 添加空的 State 類
3. 創建簡化的 ViewModel (無 Repository 依賴)
4. 創建只有一行文本的 Page
5. 將新頁面設置為應用的首頁

適用於：快速原型設計、簡單展示頁面、入門學習

### 根據 UI 設計圖創建錯誤狀態處理

```
這是 [頁面名稱] Page, 根據 [數量] 頁的 Error 變化產生相應的 State: @[StateClass], 並在 ViewModel 以 HardCode 的型式來產生錯誤，如： [條件1], 則出現 [錯誤1], [條件2], 則出現 [錯誤2]
```

例如：
```
這是 LoginPage, 根据 2 頁的 Error 變化產生相應的 State: @[LoginState], 並在 ViewModel 以 HardCode 的型式來產生錯誤，如： username = abc, password=12345678, 則出現 password error, username=cde, password=12345667, 則出現 Login Failed
```

這個指令會：
1. 分析提供的 UI 設計圖中的錯誤狀態
2. 創建或更新 State 類，添加錯誤類型枚舉和相關屬性
3. 在 ViewModel 中添加硬編碼的條件判斷，模擬不同的錯誤情況
4. 更新 Page 以根據不同的錯誤狀態顯示相應的 UI

適用於：實現錯誤處理、表單驗證、模擬後端響應
