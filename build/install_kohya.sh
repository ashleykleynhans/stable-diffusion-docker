#!/usr/bin/env bash
set -e

# easygui, imported by the Kohya_ss GUI at startup, needs tkinter. The base
# image installs python3-tk for the distro Python only, so Python 3.12 from
# deadsnakes has no tkinter. Install the tk package for the running Python.
PYTHON_VERSION=$(python3 -c "import sys; print(f'{sys.version_info.major}.{sys.version_info.minor}')")
apt-get update
apt-get install -y --no-install-recommends "python${PYTHON_VERSION}-tk"
rm -rf /var/lib/apt/lists/*

# Clone the repo, checkout the version and the submodule
git clone https://github.com/bmaltais/kohya_ss.git /kohya_ss
cd /kohya_ss
git checkout ${KOHYA_VERSION}
mv /requirements* /kohya_ss/
git submodule update --init --recursive

# Create and source the venv
mkdir -p /venvs
python3 -m venv --system-site-packages /venvs/kohya_ss
source /venvs/kohya_ss/bin/activate

# Python 3.12 removed distutils and the system setuptools (59.6.0) predates
# 3.12 support, so it cannot be imported there. sd-scripts is installed with
# `-e`, which pip builds through the legacy setup.py path with build isolation
# disabled, so install setuptools into the venv first. Pin below 82.0.0
# because TensorBoard 2.16.2 still imports pkg_resources, which 82.0.0 removed.
pip3 install --upgrade --no-cache-dir "setuptools>=69,<82" wheel

# Install torch and xformers
pip3 install --no-cache-dir torch==${KOHYA_TORCH_VERSION} torchvision torchaudio --index-url ${INDEX_URL}
pip3 install --no-cache-dir xformers==${KOHYA_XFORMERS_VERSION} --index-url ${INDEX_URL}

# Install requirements and cleanup
pip3 install -r requirements_runpod.txt
pip3 install -r requirements.txt
# Installed here rather than from requirements.txt so the requirements files
# stay resolvable by Dependabot, which has no submodule checkout to install from.
pip3 install -e ./sd-scripts
pip3 cache purge
deactivate
