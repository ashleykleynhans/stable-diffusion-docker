#!/usr/bin/env bash

cd /workspace/kohya_ss
source /venvs/kohya_ss/bin/activate
git checkout master
git pull
git submodule update --init --recursive
uv sync --no-dev --no-install-project --no-editable \
    --no-install-package xformers
