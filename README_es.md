# Linly-Talker-Stream: sistema conversacional de humanos digitales en tiempo real

<div align="center">
<h1>Marco de humanos digitales interactivo, full-duplex y de baja latencia</h1>

[![made_with_love](https://img.shields.io/badge/hecho_con-%E2%9D%A4-red?style=for-the-badge&labelColor=orange)](https://github.com/Kedreamix/Linly-Talker-Stream)
![Python](https://img.shields.io/badge/Python-3.10%2B-3776AB?style=for-the-badge&logo=python&logoColor=white)
![PyTorch](https://img.shields.io/badge/PyTorch-2.5-EE4C2C?style=for-the-badge&logo=pytorch&logoColor=white)
![WebRTC](https://img.shields.io/badge/WebRTC-tiempo_real-5A29E4?style=for-the-badge&logo=webrtc&logoColor=white)
![Vue](https://img.shields.io/badge/Vue-3-42b883?style=for-the-badge&logo=vuedotjs&logoColor=white)
![Vite](https://img.shields.io/badge/Vite-frontend-646CFF?style=for-the-badge&logo=vite&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-compatible-2496ED?style=for-the-badge&logo=docker&logoColor=white)

<img src="assets/linly_logo.png" /><br>

[🇬🇧 **English**](./README.md) | [🇨🇳 **简体中文**](./README_zh.md) | [🇪🇸 **Español**](./README_es.md)

</div>

## Stack tecnológico

| Capa | Tecnologías |
|---|---|
| Backend | Python 3.10+, aiohttp, aiortc, uv |
| Frontend | Vue 3, Vite |
| Comunicación | WebRTC, streaming de audio y vídeo |
| IA conversacional | ASR, LLM, TTS |
| Reconocimiento de voz | Whisper, FunASR, reconocimiento del navegador |
| Síntesis de voz | edge-tts, Azure TTS, GPT-SoVITS, CosyVoice |
| Avatares | Wav2Lip, MuseTalk, ER-NeRF, TalkingGaussian |
| Contenedores | Docker, Docker Compose, Nginx |

## Noticias

**Actualización 2026.02** 📆

- Se publicó **Linly-Talker-Stream**, la versión con arquitectura de streaming en tiempo real de [Linly-Talker](https://github.com/Kedreamix/Linly-Talker). Sobre la pila multimodal original, incorpora **transporte WebRTC en tiempo real y una canalización de streaming** para interacción audiovisual de baja latencia y una experiencia conversacional full-duplex.

---

<details>
<summary>Tabla de contenidos</summary>

- [Noticias](#noticias)
- [Introducción](#introducción)
- [Demos y demostración](#demos-y-demostración)
- [Hoja de ruta](#hoja-de-ruta-todo)
- [Características principales](#características-principales)
- [Estructura del proyecto](#estructura-del-proyecto)
- [Canalización de interacción en tiempo real](#canalización-de-interacción-en-tiempo-real)
- [Requisitos](#requisitos)
- [Inicio rápido recomendado](#inicio-rápido-recomendado)
- [Instalación manual con Wav2Lip](#instalación-manual-con-wav2lip)
- [Métodos de inicio](#métodos-de-inicio)
- [Configuración](#configuración)
- [Preajustes de configuración](#preajustes-de-configuración)
- [Modelos y datos](#modelos-y-datos)
- [API del backend](#api-del-backend)
- [Preguntas frecuentes](#preguntas-frecuentes)
- [Referencias](#referencias)
- [Agradecimientos](#agradecimientos)
- [Licencia](#licencia)
- [Historial de estrellas](#historial-de-estrellas)

</details>

## Introducción

### ¿Por qué Linly-Talker-Stream?

Linly-Talker-Stream es la **versión con arquitectura de streaming en tiempo real** de [Linly-Talker](https://github.com/Kedreamix/Linly-Talker). Actualiza las preguntas y respuestas tradicionales por turnos y las convierte en un sistema conversacional full-duplex más natural:

- 🎤 **Escuchar mientras se habla**: la voz del usuario y la reproducción del avatar pueden ejecutarse en paralelo.
- ⚡ **Transporte de baja latencia**: transmisión audiovisual en tiempo real mediante WebRTC.
- ✋ **Interrupciones y barge-in**: ritmo conversacional más natural.
- 🧩 **Canalización multimodal modular**: los módulos ASR, LLM, TTS y Avatar pueden reemplazarse y ampliarse.

Si quieres crear asistentes de IA, recepcionistas digitales, guías interactivas o sesiones de preguntas y respuestas en vivo, este proyecto puede servir como base práctica de ingeniería para interacción en tiempo real.

> Además de la canalización multimodal de Linly-Talker (ASR / LLM / TTS / Avatar), este proyecto toma como referencia [LiveTalking](https://github.com/lipku/LiveTalking) para el diseño de comunicación en tiempo real y realiza una **refactorización de la canalización de streaming**. Se planea continuar optimizándolo.

## Demos y demostración

> [!NOTE]
>
> - Vídeo de demostración de Linly-Talker: https://www.bilibili.com/video/BV1rN4y1a76x/
> - Vídeo de demostración de Linly-Talker-Stream: **TODO (pendiente de añadir)**

Linly-Talker-Stream está diseñado como la «versión de streaming en tiempo real», reutilizando y ampliando las capacidades multimodales de [Linly-Talker](https://github.com/Kedreamix/Linly-Talker):

- Proyecto: [Linly-Talker](https://github.com/Kedreamix/Linly-Talker)
- Si este proyecto te resulta útil, considera darle una estrella a [**Linly-Talker**](https://github.com/Kedreamix/Linly-Talker) para apoyar el desarrollo original.

**Arquitectura del sistema**

![Arquitectura de Linly-Talker](assets/HOI_en.png)

**Vista previa de la interfaz web**

![Linly-Talker Stream](assets/linly_web_en.png)

## Hoja de ruta (TODO)

- [ ] Introducir **Omni-multimodalidad**, evolucionando desde `ASR + LLM + TTS` hacia una canalización completa de extremo a extremo.
- [ ] Añadir **VAD** en el servidor para mejorar la detección de final de voz, las interrupciones y la estabilidad del control de turnos.

> [!IMPORTANT]
> Este proyecto está en desarrollo activo. Se agradecen las solicitudes de incorporación y los issues.

## Características principales

- **Reproducción de streaming en tiempo real mediante WebRTC**, con baja latencia en el navegador.
- **Interacción full-duplex disponible**: permite hablar y escuchar simultáneamente. La implementación actual depende principalmente del **reconocimiento de voz del navegador** (incluye VAD y detección de final de voz) para detectar y transcribir el habla del usuario, mientras el avatar transmite continuamente audio y vídeo mediante WebRTC.
- **Motores de avatar intercambiables** mediante configuración:
  - `wav2lip` (2D)
  - `musetalk` (2D)
  - `ernerf` (3D)
  - `talkinggaussian` (3D)
- **Arquitectura modular** con dependencias aisladas para instalación bajo demanda y ampliación.

---

## Estructura del proyecto

```text
Linly-Talker-Stream/
├── pyproject.toml                    # Configuración raíz (dependencias principales)
├── config/                           # Archivos de configuración (YAML)
├── scripts/                          # Instalación del entorno / scripts de inicio
├── models/                           # Pesos de los modelos
├── data/                             # Recursos de avatares / archivos grabados
├── web/                              # Frontend Vue
└── src/
    ├── server/                       # Backend (WebRTC + API)
    ├── asr/                          # Motores de reconocimiento de voz
    ├── llm/                          # Adaptadores de LLM
    ├── tts/                          # Motores de síntesis de voz
    └── avatars/                      # Motores de avatar (2D/3D)
```

### Canalización de interacción en tiempo real

1. El navegador captura el micrófono y la cámara.
2. La voz entra en la canalización ASR y de conversación.
3. El LLM genera el texto de respuesta.
4. El TTS genera el flujo de voz sintetizada.
5. El motor del avatar sincroniza los labios y renderiza el vídeo.
6. WebRTC devuelve el flujo generado al navegador en tiempo real.

---

## Requisitos

- **Python**: 3.10+
- **Node.js**: 16+
- **uv**: gestor de paquetes recomendado para Python ([documentación de instalación](https://docs.astral.sh/uv/getting-started/installation/))
- **Navegador**: Chrome / Edge recomendados (el acceso remoto al micrófono normalmente requiere HTTPS)

---

## Inicio rápido recomendado

```bash
# 1) Clonar el repositorio
git clone https://github.com/Kedreamix/Linly-Talker-Stream.git
cd Linly-Talker-Stream

# 2) Preparar el entorno automáticamente (instala uv, crea .venv e instala dependencias)
bash scripts/setup-env.sh wav2lip

# 3) Configurar la clave API (por defecto usa la interfaz Qwen-plus de Alibaba Cloud Bailian)
export DASHSCOPE_API_KEY="tu_clave_api"

# 4) Iniciar el backend y el frontend
bash scripts/start-all.sh config/config_wav2lip.yaml
```

Abrir en el navegador: `http://localhost:3000`

> **Notas**
> - Avatares compatibles: `wav2lip`, `musetalk`, `ernerf`, `talkinggaussian`
> - Solicitud de clave API DashScope: [consola de Alibaba Cloud Bailian](https://bailian.console.aliyun.com) (cuota gratuita disponible)
> - Para instalar uv / Node.js, consulta [FAQ.md](./FAQ.md)

---

## Instalación manual con Wav2Lip

```bash
# Dependencias del backend
uv venv --python 3.10.19
uv sync
uv pip install -e src/avatars/wav2lip/

# Dependencias del frontend
cd web && npm install && cd ..

# Variable de entorno
export DASHSCOPE_API_KEY="tu_clave_api"

# Iniciar servicios
bash scripts/start-all.sh config/config_wav2lip.yaml
```

### Generar certificados HTTPS (recomendado)

El acceso remoto al micrófono requiere HTTPS:

```bash
bash scripts/create_ssl_certs.sh
```

Después establece `app.ssl: true` en la configuración y accede mediante `https://localhost:3000`.

### Instalar otros módulos de avatar

```bash
# TalkingGaussian
uv pip install -e src/avatars/talkinggaussian/
uv pip install -e src/avatars/talkinggaussian/submodules/diff-gaussian-rasterization/ --no-build-isolation
uv pip install -e src/avatars/talkinggaussian/submodules/simple-knn/ --no-build-isolation
uv pip install -e src/avatars/talkinggaussian/gridencoder/ --no-build-isolation

# MuseTalk (requiere dependencias adicionales y posprocesamiento)
uv pip install chumpy==0.70 --no-build-isolation
uv pip install -e src/avatars/musetalk/
uv run mim install mmengine
uv run mim install mmcv==2.2.0 --no-build-isolation
uv run mim install mmdet==3.1.0
uv run mim install mmpose==1.3.2
bash scripts/post_musetalk_install.sh
```

## Métodos de inicio

### A. Iniciar backend y frontend por separado

```bash
# Backend
bash scripts/start-backend.sh config/config_wav2lip.yaml
# o
uv run python src/server/app.py --config config/config_wav2lip.yaml

# Frontend
bash scripts/start-frontend.sh config/config_wav2lip.yaml
```

### B. Iniciar con un solo comando

```bash
bash scripts/start-all.sh config/config_wav2lip.yaml
```

Puertos predeterminados:

- Backend: `http://localhost:8010`
- Frontend: `http://localhost:3000`

---

## Configuración

Todas las configuraciones están en `config/*.yaml`. Campos habituales:

- `app.listenport`: puerto del backend (predeterminado `8010`)
- `app.ssl`: habilitar HTTPS (recomendado para grabaciones remotas)
- `model.type`: tipo de avatar (`wav2lip` / `musetalk` / `ernerf` / `talkinggaussian`)
- `tts.type`: motor TTS (`edgetts`, `azuretts`, `gpt-sovits`, `cosyvoice`, etc.)
- `asr.mode`: `browser` (recomendado) / `server` / `auto`
- `llm.*`: configuración del LLM (por defecto usa Qwen-plus en DashScope)

Lectura predeterminada de la configuración:

```bash
export DASHSCOPE_API_KEY="TU_CLAVE"
```

> ⚠️ **Importante**: las funciones de LLM requieren una clave API de [Alibaba Cloud Bailian](https://bailian.console.aliyun.com), que ofrece una cuota gratuita.

## Preajustes de configuración

El repositorio incluye preajustes listos para usar con instalación modular:

| Estado | Archivo de configuración | Tipo de avatar | 2D/3D | Comando de instalación |
|---|---|---|---|---|
| ✅ | `config/config_wav2lip.yaml` | wav2lip | 2D | `bash scripts/setup-env.sh wav2lip` |
| ✅ | `config/config_musetalk.yaml` | musetalk | 2D | `bash scripts/setup-env.sh musetalk` |
| ✅ | `config/config_talkinggaussian.yaml` | talkinggaussian | 3D | `bash scripts/setup-env.sh talkinggaussian` |
| ⬜ | `config/config_ernerf.yaml` | ernerf | 3D | `bash scripts/setup-env.sh ernerf` |

Procedimiento recomendado para cambiar de motor:

1. Instala el módulo de avatar correspondiente.
2. Inicia con el archivo `config/config_*.yaml` coincidente.
3. Verifica las rutas de modelos y recursos en la configuración.

## Modelos y datos

### Descarga rápida

| Avatar | Tipo | Método de descarga |
|---|---|---|
| **Wav2Lip** | 2D | Descarga `wav2lip256.pth` y `wav2lip256_avatar1.tar.gz` desde [Quark Drive](https://pan.quark.cn/s/83a750323ef0) (procedente de [LiveTalking](https://github.com/lipku/LiveTalking)) |
| **MuseTalk** | 2D | `bash scripts/download_musetalk_weights.sh` |
| **TalkingGaussian** | 3D | 🔗 Pendiente |
| **ER-NeRF** | 3D | 🔗 Pendiente |

**Instrucciones de colocación**

```bash
# Wav2Lip
# 1. Cambia el nombre wav2lip256.pth a wav2lip.pth y colócalo en models/
# 2. Extrae wav2lip256_avatar1.tar.gz en data/avatars/

# MuseTalk (descarga automática en la ruta correcta)
bash scripts/download_musetalk_weights.sh

# TalkingGaussian
# Extrae talkinggaussian_obama.tar.gz en data/avatars/
```

> 💡 **Uso avanzado**: para recursos personalizados, detalles de directorios y rutas de configuración, consulta [FAQ.md](./FAQ.md).

---

## API del backend

Principales endpoints (consulta `src/server/server.py`):

- `POST /offer`: negociación WebRTC mediante SDP
- `POST /human`: diálogo textual (`type=chat` llama al LLM y `type=echo` reproduce texto)
- `POST /asr`: carga de audio → ASR → LLM → reproducción del avatar
- `POST /humanaudio`: carga de un archivo de audio para hablar con el avatar
- `POST /record`: iniciar/detener grabaciones
- `GET /download/{filename}`: descargar archivos grabados
- `GET /health`: comprobación de estado

## Preguntas frecuentes

Consulta [FAQ.md](./FAQ.md).

---

## Referencias

- Backend WebRTC: [aiortc](https://github.com/aiortc/aiortc) + [aiohttp](https://github.com/aio-libs/aiohttp)
- Frontend: [Vue 3](https://vuejs.org/) + [Vite](https://vitejs.dev/)
- Voz: [Whisper](https://github.com/openai/whisper), [FunASR](https://github.com/alibaba-damo-academy/FunASR), [edge-tts](https://github.com/rany2/edge-tts)
- Control de avatares: [Wav2Lip](https://github.com/Rudrabha/Wav2Lip), [MuseTalk](https://github.com/TMElyralab/MuseTalk), [ER-NeRF](https://github.com/Fictionarry/ER-NeRF), [TalkingGaussian](https://github.com/Fictionarry/TalkingGaussian)
- Sistemas interactivos: [Linly-Talker](https://github.com/Kedreamix/Linly-Talker), [LiveTalking](https://github.com/lipku/LiveTalking), [OpenAvatarChat](https://github.com/HumanAIGC-Engineering/OpenAvatarChat)

También puedes consultar [Linly-Talker](https://github.com/Kedreamix/Linly-Talker) y [LiveTalking](https://github.com/lipku/LiveTalking) para obtener contexto adicional.

## Agradecimientos

- [LiveTalking](https://github.com/lipku/LiveTalking): proporcionó excelentes referencias para canalizaciones de streaming de avatares y WebRTC en tiempo real; este repositorio refactoriza y amplía ese diseño.
- [Linly-Talker](https://github.com/Kedreamix/Linly-Talker): sistema multimodal original integrado en esta versión de streaming en tiempo real.

## Licencia

Este repositorio utiliza la **Licencia Apache 2.0** (coherente con [LiveTalking](https://github.com/lipku/LiveTalking)).

> [!CAUTION]
> Cumple las leyes y regulaciones locales al usar o desplegar este proyecto (derechos de autor, privacidad, protección de datos, etc.).

Consulta `LICENSE` y `NOTICE` para más detalles.

## Historial de estrellas

[![Gráfico de estrellas](https://api.star-history.com/svg?repos=Kedreamix/Linly-Talker-Stream&type=Date)](https://star-history.com/#Kedreamix/Linly-Talker-Stream&Date)
