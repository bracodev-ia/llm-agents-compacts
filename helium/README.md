# Helium (`He #2`) — `bracodev/agents-compact:helium`

**English** | [Español](README.es.md) | [← Back to Root](../README.md)

Ultra-lightweight **Ollama** profile tuned for sub-second session title generation (`title`) and minimal summaries (`summary`) on resource-constrained laptops, edge devices, and low-RAM VPS instances.

> **Base Model Reference:** `qwen2.5:1.5b` (Alibaba Cloud / Qwen Team — Apache License 2.0)

---

## Technical Specifications

| Property                       | Value                            |
| :----------------------------- | :------------------------------- |
| **Ollama Tag**                 | `bracodev/agents-compact:helium` |
| **Element / Atomic #**         | Helium (`He` / `#2`)             |
| **Base Model (Reference)**     | `qwen2.5:1.5b`                   |
| **Min Ollama Version**         | `>= 0.34.0`                      |
| **Context (`num_ctx`)**        | `8192` tokens (8K)               |
| **Max Output (`num_predict`)** | `256` tokens                     |
| **Temperature**                | `0.1`                            |
| **Real RAM (`q8_0`)**          | **~1.8 – 2.2 GB**                |
| **Primary Roles**              | `title`, ultra-short `summary`   |

---

## Installation

### Via One-Line Installer (`curl`)

~~~bash
# Using element flag
curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh | bash -s -- -h

# Or using atomic number flag
curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh | bash -s -- -2
~~~

### Manual Pull

~~~bash
# Pull from Ollama Hub
ollama pull bracodev/agents-compact:helium
~~~

---

## OpenCode Configuration (`opencode.jsonc`)

~~~jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "agents": {
    "title": {
      "model": "ollama/bracodev/agents-compact:helium"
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
        }
      }
    }
  }
}
~~~

---

## Behavior & System Prompt Guarantees

* **Deterministic Output (`temperature: 0.1`):** Minimizes variance for crisp, repeatable session titles.
* **Language Mirroring:** Automatically replies in the primary language of the input conversation (e.g., Spanish or English).
* **Identifier Preservation:** Keeps file paths, commands, variable names, and error messages untranslated and intact.
* **Zero Conversational Filler:** Emits only the requested title or summary.
