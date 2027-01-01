#!/usr/bin/env bash
set -euo pipefail

# Warm Ink & Signal Design System — One-line project installer
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/yitian-builds/warm-ink-design-system/main/scripts/install.sh | bash -s -- <web|swiftui|flutter|all> [--with-claude] [--force]

REPO="yitian-builds/warm-ink-design-system"
BRANCH="${WARM_INK_BRANCH:-main}"
BASE_URL="https://raw.githubusercontent.com/${REPO}/${BRANCH}"

PLATFORM=""
WITH_CLAUDE=false
FORCE=false

for arg in "$@"; do
  case "$arg" in
    web|swiftui|flutter|all)
      PLATFORM="$arg"
      ;;
    --with-claude)
      WITH_CLAUDE=true
      ;;
    --force|-f)
      FORCE=true
      ;;
    -h|--help)
      cat <<'EOF'
Warm Ink & Signal Design System Installer

Usage:
  install.sh <web|swiftui|flutter|all> [--with-claude] [--force]

Options:
  web            Install DESIGN_LANGUAGE.md + prompt + Tailwind CSS v4 starter
  swiftui        Install DESIGN_LANGUAGE.md + prompt + SwiftUI starter
  flutter        Install DESIGN_LANGUAGE.md + prompt + Flutter starter
  all            Install DESIGN_LANGUAGE.md + prompt + all 3 starters
  --with-claude  Append design rules block to ./CLAUDE.md (idempotent)
  --force, -f    Overwrite existing files
EOF
      exit 0
      ;;
    *)
      echo "Unknown option: $arg (use --help for usage)" >&2
      exit 1
      ;;
  esac
done

if [ -z "$PLATFORM" ]; then
  echo "Please specify a platform: web | swiftui | flutter | all" >&2
  echo "Example: curl -fsSL ${BASE_URL}/scripts/install.sh | bash -s -- web --with-claude" >&2
  exit 1
fi

download_file() {
  local remote_path="$1"
  local local_path="$2"

  if [ -e "$local_path" ] && [ "$FORCE" = false ]; then
    echo "skip  $local_path (already exists; pass --force to overwrite)"
    return 0
  fi

  mkdir -p "$(dirname "$local_path")"
  curl -fsSL "${BASE_URL}/${remote_path}" -o "$local_path"
  echo "added $local_path"
}

echo "Installing Warm Ink & Signal (${PLATFORM}) into $(pwd)..."

download_file "DESIGN_LANGUAGE.md" "Design/DESIGN_LANGUAGE.md"
download_file "prompts/ai-design-prompt.md" "Design/ai-design-prompt.md"

case "$PLATFORM" in
  web)
    download_file "starters/web-tailwind/warm-ink.css" "src/styles/warm-ink.css"
    ;;
  swiftui)
    download_file "starters/ios-swiftui/WarmInkDesignSystem.swift" "DesignSystem/WarmInkDesignSystem.swift"
    ;;
  flutter)
    download_file "starters/flutter/warm_ink_design_system.dart" "lib/design_system/warm_ink_design_system.dart"
    ;;
  all)
    download_file "starters/web-tailwind/warm-ink.css" "Design/starters/warm-ink.css"
    download_file "starters/ios-swiftui/WarmInkDesignSystem.swift" "Design/starters/WarmInkDesignSystem.swift"
    download_file "starters/flutter/warm_ink_design_system.dart" "Design/starters/warm_ink_design_system.dart"
    ;;
esac

if [ "$WITH_CLAUDE" = true ]; then
  MARKER="<!-- warm-ink-design-system -->"
  if [ -f "CLAUDE.md" ] && grep -q "$MARKER" "CLAUDE.md"; then
    echo "skip  CLAUDE.md (Warm Ink rule already present)"
  else
    {
      [ -f "CLAUDE.md" ] && echo ""
      echo "$MARKER"
      echo "## UI 设计语言"
      echo ""
      echo "- 所有新页面与 UI 改动严格遵循 [Design/DESIGN_LANGUAGE.md](Design/DESIGN_LANGUAGE.md) 与 [Design/ai-design-prompt.md](Design/ai-design-prompt.md)。"
      echo "- 先核对 \`Design/DESIGN_LANGUAGE.md\` 顶部「§0 项目覆盖卡」中的产品类型、强调色与展示字体，严禁硬编码孤立色值。"
      echo "<!-- /warm-ink-design-system -->"
    } >> CLAUDE.md
    echo "updated CLAUDE.md"
  fi
fi

echo ""
echo "Done! Next step: edit §0 Brand Override Card in Design/DESIGN_LANGUAGE.md."
