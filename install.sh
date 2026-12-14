#!/usr/bin/env bash
set -euo pipefail

# ==============================================================================
# LLM Agents Compacts Installer (bracodev/agents-compact)
# Copyright (c) 2026 Brayan Rincón (bracodev)
# ==============================================================================

REPO_NAME="bracodev/agents-compact"
SELECTED_ELEMENT=""

show_help() {
  cat << 'EOF'
LLM Agents Compacts Installer (bracodev/agents-compact)

Usage:
  install.sh [OPTIONS]

Options:
  -h, --helium,  -2     Install helium  (He #2  | ~2 GB RAM   | 8K ctx)
  -n, --neon,    -10    Install neon    (Ne #10 | ~4 GB RAM   | 16K ctx)
  -a, --argon,   -18    Install argon   (Ar #18 | ~7.5 GB RAM | 32K ctx)
  -k, --krypton, -36    Install krypton (Kr #36 | ~14 GB RAM  | 32K ctx)
  -m, --model <val>     Select by name (helium|neon|argon|krypton) or atomic number (2|10|18|36)
      --help            Show this help message
EOF
}

resolve_element() {
  local val="${1,,}"
  val="${val#compact-}"
  val="${val#compacts-}"
  case "$val" in
    h|he|helium|2)    echo "helium" ;;
    n|ne|neon|10)     echo "neon" ;;
    a|ar|argon|18)    echo "argon" ;;
    k|kr|krypton|36)  echo "krypton" ;;
    *)                echo "" ;;
  esac
}

# Parse CLI arguments
while [[ $# -gt 0 ]]; do
  case "$1" in
    -h|--helium|-2)
      SELECTED_ELEMENT="helium"
      shift
      ;;
    -n|--neon|-10)
      SELECTED_ELEMENT="neon"
      shift
      ;;
    -a|--argon|-18)
      SELECTED_ELEMENT="argon"
      shift
      ;;
    -k|--krypton|-36)
      SELECTED_ELEMENT="krypton"
      shift
      ;;
    -m|--model)
      SELECTED_ELEMENT="$(resolve_element "${2:-}")"
      if [[ -z "$SELECTED_ELEMENT" ]]; then
        echo "[ERROR] Unknown model or atomic number: ${2:-}"
        exit 1
      fi
      shift 2
      ;;
    --help)
      show_help
      exit 0
      ;;
    *)
      echo "[ERROR] Unknown option: $1"
      show_help
      exit 1
      ;;
  esac
done

echo "============================================================"
echo "  LLM Agents Compacts - Ollama Installer ($REPO_NAME)"
echo "============================================================"

if ! command -v ollama >/dev/null 2>&1; then
  echo "[ERROR] Ollama is not installed. Install it first from https://ollama.com"
  exit 1
fi

# Interactive menu if no flag was provided
if [[ -z "$SELECTED_ELEMENT" ]]; then
  echo ""
  echo "Select the model variant to install (by hardware RAM ceiling):"
  echo "  [2]  helium   (~2 GB RAM   | qwen2.5:1.5b | 8K ctx  | title)"
  echo "  [10] neon     (~4 GB RAM   | qwen2.5:3b   | 16K ctx | title, summary, light compaction)"
  echo "  [18] argon    (~7.5 GB RAM | qwen3.5:4b   | 32K ctx | summary, standard compaction)"
  echo "  [36] krypton  (~14 GB RAM  | gemma4:12b   | 32K ctx | deep compaction)"
  echo ""
  read -r -p "Enter element name or atomic number [helium/neon/argon/krypton or 2/10/18/36]: " CHOICE < /dev/tty
  SELECTED_ELEMENT="$(resolve_element "$CHOICE")"

  if [[ -z "$SELECTED_ELEMENT" ]]; then
    echo "[ERROR] Invalid selection."
    exit 1
  fi
fi

FULL_TAG="$REPO_NAME:$SELECTED_ELEMENT"

echo ""
echo "[1/2] Pulling $FULL_TAG from Ollama..."
ollama pull "$FULL_TAG"

echo ""
echo "[2/2] Memory Optimization (KV Cache Quantization)"
echo "To keep RAM/VRAM usage strictly within documented limits (2GB - 16GB),"
echo "it is recommended to enable Flash Attention and Q8_0 KV Cache compression:"
echo "  - OLLAMA_FLASH_ATTENTION=1"
echo "  - OLLAMA_KV_CACHE_TYPE=q8_0"
echo ""
read -r -p "Do you want to apply these RAM limit variables to Ollama now? [y/N]: " APPLY_ENV < /dev/tty

if [[ "$APPLY_ENV" =~ ^[YySs]$ ]]; then
  if command -v systemctl >/dev/null 2>&1 && systemctl is-active --quiet ollama; then
    echo "Configuring systemd override for Ollama (requires sudo)..."
    sudo mkdir -p /etc/systemd/system/ollama.service.d
    cat << 'EOF' | sudo tee /etc/systemd/system/ollama.service.d/agents-compact-ram.conf >/dev/null
[Service]
Environment="OLLAMA_FLASH_ATTENTION=1"
Environment="OLLAMA_KV_CACHE_TYPE=q8_0"
EOF
    sudo systemctl daemon-reload
    sudo systemctl restart ollama
    echo "[OK] Ollama systemd service updated and restarted."
  else
    echo "[INFO] Systemd service for Ollama not detected (macOS/Windows/Manual)."
    echo "Add the following lines to your shell profile (~/.bashrc or ~/.zshrc):"
    echo '  export OLLAMA_FLASH_ATTENTION=1'
    echo '  export OLLAMA_KV_CACHE_TYPE=q8_0'
  fi
else
  echo "[SKIPPED] Environment variables were not modified."
fi

echo ""
echo "============================================================"
echo "  Installation complete: $FULL_TAG"
echo "  Test it with: ollama run $FULL_TAG"
echo "============================================================"
