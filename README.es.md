# LLM Agents Compacts (`bracodev/agents-compact`)

[English](README.md) | **Español**

Colección de perfiles especializados de **Ollama** (`bracodev/agents-compact`) diseñados para tareas auxiliares de agentes de programación (**OpenCode**, Codex CLI, Cline, Roo Code, Pi, Hermes): generación instantánea de títulos de sesión (`title`), resúmenes estructurados (`summary`) y compactación de contexto (`compaction`), escalando de forma predecible desde **2 GB hasta un techo estricto de 16 GB de RAM**.

---

## Matriz Comparativa de Perfiles

| Etiqueta                                      | Contexto (`num_ctx`) | Salida (`num_predict`) |  RAM Real (`q8_0`)  | Escenario Ideal (`title` / `summary` / `compaction`)                                |
| :-------------------------------------------- | :------------------: | :--------------------: | :-----------------: | :---------------------------------------------------------------------------------- |
| [**`helium` (`#2`)**](helium/README.es.md)    |        `8192`        |         `256`          |  **~1.8 – 2.2 GB**  | **`title`** y resúmenes ultracortos (< 1 seg). Ideal para laptops con poca RAM/VPS. |
| [**`neon` (`#10`)**](neon/README.es.md)       |       `16384`        |         `1024`         |  **~3.5 – 4.2 GB**  | **`title` + `summary`** y compactación ligera para sesiones cortas o medianas.      |
| [**`argon` (`#18`)**](argon/README.es.md)     |       `32768`        |         `1536`         |  **~6.5 – 7.5 GB**  | **`summary` + `compaction` estándar** para sesiones largas con alta retención.      |
| [**`krypton` (`#36`)**](krypton/README.es.md) |       `32768`        |         `2048`         | **~12.0 – 14.5 GB** | **`compaction` profunda** para historiales complejos multi-archivo bajo 16 GB RAM.  |

> **Requisito:** Todos los perfiles requieren **Ollama `>= 0.34.0`**.

---

## Instalación Rápida (`curl`)

### Instalador Interactivo

~~~bash
curl -fsSL https://github.com/bracodev-ia/llm-agents-compacts/raw/main/install.sh | bash
~~~

### Descarga Manual en Ollama

~~~bash
# Descargar perfiles precompilados desde Ollama Hub
ollama pull bracodev/agents-compact:helium
ollama pull bracodev/agents-compact:neon
ollama pull bracodev/agents-compact:argon
ollama pull bracodev/agents-compact:krypton
~~~

---

## Optimización de Memoria (Techo < 16 GB RAM)

Para garantizar que la reserva de caché KV en ventanas de contexto de `16K` y `32K` se mantenga estrictamente dentro de los límites de RAM documentados, habilita estas variables de entorno en tu servicio de Ollama (`install.sh` puede aplicarlas automáticamente en `/etc/systemd/system/ollama.service.d/agents-compact-ram.conf` en sistemas Linux con `systemd`):

~~~bash
export OLLAMA_FLASH_ATTENTION=1
export OLLAMA_KV_CACHE_TYPE=q8_0
~~~

---

## Configuración Híbrida Recomendada en OpenCode (`opencode.jsonc`)

Combina **Helium** para títulos instantáneos con **Argon** (o **Krypton**) para resúmenes estructurados y compactación profunda de sesiones:

~~~jsonc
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
~~~

---

## Estructura del Repositorio

~~~text
llm-agents-compacts/
├── helium/
│   ├── Modelfile        # Definición Ollama para Helium (qwen2.5:1.5b)
│   ├── README.md        # Guía de Helium (Inglés)
│   └── README.es.md     # Guía de Helium (Español)
├── neon/
│   ├── Modelfile        # Definición Ollama para Neon (qwen2.5:3b)
│   ├── README.md        # Guía de Neon (Inglés)
│   └── README.es.md     # Guía de Neon (Español)
├── argon/
│   ├── Modelfile        # Definición Ollama para Argon (qwen3.5:4b)
│   ├── README.md        # Guía de Argon (Inglés)
│   └── README.es.md     # Guía de Argon (Español)
├── krypton/
│   ├── Modelfile        # Definición Ollama para Krypton (gemma4:12b)
│   ├── README.md        # Guía de Krypton (Inglés)
│   └── README.es.md     # Guía de Krypton (Español)
├── .editorconfig        # Reglas consistentes de formato
├── install.sh           # Instalador interactivo y por banderas vía curl
├── LICENSE              # Licencia Apache 2.0
├── NOTICE               # Atribuciones de modelos base
├── README.md            # Documentación principal (Inglés)
└── README.es.md         # Documentación principal (Español)
~~~

---

## Licencia y Atribuciones

* **Modelfiles, scripts y prompts:** Copyright © 2026 **Brayan Rincón (`bracodev`)**. Licenciado bajo **Apache License 2.0** (ver [`LICENSE`](LICENSE) and [`NOTICE`](NOTICE)).
* **Modelos Base:** Cada perfil hereda los términos de licencia de su modelo base subyacente (`Qwen2.5` y `Qwen3.5` bajo Apache 2.0, y `Gemma 4` bajo los Términos de Uso de Gemma).
