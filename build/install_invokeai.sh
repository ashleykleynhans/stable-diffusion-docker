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

# Install torch and xformers
#
# These are installed explicitly rather than letting InvokeAI's dependency
# resolver pick them. Without a pin, pip resolves xformers>=0.0.28.post1 to
# the latest release (0.0.36), which requires torch>=2.10 and mslk. The mslk
# package on PyPI is only an empty placeholder, so xformers installs but
# xformers.ops.memory_efficient_attention is unavailable, breaking InvokeAI
# at startup:
#
#   AttributeError: xformers.ops.memory_efficient_attention ... because mslk
#   could not be imported: No module named 'mslk'
#
# Torch/xformers are pinned together here, both from ${INDEX_URL}, because
# xformers is tightly coupled to a specific torch release. 0.0.31.post1 is the
# matching xformers release for torch 2.7.1.
pip3 install --no-cache-dir --index-url ${INDEX_URL} torch==${INVOKEAI_TORCH_VERSION} torchvision torchaudio==${INVOKEAI_TORCH_VERSION}
pip3 install --no-cache-dir --index-url ${INDEX_URL} xformers==${INVOKEAI_XFORMERS_VERSION}

# Install InvokeAI
pip3 install InvokeAI[xformers]==${INVOKEAI_VERSION} --use-pep517
pip3 cache purge
deactivate
