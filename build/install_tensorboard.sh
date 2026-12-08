#!/usr/bin/env bash
set -e

# Install tensorboard into its own venv to avoid polluting system-site-packages
python3 -m venv /venvs/tensorboard
source /venvs/tensorboard/bin/activate
# Python 3.12 venvs no longer include setuptools, and TensorBoard 2.16.2
# imports pkg_resources. Pin below 82.0.0, which removed pkg_resources.
pip3 install --no-cache-dir "setuptools<82"
# TensorFlow 2.15 has no Python 3.12 wheels, 2.16 is the first release that does
pip3 install tensorboard==2.16.2 tensorflow==2.16.2
pip3 cache purge
deactivate
