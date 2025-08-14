# Claude Code Configuration

## Environment Setup

This project is configured to run Claude Code within a Docker container while utilizing an MCP (Model Context Protocol) server running on the host system for specific command execution.

## MCP Server Integration

### Overview
An MCP server is running on the host system to handle Docker and Docker Compose commands. This allows Claude Code (running in a container) to execute Docker commands on the host system through the MCP server.

### MCP Server Configuration
- **Host**: The MCP server runs on the host system
- **Purpose**: Execute Docker-related commands outside the container
- **Communication**: Claude Code connects to the MCP server for specific command types

## Command Routing

### Commands Handled by MCP Server
The following commands should be routed through the MCP server instead of being executed directly in the container:

- `docker` - All Docker CLI commands
- `docker-compose` - All Docker Compose commands
- `docker compose` - Modern Docker Compose syntax

### Example Commands
```bash
# These commands will be routed to the MCP server:
docker ps
docker build -t myapp .
docker run -d --name mycontainer myapp
docker-compose up -d
docker-compose down
docker compose logs
```

### Local Commands
All other commands will be executed locally within the Claude Code container:
```bash
# These run locally in the container:
ls
cat package.json
npm install
python script.py
git status
```

## Docker Environment Details

### Container Setup
- Claude Code runs inside a Docker container
- The container has limited access to the host Docker daemon
- MCP server provides secure access to host Docker commands

### Host Integration
- MCP server runs on host system with full Docker access
- Enables container orchestration from within Claude Code
- Maintains security boundaries between container and host

## Usage Instructions

### For Claude Code
When you need to execute Docker commands:
1. Use standard Docker CLI syntax
2. Commands will be automatically routed to the MCP server
3. Results will be returned as if executed locally

### Supported Operations
- Container management (start, stop, restart)
- Image operations (build, pull, push)
- Compose orchestration (up, down, logs)
- Network and volume management
- Docker system information and cleanup

## Security Considerations

### Access Control
- MCP server provides controlled access to Docker daemon
- Container cannot directly access host Docker socket
- Commands are filtered and validated through MCP protocol

### Isolation
- Claude Code container remains isolated from host system
- Only Docker commands are routed to host
- File system access remains containerized

## Troubleshooting

### MCP Server Connection
If Docker commands fail:
1. Verify MCP server is running on host
2. Check network connectivity from container to host
3. Ensure MCP server has Docker daemon access

### Command Execution
- Docker commands should work transparently
- Non-Docker commands execute in container
- Check logs if command routing seems incorrect

## Configuration Examples

### Docker Operations
```bash
# Build an image
docker build -t webapp .

# Run a container
docker run -d -p 8080:8080 webapp

# Check running containers
docker ps
```

### Docker Compose Operations
```bash
# Start services
docker-compose up -d

# View logs
docker-compose logs -f webapp

# Stop services
docker-compose down
```

## Best Practices

### When to Use Docker Commands
- Building and managing containers
- Orchestrating multi-container applications
- Managing Docker networks and volumes
- Monitoring container status and logs

### When to Use Local Commands
- File operations within the project
- Running build tools and scripts
- Git operations
- Installing dependencies

## Notes for Claude Code

- Always use the MCP server for Docker and Docker Compose commands
- The MCP server provides full Docker functionality from the host system
- Local file system operations should be performed within the container
- Docker commands will have access to host Docker daemon through MCP server
- Use standard Docker CLI syntax - the MCP routing is transparent

## Environment Variables

The following environment variables may be relevant for MCP server communication:
- `MCP_SERVER_HOST` - Host system IP/hostname
- `MCP_SERVER_PORT` - MCP server port
- `DOCKER_HOST` - Routed through MCP server for Docker commands

## Architecture

```
┌─────────────────┐    Docker Commands    ┌──────────────┐
│ Claude Code     │ ──────────────────────▶│ MCP Server   │
│ (Container)     │                        │ (Host)       │
│                 │◀──────────────────────▶│              │
│ - Local Commands│    Command Results     │ - Docker CLI │
│ - File Ops      │                        │ - Compose    │
│ - Build Tools   │                        │ - Host Access│
└─────────────────┘                        └──────────────┘
                                                   │
                                                   ▼
                                           ┌──────────────┐
                                           │ Docker Daemon│
                                           │ (Host)       │
                                           └──────────────┘
```

This configuration allows you to work with Docker containers and orchestration while maintaining the benefits of running Claude Code in a controlled container environment.