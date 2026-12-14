# Helium (`He #2`) — `bracodev/agents-compact:helium`

[English](README.md) | **Español** | [← Volver al inicio](../README.es.md)

Perfil ultraligero de **Ollama** ajustado para generar títulos de sesión en menos de un segundo (`title`) y resúmenes mínimos (`summary`) en laptops con recursos limitados, equipos locales y servidores VPS de baja RAM.

> **Modelo Base de Referencia:** `qwen2.5:1.5b` (Alibaba Cloud / Qwen Team — Licencia Apache 2.0)

---

## Especificaciones Técnicas

| Propiedad                      | Valor                            |
| :----------------------------- | :------------------------------- |
| **Etiqueta Ollama**            | `bracodev/agents-compact:helium` |
| **Elemento / N.º Atómico**     | Helio (`He` / `#2`)              |
| **Modelo Base (Referencia)**   | `qwen2.5:1.5b`                   |
| **Versión Mínima de Ollama**   | `>= 0.34.0`                      |
| **Contexto (`num_ctx`)**       | `8192` tokens (8K)               |
| **Salida Máx (`num_predict`)** | `256` tokens                     |
| **Temperatura**                | `0.1`                            |
| **RAM Real (`q8_0`)**          | **~1.8 – 2.2 GB**                |
| **Roles Principales**          | `title`, `summary` ultracorto    |

---

## Instalación

### Mediante Instalador Rápido (`curl`)

~~~bash
# Usando bandera de elemento
curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh | bash -s -- -h

# O usando bandera de número atómico
curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh | bash -s -- -2
~~~

### Descarga Manual

~~~bash
# Descargar desde Ollama Hub
ollama pull bracodev/agents-compact:helium
~~~

---

## Configuración en OpenCode (`opencode.jsonc`)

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

## Comportamiento y Garantías del Prompt

* **Salida Determinista (`temperature: 0.1`):** Minimiza la variabilidad para títulos limpios y consistentes.
* **Espejo de Idioma:** Responde automáticamente en el idioma principal de la conversación de entrada (español, inglés, etc.).
* **Preservación de Identificadores:** Mantiene intactos y sin traducir rutas de archivos, comandos, variables y mensajes de error.
* **Cero Relleno Conversacional:** Devuelve únicamente el título o resumen solicitado.
