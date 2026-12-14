# Neon (`Ne #10`) — `bracodev/agents-compact:neon`

**English** | [Español](README.es.md) | [← Back to Root](../README.md)

Balanced **Ollama** profile designed as an all-in-one auxiliary model for **`title`**, **`summary`**, and light **`compaction`** across short-to-medium coding sessions under a **4 GB RAM** footprint.

> **Base Model Reference:** `qwen2.5:3b` (Alibaba Cloud / Qwen Team — Apache License 2.0)

---

## Technical Specifications

| Property                       | Value                                  |
| :----------------------------- | :------------------------------------- |
| **Ollama Tag**                 | `bracodev/agents-compact:neon`         |
| **Element / Atomic #**         | Neon (`Ne` / `#10`)                    |
| **Base Model (Reference)**     | `qwen2.5:3b`                           |
| **Min Ollama Version**         | `>= 0.34.0`                            |
| **Context (`num_ctx`)**        | `16384` tokens (16K)                   |
| **Max Output (`num_predict`)** | `1024` tokens                          |
| **Temperature**                | `0.2`                                  |
| **Real RAM (`q8_0`)**          | **~3.5 – 4.2 GB**                      |
| **Primary Roles**              | `title`, `summary`, light `compaction` |

---

## Installation

### Via One-Line Installer (`curl`)

~~~bash
# Using element flag
curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh | bash -s -- -n

# Or using atomic number flag
curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh | bash -s -- -10
~~~

### Manual Pull

~~~bash
# Pull from Ollama Hub
ollama pull bracodev/agents-compact:neon
~~~

---

## OpenCode Configuration (`opencode.jsonc`)

~~~jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "agents": {
    "title": {
      "model": "ollama/bracodev/agents-compact:neon"
    },
    "summary": {
      "model": "ollama/bracodev/agents-compact:neon"
    },
    "compaction": {
      "model": "ollama/bracodev/agents-compact:neon"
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
        "bracodev/agents-compact:neon": {
          "name": "Neon (3B)",
          "limit": { "context": 16384, "output": 1024 }
        }
      }
    }
  }
}
~~~

---

## Behavior & System Prompt Guarantees

* **16K Context Window:** Doubles Helium's window to handle multi-turn debugging histories while staying under ~4.2 GB RAM with `OLLAMA_KV_CACHE_TYPE=q8_0`.
* **Language Mirroring:** Automatically replies in the primary language of the input conversation.
* **Identifier Preservation:** Retains exact file paths, architectural decisions, commands, and stack traces without translating code symbols.
* **Zero Conversational Filler:** Outputs only the requested title or structured summary.
