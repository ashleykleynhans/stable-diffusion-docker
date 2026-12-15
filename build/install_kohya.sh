#!/usr/bin/env bash
set -e

# Kohya_ss v27 and later require Python 3.11 (the repo pins >=3.11,<3.12) and are
# installed with uv from the pyproject.toml and uv.lock in the repo. The base
# image runs Python 3.12 for A1111, so install 3.11 alongside it and build the
# Kohya_ss venv from that interpreter. easygui, imported by the GUI at startup,
# needs tkinter, which is a separate package for each Python version.
PYTHON_VERSION="3.11"
apt-get update
apt-get install -y --no-install-recommends \
    "python${PYTHON_VERSION}" \
    "python${PYTHON_VERSION}-venv" \
    "python${PYTHON_VERSION}-dev" \
    "python${PYTHON_VERSION}-tk"
rm -rf /var/lib/apt/lists/*

# Clone the repo, checkout the version and the submodule
git clone https://github.com/bmaltais/kohya_ss.git /kohya_ss
cd /kohya_ss
git checkout ${KOHYA_VERSION}
git submodule update --init --recursive

# Kohya_ss v27 or later installs its dependencies with uv. Keep them in a
# Python 3.11 venv so the torch 2.11 and xformers 0.0.35 that Kohya_ss needs do
# not clash with the torch 2.7.1 that A1111, ComfyUI and InvokeAI share.
# Kohya_ss only publishes torch wheels for CUDA 12.8.
export UV_PROJECT_ENVIRONMENT=/venvs/kohya_ss
export VIRTUAL_ENV=/venvs/kohya_ss
export UV_LINK_MODE=copy
export UV_PYTHON_DOWNLOADS=0
export UV_INDEX="https://download.pytorch.org/whl/cu128"

mkdir -p /venvs
uv venv --python "${PYTHON_VERSION}" /venvs/kohya_ss

# Install the largest dependencies first so they get their own layer. Pin
# triton to the version that uv.lock resolves for the CUDA 12.8 build, otherwise
# this installs a newer release that `uv sync` then replaces. Recheck it when
# bumping KOHYA_VERSION.
uv pip install --no-deps \
    torch==2.11.0+cu128 \
    triton==3.6.0 \
    onnxruntime-gpu==1.26.0

uv sync --frozen --no-dev --no-install-project --no-editable

# Drop the uv cache, it is not needed at runtime
rm -rf /root/.cache/uv
