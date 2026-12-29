FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive \
    NODE_VERSION=16.20.2 \
    TZ=UTC

# Install minimal system dependencies needed to install Node.js and work with the repo
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    xz-utils \
    python3 \
    git \
    && rm -rf /var/lib/apt/lists/*

# Install Node.js 16 LTS from nodejs.org (supports both amd64 and arm64)
# Matches the repo's @types/node ^16 and react-scripts 5.0.0 environment.
RUN set -eux; \
    arch="$(dpkg --print-architecture)"; \
    case "${arch}" in \
      amd64) node_arch="x64" ;; \
      arm64) node_arch="arm64" ;; \
      *) echo "Unsupported architecture: ${arch}" >&2; exit 1 ;; \
    esac; \
    curl -fsSLO "https://nodejs.org/dist/v${NODE_VERSION}/node-v${NODE_VERSION}-linux-${node_arch}.tar.xz"; \
    tar -xJf "node-v${NODE_VERSION}-linux-${node_arch}.tar.xz" -C /usr/local --strip-components=1 --no-same-owner; \
    rm "node-v${NODE_VERSION}-linux-${node_arch}.tar.xz"; \
    node --version; \
    npm --version

WORKDIR /app

# Install npm dependencies inside the image so nothing needs to be installed on the host
COPY package.json package-lock.json ./
RUN npm ci

# Copy the application source (overridden by the bind mount during development)
COPY . .

EXPOSE 3000

CMD ["npm", "start"]
