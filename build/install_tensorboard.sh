#!/usr/bin/env bash
set -e

# Install tensorboard into its own venv to avoid polluting system-site-packages
python3 -m venv /venvs/tensorboard
source /venvs/tensorboard/bin/activate
# TensorFlow 2.15 has no Python 3.12 wheels, 2.16 is the first release that does
pip3 install tensorboard==2.16.2 tensorflow==2.16.2
pip3 cache purge
deactivate
