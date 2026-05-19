#!/bin/bash
# 自動加入 crontab，每天早上 9 點同步
CRON_JOB="0 9 * * * cd ~/claude-sops && git pull >> ~/claude-sops-sync.log 2>&1"
(crontab -l 2>/dev/null | grep -v "claude-sops"; echo "$CRON_JOB") | crontab -
echo "✅ 已設定每日 09:00 自動同步"
crontab -l | grep claude-sops
