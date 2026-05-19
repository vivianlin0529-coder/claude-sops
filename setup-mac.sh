#!/bin/bash
echo "🚀 claude-sops 同步設定中..."
cd ~ || exit
if [ -d "claude-sops" ]; then
  echo "✅ 已存在，直接更新..."
  cd claude-sops && git pull
else
  git clone https://github.com/vivianlin0529-coder/claude-sops.git
  cd claude-sops
  echo "✅ Clone 完成！"
fi

# 建立 alias 讓每次同步只要輸入 sop-sync
SHELL_RC="$HOME/.zshrc"
[ -f "$HOME/.bashrc" ] && SHELL_RC="$HOME/.bashrc"
if ! grep -q "sop-sync" "$SHELL_RC" 2>/dev/null; then
  echo "" >> "$SHELL_RC"
  echo "# claude-sops 快速同步" >> "$SHELL_RC"
  echo "alias sop-sync='cd ~/claude-sops && git pull && echo ✅ 已同步最新 SOP'" >> "$SHELL_RC"
  echo "✅ 已加入 alias: sop-sync"
fi

echo ""
echo "📁 SOP 位置：~/claude-sops"
echo "🔄 以後同步只要輸入：sop-sync"
echo "🌐 網頁版：https://vivianlin0529-coder.github.io/claude-sops/SOPs/islide-redesign-sop.html"
