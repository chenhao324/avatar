# Linly-Talker-Stream Docker Deployment Guide

This guide explains how to deploy Linly-Talker-Stream using Docker and Docker Compose.

## Prerequisites

- Docker 20.10+
- Docker Compose 2.0+
- Minimum 4GB RAM (8GB recommended)
- Minimum 2 CPU cores (4+ recommended)

## Quick Start

### 1. Clone and Prepare

```bash
git clone https://github.com/Kedreamix/Linly-Talker-Stream.git
cd Linly-Talker-Stream
```

### 2. Set Environment Variables

Create a `.env` file for environment variables:

```bash
# .env file
DASHSCOPE_API_KEY=your_api_key_here
CONFIG_FILE=config/config_wav2lip.yaml
SSL_ENABLED=false
```

### 3. Build and Run

```bash
# Build and start the container
docker-compose up -d

# View logs
docker-compose logs -f

# Access the application
# Frontend: http://localhost:3000
# Backend API: http://localhost:8010
```

## Configuration Options

### Avatar Selection

Choose which avatar engine to build into the container:

```bash
# Build with specific avatar (default: wav2lip)
docker build --build-arg AVATAR=musetalk -t linly-talker-stream .

# Or with docker-compose
echo "AVATAR=musetalk" >> .env
docker-compose up -d
```

Supported avatars:
- `wav2lip` (default) - 2D lip-sync
- `musetalk` - 2D talking avatar
- `talkinggaussian` - 3D Gaussian splatting
- `ernerf` - 3D neural rendering

### Environment Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `DASHSCOPE_API_KEY` | (none) | Required for LLM functionality |
| `CONFIG_FILE` | `config/config_wav2lip.yaml` | Configuration file to use |
| `SSL_ENABLED` | `false` | Enable SSL certificate generation |

### Docker Compose Overrides

Create `docker-compose.override.yml` for custom settings:

```yaml
version: '3.8'
services:
  linly-talker-stream:
    environment:
      - DASHSCOPE_API_KEY=your_key_here
    volumes:
      - /path/to/models:/app/models:rw
      - /path/to/data:/app/data:rw
    deploy:
      resources:
        limits:
          memory: 16G
          cpus: '8.0'
```

## Production Deployment

### With Nginx Reverse Proxy

```bash
# Enable production profile
docker-compose --profile production up -d

# Access via Nginx
# HTTP: http://localhost
# HTTPS: https://localhost
```

### SSL Configuration

1. Place your SSL certificates in `ssl_certs/`:
   - `ssl_certs/localhost.crt` - Certificate
   - `ssl_certs/localhost.key` - Private key

2. Enable SSL in `.env`:
   ```bash
   SSL_ENABLED=true
   ```

3. Use the production profile:
   ```bash
   docker-compose --profile production up -d
   ```

## Data Persistence

### Models and Data

The following directories are mounted as volumes for persistence:

- `./models:/app/models` - Model weights
- `./data:/app/data` - Avatar assets and recordings
- `./ssl_certs:/app/ssl_certs` - SSL certificates

### Backup Strategy

```bash
# Backup models and data
docker run --rm -v $(pwd)/models:/source -v $(pwd)/backup:/backup \
    alpine tar czf /backup/models-$(date +%Y%m%d).tar.gz -C /source .

# Restore from backup
docker run --rm -v $(pwd)/models:/target -v $(pwd)/backup:/backup \
    alpine tar xzf /backup/models-20240101.tar.gz -C /target
```

## Troubleshooting

### Common Issues

1. **Memory Issues**:
   ```bash
   # Increase Docker memory limit
   # Edit ~/.docker/daemon.json
   {
     "default-shm-size": "1gb",
     "memory": "8g"
   }
   ```

2. **GPU Acceleration** (if available):
   ```yaml
   # docker-compose.yml
   deploy:
     resources:
       reservations:
         devices:
           - driver: nvidia
             count: 1
             capabilities: [gpu]
   ```

3. **Port Conflicts**:
   ```yaml
   # docker-compose.override.yml
   ports:
     - "8080:8010"  # Change host port
     - "3001:3000"
   ```

### Debug Mode

```bash
# Run container in interactive mode
docker-compose run --rm linly-talker-stream bash

# Check logs
docker-compose logs --tail=100 linly-talker-stream

# Health check
curl http://localhost:8010/health
```

## Performance Tuning

### Resource Limits

Adjust based on your hardware:

```yaml
# docker-compose.yml
deploy:
  resources:
    limits:
      memory: 8G    # Adjust based on model size
      cpus: '4.0'   # Adjust based on CPU cores
    reservations:
      memory: 2G
      cpus: '1.0'
```

### Model Optimization

For production, consider:

1. **Pre-download models** in Dockerfile
2. **Use smaller models** for faster inference
3. **Enable GPU acceleration** if available

## Security Considerations

1. **Non-root user**: Container runs as non-root user
2. **Volume permissions**: Proper ownership for mounted volumes
3. **SSL encryption**: Enable HTTPS for production
4. **API key protection**: Use environment variables, not hardcoded values
5. **Network isolation**: Use Docker networks for microservices

## Monitoring

### Health Checks

```bash
# Container health status
docker inspect --format='{{json .State.Health}}' linly-talker-stream

# Application health endpoint
curl http://localhost:8010/health
```

### Resource Monitoring

```bash
# Container resource usage
docker stats linly-talker-stream

# View logs
docker-compose logs -f --tail=50
```

## Updating

```bash
# Pull latest code
git pull origin main

# Rebuild and restart
docker-compose down
docker-compose build --no-cache
docker-compose up -d
```

## Support

For issues and questions:
1. Check the main README.md
2. Review application logs: `docker-compose logs`
3. Check the project's GitHub issues
4. Ensure all prerequisites are met

## License

This deployment configuration is provided under the same Apache 2.0 license as the main project.
