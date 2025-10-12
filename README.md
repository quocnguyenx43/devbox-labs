# DevBox Labs

Container Dev Box like docker-outside-of-docker. That allows we to use share Docker with Host. 
Container reuses host’s Docker daemon by mounting /var/run/docker.sock

```txt
devbox-labs/
├── .devcontainer/                     # GitHub Codespaces & VSCode Dev Container setup
│   ├── Dockerfile                     # Base Dockerfile for Codespaces environment
│   ├── devcontainer.json              # Configures Codespace/Remote Container
│   ├── postCreateCommand.sh           # Runs after Codespace creation
│   └── scripts/                       # Optional helper scripts for setup tasks
│       └── install-tools.sh
│
├── .github/
│   └── workflows/
│       └── build-and-push.yml         # CI/CD pipeline for Docker image builds
│
├── compose/                           # Local docker-compose setups
│   ├── docker-compose.base.yml
│   ├── docker-compose.codespace.yml
│   └── docker-compose.override.yml    # Optional local overrides
│
├── docker/                            # Modular Dockerfiles for each devbox flavor
│   ├── Dockerfile.base                # Base Ubuntu + Docker CLI
│   ├── Dockerfile.k8s                 # Adds Kind, Helm, kubectl
│   ├── Dockerfile.terraform           # Adds Terraform + cloud CLIs
│   ├── Dockerfile.full                # Base Ubuntu + Docker CLI
│   ├── Dockerfile.codespace           # Codespace-optimized image
│   └── README.md                      # (optional) per-image build notes
│
├── scripts/                           # Dev utilities for building/running images
│   ├── run-local.sh                   # Launch local devbox with mounted Docker socket
│   ├── build.sh                       # Build all or specific images
│   ├── push.sh                        # Push images to DockerHub
│   └── env-check.sh                   # Validate host environment
│
├── workspace/                         # Default mounted dev workspace (placeholder)
│   └── .gitkeep
│
├── .env.example                       # Template for environment variables
├── .env                               # Local environment configuration (gitignored)
├── .gitignore                         # Ignore build artifacts, secrets, etc.
├── LICENSE                            # Recommended: add MIT or Apache license
└── README.md                          # Project overview and usage guide
```

# Prebuilt Image
- https://hub.docker.com/repositories/quocnguyenx43

# References

- https://github.com/star3am/k3s-devcontainer
- https://github.com/devcontainers/features

