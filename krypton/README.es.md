# Neon (`Ne #10`) — `bracodev/agents-compact:neon`

[English](README.md) | **Español** | [← Volver al inicio](../README.es.md)

Perfil equilibrado de **Ollama** diseñado como modelo auxiliar todo-en-uno para **`title`**, **`summary`** y **`compaction` ligera** en sesiones de programación cortas y medianas bajo una huella de **~4 GB de RAM**.

> **Modelo Base de Referencia:** `qwen2.5:3b` (Alibaba Cloud / Qwen Team — Licencia Apache 2.0)

---

## Especificaciones Técnicas

| Propiedad                      | Valor                                   |
| :----------------------------- | :-------------------------------------- |
| **Etiqueta Ollama**            | `bracodev/agents-compact:neon`          |
| **Elemento / N.º Atómico**     | Neón (`Ne` / `#10`)                     |
| **Modelo Base (Referencia)**   | `qwen2.5:3b`                            |
| **Versión Mínima de Ollama**   | `>= 0.34.0`                             |
| **Contexto (`num_ctx`)**       | `16384` tokens (16K)                    |
| **Salida Máx (`num_predict`)** | `1024` tokens                           |
| **Temperatura**                | `0.2`                                   |
| **RAM Real (`q8_0`)**          | **~3.5 – 4.2 GB**                       |
| **Roles Principales**          | `title`, `summary`, `compaction` ligera |

---

## Instalación

### Mediante Instalador Rápido (`curl`)

~~~bash
# Usando bandera de elemento
curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh | bash -s -- -n

# O usando bandera de número atómico
curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh | bash -s -- -10
~~~

### Descarga Manual

~~~bash
# Descargar desde Ollama Hub
ollama pull bracodev/agents-compact:neon
~~~

---

## Configuración en OpenCode (`opencode.jsonc`)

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

## Comportamiento y Garantías del Prompt

* **Ventana de Contexto de 16K:** Duplica la capacidad de Helium para procesar historiales de depuración de varios turnos manteniéndose por debajo de ~4.2 GB de RAM con `OLLAMA_KV_CACHE_TYPE=q8_0`.
* **Espejo de Idioma:** Responde automáticamente en el idioma principal de la conversación de entrada.
* **Preservación de Identificadores:** Conserva rutas exactas de archivos, decisiones técnicas, comandos y errores pendientes sin traducir identificadores de código.
* **Cero Relleno Conversacional:** Emite únicamente el título o resumen estructurado solicitado.
