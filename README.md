# Move File Script (Batch Copy Tool)

這是一個簡易的 Windows 批次檔工具，用於根據 `path.txt` 中的配置自動將檔案從來源資料夾複製到目的地資料夾。

## 功能特點

- **簡單配置**：透過 `path.txt` 輕鬆設定路徑。
- **遞迴複製**：支援子資料夾與檔案的完整複製（包含空資料夾）。
- **自動建立目錄**：若目的地資料夾不存在，腳本會自動建立。
- **UTF-8 支援**：支援包含中文字符的路徑。
- **註解支援**：設定檔中可以使用 `#` 開頭的行作為註解。

## 檔案說明

- `copy_files.bat`: 執行的主腳本。
- `path.txt`: 設定檔，存放來源與目的地路徑。

## 使用方法

1.  編輯 `path.txt` 檔案。
2.  在檔案中設定路徑（排除以 `#` 開頭的行）：
    - 第一個有效行為 **來源路徑 (Source Path)**。
    - 第二個有效行為 **目的地路徑 (Destination Path)**。
3.  雙擊執行 `copy_files.bat`。

## 設定範例 (`path.txt`)

```text
# 這裡可以寫註解
C:\Users\YourName\Desktop\SourceFolder

# 這是目的地
D:\Backup\DestinationFolder
```

## 注意事項

- 請確保來源路徑正確且存在。
- 執行時若遇到權限問題，請嘗試以管理員身份執行。
- 此工具使用 `xcopy` 指令，預設會覆蓋目的地的同名檔案 (`/Y` 參數)。
