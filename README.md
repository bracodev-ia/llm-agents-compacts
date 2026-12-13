# LLM Agents Compacts (`bracodev/LLM/AgentsCompacts`)

**English** | [Español](README.es.md)

A collection of specialized **Ollama** profiles (`bracodev/agents-compacts`) engineered for auxiliary coding agent tasks (**OpenCode**, Codex CLI, Cline, Roo Code, Pi, Hermes): instant session title generation (`title`), structured summaries (`summary`), and context compaction (`compaction`), scaling predictably from **2 GB up to a strict 16 GB RAM ceiling**.

---

## Profile Comparison Matrix

| Element (Atomic #)  | Tag (`agents-compacts`) | Base Model     | Context (`num_ctx`) |  Real RAM (`q8_0`)  | Ideal Scenario (`title` / `summary` / `compaction`)                               |            Docs            |
| :------------------ | :------------------------------ | :------------- | :-----------------: | :-----------------: | :-------------------------------------------------------------------------------- | :------------------------: |
| **Helium (`#2`)**   | `helium`                        | `qwen2.5:1.5b` |       `8192`        |  **~1.8 – 2.2 GB**  | **`title`** & ultra-short summaries (< 1 sec). Ideal for low-RAM laptops or VPS.  | [Guide](helium/README.md)  |
| **Neon (`#10`)**    | `neon`                          | `qwen2.5:3b`   |       `16384`       |  **~3.5 – 4.2 GB**  | **`title` + `summary`** & fast compaction for short/medium sessions.              |  [Guide](neon/README.md)   |
| **Argon (`#18`)**   | `argon`                         | `qwen3.5:4b`   |       `32768`       |  **~6.5 – 7.5 GB**  | **`summary` + standard `compaction`** for long sessions with high code retention. |  [Guide](argon/README.md)  |
| **Krypton (`#36`)** | `krypton`                       | `gemma4:12b`   |       `32768`       | **~12.0 – 14.5 GB** | **Deep `compaction`** for complex multi-file histories under 16 GB RAM.           | [Guide](krypton/README.md) |

---

## Quick Install (`curl`)

### Interactive Installer
```bash
curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh | bash
```

### Direct Install via Element Flag or Atomic Number

| Profile     | Element Flag                                                                                         | Atomic Number Flag                                                                                    |
| :---------- | :--------------------------------------------------------------------------------------------------- | :---------------------------------------------------------------------------------------------------- |
| **Helium**  | `curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh \| bash -s -- -h` | `curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh \| bash -s -- -2`  |
| **Neon**    | `curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh \| bash -s -- -n` | `curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh \| bash -s -- -10` |
| **Argon**   | `curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh \| bash -s -- -a` | `curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh \| bash -s -- -18` |
| **Krypton** | `curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh \| bash -s -- -k` | `curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh \| bash -s -- -36` |

### Manual Ollama Pull

```bash
ollama pull bracodev/agents-compact:helium
ollama pull bracodev/agents-compact:neon
ollama pull bracodev/agents-compact:argon
ollama pull bracodev/agents-compact:krypton
```

---

## Memory Optimization (< 16 GB RAM Ceiling)

To ensure KV cache allocation for `16K` and `32K` context windows stays strictly within documented RAM limits, enable these environment variables in your Ollama service (`install.sh` can apply this automatically):

```bash
export OLLAMA_FLASH_ATTENTION=1
export OLLAMA_KV_CACHE_TYPE=q8_0
```

---

## Recommended Hybrid Setup in OpenCode (`opencode.jsonc`)

Pair **Helium** for instant titles with **Argon** (or **Krypton**) for summaries and deep session compaction:

```jsonc
{
  "$schema": "https://opencode.ai",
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

---

## Repository Structure

```text
llm-agents-compacts/
├── helium/          # Modelfile & docs for Helium (qwen2.5:1.5b)
├── neon/            # Modelfile & docs for Neon (qwen2.5:3b)
├── argon/           # Modelfile & docs for Argon (qwen3.5:4b)
├── krypton/         # Modelfile & docs for Krypton (gemma4:12b)
├── install.sh       # Interactive curl installer
├── NOTICE           # Base model attributions
├── README.md        # Main documentation (English)
└── README.es.md     # Main documentation (Spanish)
```

---

## License & Attributions

* **Modelfiles, scripts, and prompts:** Copyright © 2026 **Brayan Rincón (`bracodev`)**. Licensed under **Apache License 2.0** (see `NOTICE`).
* **Base Models:** Each profile inherits the license terms of its underlying base model (`Qwen2.5`, `Qwen3.5` under Apache 2.0, and `Gemma 4` under Gemma Terms of Use).
