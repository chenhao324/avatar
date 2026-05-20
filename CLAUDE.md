# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Linly-Talker-Stream is a real-time streaming digital human framework that enables full-duplex, low-latency interactive conversations with AI avatars. It's built on WebRTC for real-time communication and supports multiple avatar engines (2D and 3D).

## Common Commands

### Environment Setup
```bash
# Install environment with specific avatar engine (recommended)
bash scripts/setup-env.sh wav2lip
bash scripts/setup-env.sh musetalk
bash scripts/setup-env.sh talkinggaussian
bash scripts/setup-env.sh ernerf

# Manual environment setup
uv venv --python 3.10.19
uv sync
uv pip install -e src/avatars/wav2lip/  # or other avatar modules
```

### Running the Application
```bash
# Start both backend and frontend (recommended)
bash scripts/start-all.sh config/config_wav2lip.yaml

# Start backend only
bash scripts/start-backend.sh config/config_wav2lip.yaml
uv run python src/server/app.py --config config/config_wav2lip.yaml

# Start frontend only
bash scripts/start-frontend.sh config/config_wav2lip.yaml

# Start frontend manually
cd web && npm install && npm run dev
```

### HTTPS Setup (Required for Remote Microphone Access)
```bash
# Generate SSL certificates
bash scripts/create_ssl_certs.sh

# Then set app.ssl: true in config file and use https://localhost:3000
```

### Model Management
```bash
# Download MuseTalk weights
bash scripts/download_musetalk_weights.sh

# For Wav2Lip: place wav2lip.pth in models/ and extract avatar data to data/avatars/
# For TalkingGaussian: extract talkinggaussian_obama.tar.gz to data/avatars/
```

### Environment Variables
```bash
# Required for LLM functionality (get key from Alibaba Cloud Bailian)
export DASHSCOPE_API_KEY="your_api_key_here"
```

## Architecture Overview

### High-Level Structure
```
Linly-Talker-Stream/
├── pyproject.toml                    # Core dependencies and project config
├── config/                           # YAML configuration files
├── scripts/                          # Setup and startup scripts
├── models/                           # Model weights storage
├── data/                             # Avatar assets and recorded files
├── web/                              # Vue 3 frontend application
└── src/                              # Python backend source code
    ├── server/                       # WebRTC server and API endpoints
    ├── asr/                          # Speech recognition engines
    ├── llm/                          # Large language model adapters
    ├── tts/                          # Text-to-speech engines
    └── avatars/                      # Digital human avatar engines
```

### Real-Time Interaction Pipeline

1. **Input Capture**: Browser captures microphone/camera via WebRTC
2. **Speech Processing**: Audio routed to ASR engine (browser-based or server-side)
3. **Language Understanding**: LLM processes text and generates response
4. **Speech Synthesis**: TTS converts response text to audio
5. **Avatar Animation**: Avatar engine drives lip-sync and facial animation
6. **Stream Output**: WebRTC streams audio/video back to browser

### Key Components

- **WebRTC Server** (`src/server/`): Handles real-time communication, SDP negotiation, and media streaming
- **Avatar Factory** (`src/avatars/factory.py`): Manages different avatar engines (wav2lip, musetalk, ernerf, talkinggaussian)
- **Modular Pipeline**: ASR, LLM, TTS, and Avatar components are swappable via configuration
- **Configuration System**: YAML-based config with environment variable support

### Supported Avatar Engines

| Engine | Type | Installation Command |
|--------|------|---------------------|
| wav2lip | 2D | `uv pip install -e src/avatars/wav2lip/` |
| musetalk | 2D | Complex setup with MMPose/MMCV dependencies |
| talkinggaussian | 3D | Requires CUDA extensions compilation |
| ernerf | 3D | Neural rendering based |

### API Endpoints

- `POST /offer`: WebRTC SDP handshake
- `POST /human`: Text dialogue with LLM integration (supports conversation history)
- `POST /asr`: Audio upload → ASR → LLM → Avatar response
- `POST /humanaudio`: Direct audio file to avatar speech
- `POST /record`: Start/stop recording sessions
- `GET /download/{filename}`: Download recorded files
- `GET /health`: Health check endpoint

## Development Workflow

### Configuration Management

Primary config files in `config/` directory:
- `config_wav2lip.yaml`: 2D lip-sync avatar
- `config_musetalk.yaml`: 2D talking avatar
- `config_talkinggaussian.yaml`: 3D Gaussian splatting
- `config_ernerf.yaml`: 3D neural rendering

Key configuration sections:
- `app.*`: Server and SSL settings
- `model.*`: Avatar type and model paths
- `tts.*`: Text-to-speech engine selection (supports edge-tts, azuretts, gpt-sovits, cosyvoice)
- `asr.*`: Speech recognition settings
- `llm.*`: Language model configuration

### Adding New Features

1. **Avatar Engines**: Extend `src/avatars/base.py` and register in `src/avatars/factory.py`
2. **TTS Engines**: Add to `src/tts/` directory with standardized interface
3. **ASR Engines**: Implement in `src/asr/engines/` following base class pattern

### Testing and Debugging

- Default ports: Backend (8010), Frontend (3000)
- Enable SSL for microphone testing: `app.ssl: true`
- Reduce batch size in development: `model.batch_size: 8`
- Use browser ASR mode for easier testing: `asr.mode: browser`

### Dependencies and Package Management

- **Primary**: `uv` package manager (faster alternative to pip)
- **Core Dependencies**: PyTorch 2.5.0, aiortc, aiohttp, edge-tts
- **Avatar-Specific**: Additional dependencies per engine (see README)
- **Frontend**: Vue 3 + Vite in `web/` directory with conversation history and Markdown rendering

## Important Notes

- **API Keys**: LLM functionality requires DashScope API key from Alibaba Cloud
- **HTTPS**: Remote microphone access requires SSL certificates
- **GPU**: CUDA recommended for 3D avatars and faster processing
- **Modularity**: Each avatar engine has isolated dependencies for selective installation
- **Real-Time**: WebRTC enables sub-second latency for interactive conversations
- **Conversation History**: The system now supports conversation history tracking and Web Markdown rendering in the frontend
- **TTS Options**: Multiple TTS engines supported including CosyVoice API, edge-tts, azuretts, and gpt-sovits

## File Organization Conventions

- Source code uses relative imports from `src/`
- Configuration uses `${ENV_VAR}` syntax for environment variable substitution
- Avatar engines follow factory pattern with base class inheritance
- Server state managed through global `state` object in `src/server/state.py`
- Logging configured through `src/utils/logging.py`

This architecture enables rapid development of real-time AI avatar applications with pluggable components and scalable deployment options.
