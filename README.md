# LLM Agents Compacts (`bracodev/agents-compact`)

**English** | [Español](README.es.md)

A collection of specialized **Ollama** profiles (`bracodev/agents-compact`) engineered for auxiliary coding agent tasks (**OpenCode**, Codex CLI, Cline, Roo Code, Pi, Hermes): instant session title generation (`title`), structured session summaries (`summary`), and context compaction (`compaction`), scaling predictably from **2 GB up to a strict 16 GB RAM ceiling**.

---

## Profile Comparison Matrix

| Tag | Base Model     | Context (`num_ctx`) | Output (`num_predict`) |  Real RAM (`q8_0`)  | Ideal Scenario (`title` / `summary` / `compaction`)                               |                         Docs                         |
| :------------------------------ | :------------- | :-----------------: | :--------------------: | :-----------------: | :-------------------------------------------------------------------------------- | :--------------------------------------------------: |
| **`helium` (`#2`)**          | `qwen2.5:1.5b` |       `8192`        |         `256`          |  **~1.8 – 2.2 GB**  | **`title`** & ultra-short summaries (< 1 sec). Ideal for low-RAM laptops or VPS.  |  [EN](helium/README.md) · [ES](helium/README.es.md)  |
| **`neon` (`#10`)**           | `qwen2.5:3b`   |       `16384`       |         `1024`         |  **~3.5 – 4.2 GB**  | **`title` + `summary`** & light compaction for short/medium coding sessions.      |    [EN](neon/README.md) · [ES](neon/README.es.md)    |
| **`argon` (`#18`)**          | `qwen3.5:4b`   |       `32768`       |         `1536`         |  **~6.5 – 7.5 GB**  | **`summary` + standard `compaction`** for long sessions with high code retention. |   [EN](argon/README.md) · [ES](argon/README.es.md)   |
| **`krypton` (`#36`)**        | `gemma4:12b`   |       `32768`       |         `2048`         | **~12.0 – 14.5 GB** | **Deep `compaction`** for complex multi-file histories under a 16 GB RAM ceiling. | [EN](krypton/README.md) · [ES](krypton/README.es.md) |

> **Requirement:** All profiles require **Ollama `>= 0.34.0`**.


## Quick Install (`curl`)

### Interactive Installer

```bash
curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh | bash
```

### Manual Ollama Pull or Local Build

```bash
# Pull prebuilt profiles from Ollama Hub
ollama pull bracodev/agents-compact:helium
ollama pull bracodev/agents-compact:neon
ollama pull bracodev/agents-compact:argon
ollama pull bracodev/agents-compact:krypton
```

## Memory Optimization (< 16 GB RAM Ceiling)

To ensure KV cache allocation for `16K` and `32K` context windows stays strictly within documented RAM limits, enable these environment variables in your Ollama service (`install.sh` can configure `/etc/systemd/system/ollama.service.d/agents-compact-ram.conf` automatically on `systemd` Linux hosts):

```bash
export OLLAMA_FLASH_ATTENTION=1
export OLLAMA_KV_CACHE_TYPE=q8_0
```

## Recommended Hybrid Setup in OpenCode (`opencode.jsonc`)

Pair **Helium** for sub-second session titles with **Argon** (or **Krypton**) for structured summaries and deep session compaction:

```jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "agents": {
    "title": {
      "model": "ollama/bracodev/agents-compact:helium"
    },
    "summary": {
      "model": "ollama/bracodev/agents-compact:argon"
    },
    "compaction": {
      "model": "ollama/bracodev/agents-compact:argon"
    }
  },
  "provider": {
    "ollama": {
      "npm": "@ai-sdk/openai-compatible",
      "name": "Ollama Local",
      "options": {
        "baseURL": "http://localhost:11434/v1"
      },
      "models": {
        "bracodev/agents-compact:helium": {
          "name": "Helium (1.5B)",
          "limit": { "context": 8192, "output": 256 }
        },
        "bracodev/agents-compact:argon": {
          "name": "Argon (4B)",
          "limit": { "context": 32768, "output": 1536 }
        }
      }
    }
  }
}
```


## Repository Structure

```text
llm-agents-compacts/
├── helium/
│   ├── Modelfile        # Ollama definition for Helium (qwen2.5:1.5b)
│   ├── README.md        # Helium guide (English)
│   └── README.es.md     # Helium guide (Spanish)
├── neon/
│   ├── Modelfile        # Ollama definition for Neon (qwen2.5:3b)
│   ├── README.md        # Neon guide (English)
│   └── README.es.md     # Neon guide (Spanish)
├── argon/
│   ├── Modelfile        # Ollama definition for Argon (qwen3.5:4b)
│   ├── README.md        # Argon guide (English)
│   └── README.es.md     # Argon guide (Spanish)
├── krypton/
│   ├── Modelfile        # Ollama definition for Krypton (gemma4:12b)
│   ├── README.md        # Krypton guide (English)
│   └── README.es.md     # Krypton guide (Spanish)
├── .editorconfig        # Consistent formatting rules
├── install.sh           # Interactive & flag-driven curl installer
├── LICENSE              # Apache License 2.0
├── NOTICE               # Base model attributions
├── README.md            # Main documentation (English)
└── README.es.md         # Main documentation (Spanish)
```

## License & Attributions

* **Modelfiles, scripts, and prompts:** Copyright © 2026 **Brayan Rincón (`bracodev`)**. Licensed under **Apache License 2.0** (see [`LICENSE`](LICENSE) and [`NOTICE`](NOTICE)).
* **Base Models:** Each profile inherits the license terms of its underlying base model (`Qwen2.5` and `Qwen3.5` under Apache 2.0, and `Gemma 4` under Gemma Terms of Use).
