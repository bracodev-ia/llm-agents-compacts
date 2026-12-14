# Krypton (`Kr #36`) — `bracodev/agents-compact:krypton`

[English](README.md) | **Español** | [← Volver al inicio](../README.es.md)

Perfil de máxima capacidad de **Ollama** diseñado para **`compaction` profunda** de sesiones de ingeniería complejas y multi-archivo manteniendo un techo estricto de **16 GB de RAM** (`~12.0 – 14.5 GB` reales con caché KV en `q8_0`).

> **Modelo Base de Referencia:** `gemma4:12b` (Google — Términos de Uso de Gemma)

---

## Especificaciones Técnicas

| Propiedad                      | Valor                                     |
| :----------------------------- | :---------------------------------------- |
| **Etiqueta Ollama**            | `bracodev/agents-compact:krypton`         |
| **Elemento / N.º Atómico**     | Kriptón (`Kr` / `#36`)                    |
| **Modelo Base (Referencia)**   | `gemma4:12b`                              |
| **Versión Mínima de Ollama**   | `>= 0.34.0`                               |
| **Contexto (`num_ctx`)**       | `32768` tokens (32K)                      |
| **Salida Máx (`num_predict`)** | `2048` tokens                             |
| **Temperatura**                | `0.2`                                     |
| **RAM Real (`q8_0`)**          | **~12.0 – 14.5 GB**                       |
| **Roles Principales**          | `compaction` profunda, `summary` complejo |

---

## Instalación

### Mediante Instalador Rápido (`curl`)

~~~bash
# Usando bandera de elemento
curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh | bash -s -- -k

# O usando bandera de número atómico
curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh | bash -s -- -36
~~~

### Descarga Manual

~~~bash
# Descargar desde Ollama Hub
ollama pull bracodev/agents-compact:krypton
~~~

> **Importante en equipos con 16 GB de RAM:** Asegúrate de tener activos `OLLAMA_FLASH_ATTENTION=1` y `OLLAMA_KV_CACHE_TYPE=q8_0` antes de cargar una ventana de contexto de 32K en `gemma4:12b` para evitar uso excesivo de *swap* o cierre por OOM.

---

## Configuración en OpenCode (`opencode.jsonc`)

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

## Comportamiento y Garantías del Prompt

* **Máxima Densidad de Razonamiento:** Ideal para compactar migraciones arquitectónicas extensas, cambios de esquemas de bases de datos o depuraciones entre múltiples servicios sin perder restricciones críticas.
* **Espejo de Idioma:** Responde automáticamente en el idioma principal de la conversación de entrada.
* **Preservación de Identificadores:** Conserva intactos rutas de archivos, decisiones técnicas, comandos y errores pendientes.
* **Cero Relleno Conversacional:** Emite únicamente el resumen estructurado de compactación.
