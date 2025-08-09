# LightTess Browser

A lightweight containerized solution for running Chromium and Microsoft Edge browsers with VNC capabilities. This project provides Docker containers that allow you to run browsers in isolated environments accessible via VNC.

## Available Containers

- **Chromium with VNC**: A containerized version of Chromium browser with VNC server
- **Microsoft Edge with VNC**: A containerized version of Microsoft Edge browser with VNC server

## Installation

### Prerequisites

- Docker installed on your system
- Docker Compose (optional, for easier container management)

### Building the Containers

1. For Chromium:

```bash
cd chromium-vnc
docker build -t lighttess-chromium .
```

1. For Microsoft Edge:

```bash
cd edge-vnc
docker build -t lighttess-edge .
```

### Running the Containers

1. Run Chromium container:

```bash
docker run -d -p 5901:5900 lighttess-chromium
```

1. Run Edge container:

```bash
docker run -d -p 5902:5900 lighttess-edge
```

## Connecting to Browsers

1. Use any VNC client to connect to:
   - Chromium: `localhost:5901`
   - Edge: `localhost:5902`

## License

[MIT License](LICENSE)
