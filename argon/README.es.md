# Argon (`Ar #18`) — `bracodev/agents-compact:argon`

[English](README.md) | **Español** | [← Volver al inicio](../README.es.md)

Perfil de alta precisión de **Ollama** diseñado como el punto óptimo de rendimiento para **`summary`** y **`compaction` estándar** en sesiones largas de 32K con alta retención de código y arquitectura bajo **~7.5 GB de RAM**.

> **Modelo Base de Referencia:** `qwen3.5:4b` (Alibaba Cloud / Qwen Team — Licencia Apache 2.0)

---

## Especificaciones Técnicas

| Propiedad                      | Valor                            |
| :----------------------------- | :------------------------------- |
| **Etiqueta Ollama**            | `bracodev/agents-compact:argon`  |
| **Elemento / N.º Atómico**     | Argón (`Ar` / `#18`)             |
| **Modelo Base (Referencia)**   | `qwen3.5:4b`                     |
| **Versión Mínima de Ollama**   | `>= 0.34.0`                      |
| **Contexto (`num_ctx`)**       | `32768` tokens (32K)             |
| **Salida Máx (`num_predict`)** | `1536` tokens                    |
| **Temperatura**                | `0.2`                            |
| **RAM Real (`q8_0`)**          | **~6.5 – 7.5 GB**                |
| **Roles Principales**          | `summary`, `compaction` estándar |

---

## Instalación

### Mediante Instalador Rápido (`curl`)

~~~bash
# Usando bandera de elemento
curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh | bash -s -- -a

# O usando bandera de número atómico
curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh | bash -s -- -18
~~~

### Descarga Manual

~~~bash
# Descargar desde Ollama Hub
ollama pull bracodev/agents-compact:argon
~~~

---

## Configuración en OpenCode (`opencode.jsonc`)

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

## Comportamiento y Garantías del Prompt

* **Contexto de 32K y Salida de 1.5K:** Permite sintetizar historiales extensos de cambios, planes de refactorización de múltiples pasos y diagnósticos pendientes sin truncar detalles técnicos.
* **Disciplina de Memoria:** Pensado para ejecutarse de forma estable en estaciones de trabajo de 8 a 16 GB de RAM junto con `OLLAMA_FLASH_ATTENTION=1` y `OLLAMA_KV_CACHE_TYPE=q8_0`.
* **Espejo de Idioma:** Responde automáticamente en el idioma principal de las instrucciones del usuario.
* **Preservación de Identificadores:** Mantiene rutas exactas, decisiones técnicas, comandos y errores pendientes sin traducir identificadores de código.
