FROM python:3.12-slim

# Install system tools you'll want inside the container
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    curl \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Install uv
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# Install cookiecutter as a uv tool, available globally
RUN uv tool install cookiecutter
ENV PATH="/root/.local/bin:${PATH}"

WORKDIR /workspace

CMD ["bash"]