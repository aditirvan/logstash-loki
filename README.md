# Logstash with Loki Output Plugin

This Docker image extends the official Logstash 9.1.0 with the logstash-output-loki plugin installed.

## Docker Image

- **Repository**: aditirvan/logstash-loki
- **Version**: 9.1.0

## Building and Pushing with GitHub Actions

This repository uses GitHub Actions to automatically build and push Docker images to Docker Hub.

### Setup Instructions

1. **Create GitHub Secrets**:
   - Go to your GitHub repository
   - Navigate to `Settings` → `Secrets and variables` → `Actions`
   - Click `New repository secret`
   - Add the following secrets:
     - `DOCKER_USERNAME`: Your Docker Hub username
     - `DOCKER_PASSWORD`: Your Docker Hub password or access token

2. **Manual Trigger**:
   - The workflow triggers automatically on push to `main` or `master` branches
   - To manually trigger, go to `Actions` tab → Select `Build and Push Docker Image` → Click `Run workflow`

### Workflow Details

The GitHub Actions workflow:
- Builds the Docker image using Docker Buildx
- Pushes two tags to Docker Hub:
  - `aditirvan/logstash-loki:9.1.0` (version-specific)
  - `aditirvan/logstash-loki:latest` (latest version)
- Uses build cache for faster subsequent builds

## Manual Docker Build

To build the image manually:

```bash
docker build -t aditirvan/logstash-loki:9.1.0 .
```

To push to Docker Hub:

```bash
docker login
docker push aditirvan/logstash-loki:9.1.0
```

## Usage

Run the container:

```bash
docker run -d \
  -p 5044:5044 \
  -v /path/to/config:/usr/share/logstash/config \
  aditirvan/logstash-loki:9.1.0