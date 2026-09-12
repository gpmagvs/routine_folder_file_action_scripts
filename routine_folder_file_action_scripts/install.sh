#!/bin/bash

# 1. 定義來源資料夾
SRC_DIR="$(pwd)"

# 2. 設定可執行權限
echo "Setting executable permissions ..."
chmod +x "$SRC_DIR/compress_log.sh"
chmod +x "$SRC_DIR/DeleteOldVCSLogFilesScript.sh"

# 3. 設定 root 的 crontab（不加 sudo）
echo "Setting up root crontab ..."
CRON_JOB_1="0 3 * * * $SRC_DIR/compress_log.sh"
CRON_JOB_2="0 4 * * * $SRC_DIR/DeleteOldVCSLogFilesScript.sh"

# 匯出 root 的 crontab，移除舊的，加入新的
sudo crontab -l 2>/dev/null | grep -v "$SRC_DIR/compress_log.sh" | grep -v "$SRC_DIR/DeleteOldVCSLogFilesScript.sh" > temp_cron
echo "$CRON_JOB_1" >> temp_cron
echo "$CRON_JOB_2" >> temp_cron

sudo crontab temp_cron
rm temp_cron

echo "✅ 安裝與排程完成（root crontab 使用當前目錄下腳本）！"
echo "✅ crontab 內容 (root)":

sudo crontab -l


read -p "Press Enter to exit..."

