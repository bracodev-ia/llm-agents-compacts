# Krypton (`Kr #36`) — `bracodev/agents-compact:krypton`

**English** | [Español](README.es.md) | [← Back to Root](../README.md)

Heavyweight **Ollama** profile engineered for **deep `compaction`** of complex, multi-file engineering sessions while respecting a strict **16 GB RAM** ceiling (`~12.0 – 14.5 GB` real footprint with `q8_0` KV cache).

> **Base Model Reference:** `gemma4:12b` (Google — Gemma Terms of Use)

---

## Technical Specifications

| Property                       | Value                                |
| :----------------------------- | :----------------------------------- |
| **Ollama Tag**                 | `bracodev/agents-compact:krypton`    |
| **Element / Atomic #**         | Krypton (`Kr` / `#36`)               |
| **Base Model (Reference)**     | `gemma4:12b`                         |
| **Min Ollama Version**         | `>= 0.34.0`                          |
| **Context (`num_ctx`)**        | `32768` tokens (32K)                 |
| **Max Output (`num_predict`)** | `2048` tokens                        |
| **Temperature**                | `0.2`                                |
| **Real RAM (`q8_0`)**          | **~12.0 – 14.5 GB**                  |
| **Primary Roles**              | Deep `compaction`, complex `summary` |

---

## Installation

### Via One-Line Installer (`curl`)

~~~bash
# Using element flag
curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh | bash -s -- -k

# Or using atomic number flag
curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh | bash -s -- -36
~~~

### Manual Pull

~~~bash
# Pull from Ollama Hub
ollama pull bracodev/agents-compact:krypton
~~~

> **Important for 16 GB RAM Hosts:** Make sure `OLLAMA_FLASH_ATTENTION=1` and `OLLAMA_KV_CACHE_TYPE=q8_0` are active before loading a 32K context window on `gemma4:12b` to avoid swap thrashing or OOM eviction.

---

## OpenCode Configuration (`opencode.jsonc`)

~~~jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "agents": {
    "compaction": {
      "model": "ollama/bracodev/agents-compact:krypton"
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
        "bracodev/agents-compact:krypton": {
          "name": "Krypton (12B)",
          "limit": { "context": 32768, "output": 2048 }
        }
      }
    }
  }
}
~~~

---

## Behavior & System Prompt Guarantees

* **Maximum Reasoning Density:** Ideal when compacting long architectural migrations, database schema changes, or multi-service debugging traces without losing subtle constraints.
* **Language Mirroring:** Automatically replies in the primary language of the input conversation.
* **Identifier Preservation:** Keeps exact file paths, technical decisions, commands, and pending errors intact.
* **Zero Conversational Filler:** Outputs only the structured compaction summary.
