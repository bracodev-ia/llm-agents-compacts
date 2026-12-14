# Argon (`Ar #18`) — `bracodev/agents-compact:argon`

**English** | [Español](README.es.md) | [← Back to Root](../README.md)

High-precision **Ollama** profile engineered as the sweet-spot workhorse for **`summary`** and standard **`compaction`** across long 32K coding sessions with strong code and architecture retention under **~7.5 GB RAM**.

> **Base Model Reference:** `qwen3.5:4b` (Alibaba Cloud / Qwen Team — Apache License 2.0)

---

## Technical Specifications

| Property                       | Value                            |
| :----------------------------- | :------------------------------- |
| **Ollama Tag**                 | `bracodev/agents-compact:argon`  |
| **Element / Atomic #**         | Argon (`Ar` / `#18`)             |
| **Base Model (Reference)**     | `qwen3.5:4b`                     |
| **Min Ollama Version**         | `>= 0.34.0`                      |
| **Context (`num_ctx`)**        | `32768` tokens (32K)             |
| **Max Output (`num_predict`)** | `1536` tokens                    |
| **Temperature**                | `0.2`                            |
| **Real RAM (`q8_0`)**          | **~6.5 – 7.5 GB**                |
| **Primary Roles**              | `summary`, standard `compaction` |

---

## Installation

### Via One-Line Installer (`curl`)

~~~bash
# Using element flag
curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh | bash -s -- -a

# Or using atomic number flag
curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh | bash -s -- -18
~~~

### Manual Pull

~~~bash
# Pull from Ollama Hub
ollama pull bracodev/agents-compact:argon
~~~

---

## OpenCode Configuration (`opencode.jsonc`)

~~~jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "agents": {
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
        "bracodev/agents-compact:argon": {
          "name": "Argon (4B)",
          "limit": { "context": 32768, "output": 1536 }
        }
      }
    }
  }
}
~~~

---

## Behavior & System Prompt Guarantees

* **32K Context & 1.5K Output:** Captures extensive diff histories, multi-step refactoring plans, and unresolved diagnostics without truncating technical context.
* **Memory Discipline:** Designed to run reliably on 8–16 GB RAM workstations when paired with `OLLAMA_FLASH_ATTENTION=1` and `OLLAMA_KV_CACHE_TYPE=q8_0`.
* **Language Mirroring:** Automatically responds in the primary language of the user's prompts.
* **Identifier Preservation:** Preserves exact file paths, technical decisions, commands, and pending errors without translating code identifiers.
