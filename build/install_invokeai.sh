#!/usr/bin/env bash
set -e

# Create and activate venv
mkdir /InvokeAI
cd /InvokeAI
mkdir -p /venvs
python3 -m venv --system-site-packages /venvs/invokeai
source /venvs/invokeai/bin/activate

# Python 3.12 removed distutils and the system setuptools (59.6.0) predates
# 3.12 support, so install a current one into the venv before anything that
# imports pkg_resources.
pip3 install --upgrade --no-cache-dir "setuptools>=69" wheel

# Install torch
#
# Torch is installed explicitly rather than letting InvokeAI's dependency
# resolver pick it, from ${INDEX_URL} so the CUDA 12.8 build is used.
#
# xformers is deliberately not installed and InvokeAI is installed without the
# [xformers] extra. xformers has no supported memory_efficient_attention
# kernels on Blackwell GPUs (compute capability 12.x) on CUDA 12.8.
# InvokeAI treats xformers as optional (is_xformers_available()) and falls
# back to torch-sdp or sliced attention, matching the A1111 image.
pip3 install --no-cache-dir --index-url ${INDEX_URL} torch==${INVOKEAI_TORCH_VERSION} torchvision torchaudio==${INVOKEAI_TORCH_VERSION}

# Install InvokeAI
pip3 install InvokeAI==${INVOKEAI_VERSION} --use-pep517
pip3 cache purge
deactivate
