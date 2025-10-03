FROM ubuntu:22.04

# Install build tools
RUN apt-get update && \
    apt-get install -y build-essential && \
    rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy source code
COPY main.c .

# Build
RUN gcc main.c -o hello

# Default command when container runs
CMD ["./hello"]


