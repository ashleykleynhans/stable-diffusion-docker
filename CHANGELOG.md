# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [8.15.9] - 2027-01-02

### Updated

- Bump Kohya_ss to version v28.2.1

## [8.15.8] - 2026-12-31

### Updated

- Bump InvokeAI to version v7.0.2

## [8.15.7] - 2026-12-24

### Updated

- Bump ComfyUI to version v0.50.0

## [8.15.6] - 2026-12-22

### Added

- Allow extra A1111 command line arguments to be passed with the
  `A1111_EXTRA_ARGS` environment variable. The value is appended to the default
  arguments.

### Updated

- Build on A1111 base image `cu128-py312-1.10.1.post13`.

## [8.15.5] - 2026-12-22

### Added

- Include the LoRA Block Weight extension in the A1111 image, pinned to commit
  `d9a20b0`, so LoRA strengths can be set per U-Net block with the `lbw=`
  prompt syntax.

### Updated

- Build on A1111 base image `cu128-py312-1.10.1.post12`.

## [8.15.4] - 2026-12-22

### Updated

- Bump Kohya_ss to version v28.2.0

## [8.15.3] - 2026-12-19

### Updated

- Bump InvokeAI to version v7.0.1

## [8.15.2] - 2026-12-15

### Fixed

- Stop installing xformers for Kohya_ss as well, so no app ships it on CUDA
  12.8. The image now sets Kohya_ss' CrossAttention setting to `sdpa` in
  `config.toml` at startup and migrates an existing `xformers` value to `sdpa`.

## [8.15.1] - 2026-12-15

### Fixed

- Do not install xformers for ComfyUI and InvokeAI on CUDA 12.8. xformers has
  no supported `memory_efficient_attention` kernels on Blackwell GPUs
  (compute capability 12.x), so ComfyUI and InvokeAI use their built-in
  PyTorch attention instead, matching A1111. Kohya_ss still installs xformers
  because its GUI defaults to xformers for CrossAttention.

## [8.15.0] - 2026-12-15

### Updated

- Build on the Python 3.12 A1111 base image
  `ghcr.io/ashleykleynhans/a1111:cu128-py312-1.10.1.post11` with torch 2.11.0.
- Bump torch to 2.11.0 and xformers to 0.0.35 for ComfyUI and InvokeAI so that
  every app uses the same versions as Kohya_ss.

## [8.14.0] - 2026-12-15

### Updated

- Bump Kohya_ss to version v28.1.0
- Kohya_ss now installs with uv from the repo's `pyproject.toml` and `uv.lock`
  into a Python 3.11 venv at `/venvs/kohya_ss`, with torch 2.11.0 and xformers
  0.0.35. v27 removed the requirements files and only supports Python 3.11, so
  the venv no longer uses the system Python 3.12 site-packages. This requires an
  NVIDIA driver of R570 or newer. A1111, ComfyUI and InvokeAI stay on torch
  2.7.1.
- Kohya_ss v28 opens the new GUI by default. Run `gui.sh --classic` for the
  previous interface.

### Fixed

- Create a default Kohya_ss `config.toml` with
  `logging_dir = "/workspace/logs"` so that the Start Tensorboard button in the
  GUI and the TensorBoard on port 6006 both find the training logs.
- Keep the Kohya_ss GUI's own TensorBoard on `127.0.0.1` so it does not open a
  second public listener next to the image's TensorBoard.

## [8.13.3] - 2026-12-15

### Updated

- Bump ComfyUI to version v0.49.0

## [8.13.2] - 2026-12-10

### Updated

- Bump ComfyUI to version v0.48.0

## [8.13.1] - 2026-12-08

### Fixed

- Kohya_ss: install the tkinter package for the running Python version. The
  base image only ships tkinter for the distro Python, so on Python 3.12 the
  GUI failed at startup with `ImportError: Unable to find tkinter package`
  (and a misleading follow-on `ModuleNotFoundError: No module named
  'global_state'`) when easygui imported tkinter.
- Pin setuptools below 82.0.0 in the Kohya_ss and TensorBoard venvs.
  Setuptools 82.0.0 removed `pkg_resources`, which TensorBoard 2.16.2 still
  imports, so TensorBoard exited with `ModuleNotFoundError: No module named
  'pkg_resources'`.

## [8.13.0] - 2026-12-07

### Updated

- Bump InvokeAI to version v7.0.0.
- Bump torch to 2.7.1 and xformers to 0.0.31.post1 for A1111, Kohya_ss,
  ComfyUI and InvokeAI.
- Bump the base image to `cu128-py312-1.10.1.post9`, moving the image from
  Python 3.11 to Python 3.12 and from CUDA 12.4 to CUDA 12.8. InvokeAI 7.0.0
  requires Python >=3.12, and torch 2.7.1 is published for CUDA 12.6 and newer
  but not 12.4, so the CUDA version moves with the torch bump instead of
  installing cu126 wheels on a cu124 image.
- Bump TensorFlow and TensorBoard to 2.16.2 in the Kohya_ss and TensorBoard
  venvs, the first release with Python 3.12 wheels.
- Install a current setuptools into the Kohya_ss and InvokeAI venvs. Ubuntu's
  system setuptools 59.6.0 cannot be imported on Python 3.12, which broke
  `pip install -e ./sd-scripts`, since editable installs run `setup.py` with
  build isolation disabled.

## [8.12.18] - 2026-12-02

### Updated

- Bump ComfyUI to version v0.47.0

## [8.12.17] - 2026-11-19

### Fixed

- InvokeAI: pin torch to 2.7.1 and xformers to 0.0.31.post1 during installation.
  Leaving them unpinned let pip resolve xformers 0.0.36, which requires
  torch>=2.10 and the `mslk` package. `mslk` on PyPI is only an empty
  placeholder, so `xformers.ops.memory_efficient_attention` became
  unavailable and InvokeAI failed to start with
  `AttributeError: ... mslk could not be imported: No module named 'mslk'`.

## [8.12.16] - 2026-11-18

### Updated

- Bump ComfyUI to version v0.46.0

## [8.12.15] - 2026-11-11

### Updated

- Bump ComfyUI to version v0.45.0

## [8.12.14] - 2026-11-04

### Updated

- Bump ComfyUI to version v0.44.0

## [8.12.13] - 2026-11-03

### Updated

- Bump InvokeAI to version v6.14.4

## [8.12.12] - 2026-11-02

### Updated

- Bump InvokeAI to version v6.14.3

## [8.12.11] - 2026-10-27

### Updated

- Bump ComfyUI to version v0.43.0

## [8.12.10] - 2026-10-19

### Updated

- Bump ComfyUI to version v0.42.1

## [8.12.9] - 2026-10-16

### Updated

- Bump ComfyUI to version v0.41.0

## [8.12.8] - 2026-10-14

### Updated

- Bump ComfyUI to version v0.40.0

## [8.12.7] - 2026-10-06

### Updated

- Bump ComfyUI to version v0.39.0

## [8.12.6] - 2026-09-30

### Updated

- Bump ComfyUI to version v0.38.0

## [8.12.5] - 2026-09-28

### Updated

- Bump InvokeAI to version v6.14.2

## [8.12.4] - 2026-09-21

### Updated

- Bump ComfyUI to version v0.37.0

## [8.12.3] - 2026-09-16

### Updated

- Bump ComfyUI to version v0.36.0

## [8.12.2] - 2026-09-10

### Fixed

- Fixed: Extend the cu124 torch 2.6.0 `comfy-kitchen` patch (first added in 8.11.6 for `na.py`'s `kernel_size: list[int]` / `is_causal: list[bool]`) to cover all modules. comfy-kitchen 0.2.33 (pinned by ComfyUI v0.35.0) adds `sol_attn` with `sink_blocks: list[int]` / `sink_q: list[int]` which hits the same `infer_schema` failure (`Parameter sink_blocks has unsupported type list[int]`) as the `na3d` op. Now patches every `.py` under `comfy_kitchen` that uses `list[int]` / `list[bool]` (and `list[float]` / `list[str]` for future-proofing) to use `typing.List[...]` instead, keeping the package version unchanged so ComfyUI's compatibility check stays happy. Only runs on torch < 2.7 images (cu124, torch 2.6.0); cu128 images (torch 2.7.1) handle builtin generics natively and are left unpatched.

### Updated

- Bump ComfyUI to version v0.35.0

## [8.12.1] - 2026-09-06

### Updated

- Bump InvokeAI to version v6.14.1

## [8.12.0] - 2026-08-26

### Updated

- Bump ComfyUI to version v0.34.0
- Bump InvokeAI to version v6.14.0

## [8.11.8] - 2026-08-14

### Updated

- Bump ComfyUI to version v0.33.1
- Bump InvokeAI to version v6.13.8

## [8.11.7] - 2026-08-12

### Updated

- Bump ComfyUI to version v0.32.0

## [8.11.6] - 2026-08-11

### Fixed

- Fixed: ComfyUI crashing on startup with `Parameter kernel_size has unsupported type list[int]` from comfy-kitchen's na3d custom op. comfy-kitchen 0.2.28 (pinned by ComfyUI v0.31.0) uses builtin `list[int]`/`list[bool]` annotations, which torch 2.6.0 cannot infer. Patch the installed `na.py` to use `typing.List[...]` instead, keeping comfy-kitchen at 0.2.28 so ComfyUI's version-compatibility check is satisfied. The patch only runs on torch < 2.7 images.

### Updated

- Bump ComfyUI to version v0.31.0

## [8.11.5] - 2026-08-03

### Updated

- Bump ComfyUI to version v0.30.0

## [8.11.4] - 2026-07-31

### Updated

- Bump ComfyUI to version v0.29.2

## [8.11.3] - 2026-07-29

### Updated

- Bump ComfyUI to version v0.29.0

## [8.11.2] - 2026-07-22

### Changed

- chore: bump InvokeAI to 6.13.7 and release to 8.11.2

### Fixed

- fix: use git show comparison instead of broken regex for RELEASE change detection

### Updated

- Bump ComfyUI to version v0.28.0

## [8.11.0] - 2026-07-10

### Changed

- chore: Bump GitHub actions to latest versions

### Fixed

- fix: add Runpod proxy fixes to nginx config

### Updated

- Bump Kohya_ss to version v26.0.0

## [8.10.29] - 2026-07-09

### Added

- feat: add sbom and provenance attestations to docker build workflow

### Updated

- Bump Kohya_ss to version v25.2.2

## [8.10.28] - 2026-07-05

### Updated

- Bump InvokeAI to version v6.13.6

## [8.10.27] - 2026-07-05

### Added

- feat: also tag and push docker image as latest

### Changed

- chore: bump release to 8.10.27 and InvokeAI to v6.13.5

## [8.10.26] - 2026-07-01

### Fixed

- fix: Verify Docker image push using manifest inspect
- fix: Ensure Docker build triggers on RELEASE variable changes

### Updated

- Bump After Detailer extension from version v25.3.0 to version v26.2.0
- Bump ComfyUI to version v0.27.0

## [8.10.25] - 2026-06-23

### Fixed

- fix: pin numpy>=2.0,<2.8 to prevent scipy import crash

### Updated

- Bump ComfyUI to version v0.26.0

## [8.10.24] - 2026-06-18

### Updated

- Bump ComfyUI to version v0.25.1

## [8.10.23] - 2026-06-16

### Updated

- Bump ComfyUI to version v0.25.0

## [8.10.22] - 2026-06-04

### Updated

- Bump ComfyUI to version v0.24.0

## [8.10.21] - 2026-06-01

### Updated

- Bump ComfyUI to version v0.23.0, Bump InvokeAI to version v6.13.0

## [8.10.20] - 2026-05-21

### Updated

- Bump ComfyUI to version v0.22.0

## [8.10.19] - 2026-05-14

### Updated

- Bump ComfyUI to version v0.21.1

## [8.10.18] - 2026-05-11

### Updated

- Bump ComfyUI to version v0.21.0

## [8.10.17] - 2026-04-28

### Updated

- Bump ComfyUI to version v0.20.1

## [8.10.16] - 2026-04-17

### Updated

- Bump ComfyUI to version v0.19.3

## [8.10.15] - 2026-04-17

### Updated

- Bump ComfyUI to version v0.19.2

## [8.10.14] - 2026-04-16

### Updated

- Bump ComfyUI to version v0.19.1

## [8.10.13] - 2026-04-13

### Fixed

- fix(nginx): override Sec-Fetch-Site to unblock proxied ComfyUI access

### Updated

- Bump ComfyUI to version v0.19.0

## [8.10.12] - 2026-03-25

### Updated

- Bump ComfyUI to version v0.18.2

## [8.10.11] - 2026-03-23

### Updated

- Bump ComfyUI to version v0.18.1
- Bump InvokeAI to version v6.12.0
- Bump ComfyUI to version v0.18.0

## [8.10.8] - 2026-03-15

### Updated

- Bump ComfyUI to version v0.17.2

## [8.10.7] - 2026-03-13

### Updated

- Bump ComfyUI to version v0.17.1

## [8.10.6] - 2026-03-13

### Updated

- Bump ComfyUI to version v0.17.0

## [8.10.5] - 2026-03-08

### Updated

- Bump ComfyUI to version v0.16.4

## [8.10.4] - 2026-03-06

### Updated

- Bump ComfyUI to version v0.16.3
- Bump ComfyUI to version v0.16.1

## [8.10.2] - 2026-03-05

### Updated

- Bump ComfyUI to version v0.16.0

## [8.10.1] - 2026-02-27

### Changed

- Update default base image
- Install tensorboard into a venv so that it doesn't break system site packages impacting A1111 Web UI
- Use new base image tag

### Updated

- Bump base image
- Bump Python version to 3.11
- Bump ComfyUI to version v0.15.1
- Bump base image to version 1.10.1.post4

## [8.9.51] - 2026-02-25

### Updated

- Bump ComfyUI to version v0.15.0

## [8.9.50] - 2026-02-18

### Updated

- Bump ComfyUI to version v0.14.2
- Bump ComfyUI to version v0.14.1

## [8.9.49] - 2026-02-17

### Updated

- Bump ComfyUI to version v0.14.0

## [8.9.48] - 2026-02-11

### Updated

- Bump ComfyUI to version v0.13.0

## [8.9.47] - 2026-02-06

### Updated

- Bump InvokeAI to version v6.11.1

## [8.9.46] - 2026-02-05

### Updated

- Bump ComfyUI to version v0.12.3

## [8.9.45] - 2026-02-04

### Updated

- Bump ComfyUI to version v0.12.2

## [8.9.44] - 2026-02-03

### Updated

- Bump ComfyUI to version v0.12.0

## [8.9.43] - 2026-01-29

### Updated

- Bump ComfyUI to version v0.11.1

## [8.9.42] - 2026-01-27

### Updated

- Bump ComfyUI to version v0.11.0

## [8.9.41] - 2026-01-22

### Updated

- Bump ComfyUI to version v0.10.0

## [8.9.40] - 2026-01-16

### Updated

- Bump ComfyUI to version v0.9.2

## [8.9.39] - 2026-01-13

### Updated

- Bump ComfyUI to version v0.9.1
- Bump ComfyUI to version v0.9.0

## [8.9.37] - 2026-01-08

### Updated

- Bump ComfyUI to version v0.8.2

## [8.9.36] - 2026-01-07

### Updated

- Bumped ComfyUI to version v0.8.0

## [8.9.35] - 2026-01-06

### Updated

- Bump InvokeAI to version v6.10.0

## [8.9.34] - 2025-12-31

### Updated

- Bump ComfyUI to version v0.7.0

## [8.9.33] - 2025-12-24

### Updated

- Bump ComfyUI to version v0.6.0

## [8.9.32] - 2025-12-18

### Updated

- Bump ComfyUI to version v0.5.1

## [8.9.31] - 2025-12-17

### Updated

- Bump ComfyUI to version v0.5.0

## [8.9.30] - 2025-12-10

### Updated

- Bump ComfyUI to version v0.4.0

## [8.9.29] - 2025-12-02

### Updated

- Bump ComfyUI to version v0.3.76

## [8.9.28] - 2025-11-26

### Updated

- Bump ComfyUI to version v0.3.75

## [8.9.27] - 2025-11-26

### Updated

- Bump ComfyUI to version v0.3.73

## [8.9.26] - 2025-11-25

### Updated

- Bump ComfyUI to version v0.3.72

## [8.9.25] - 2025-11-21

### Updated

- Bump ComfyUI to version v0.3.71

## [8.9.24] - 2025-11-19

### Updated

- Bump ComfyUI to version v0.3.70

## [8.9.23] - 2025-11-18

### Updated

- Bump base imahe to version 1.10.1.post3, and Python to version 3.11.12

## [8.9.22] - 2025-11-18

### Updated

- Bump ComfyUI to version v0.3.69

## [8.9.21] - 2025-11-05

### Updated

- Bump ComfyUI to version v0.3.68

## [8.9.20] - 2025-10-28

### Added

- Added labels

### Updated

- Bumped ComfyUI to version v0.3.67 and pinned sageattention dependency for ComfyUI to version 1.0.6 to resolve issues with torch not being found in 2.x.x releases

### Miscellaneous

- Attempt to fix issues with Github workflow

## [8.9.19] - 2025-10-21

### Added

- Added Github workflow to build Docker image

### Fixed

- Fix docker image tag

### Updated

- Bump ComfyUI to version v0.3.66

## [8.9.18] - 2025-10-17

### Updated

- Bump InvokeAI to version v6.9.0

## [8.9.17] - 2025-10-14

### Updated

- Bump base image

## [8.9.16] - 2025-10-14

### Updated

- Bump ComfyUI to version v0.3.65

## [8.9.15] - 2025-10-12

### Updated

- Bump InvokeAI to version v6.8.1

## [8.9.14] - 2025-10-09

### Updated

- Bump InvokeAI to version v6.8.0

## [8.9.13] - 2025-10-08

### Updated

- Bump base image
- Bump ComfyUI to version v0.3.64

## [8.9.11] - 2025-10-07

### Updated

- Bump ComfyUI to version v0.3.63

## [8.9.10] - 2025-09-30

### Updated

- Bump ComfyUI to version v0.3.61

## [8.9.9] - 2025-09-23

### Updated

- Bump ComfyUI to version v0.3.60

## [8.9.8] - 2025-09-15

### Updated

- Bump InvokeAI to version v6.7.0

### Miscellaneous

- Bump

## [8.9.7] - 2025-09-11

### Updated

- Bump ComfyUI to version v0.3.59

## [8.9.6] - 2025-09-10

### Updated

- Bump ComfyUI to version v0.3.58
- Bump InvokeAI to evrsion v6.6.0

## [8.9.4] - 2025-09-04

### Updated

- Bump ComfyUI to version v0.3.57

## [8.93] - 2025-08-29

### Updated

- Bump ComfyUI to version v0.3.55
- Bump ComfyUI to version v0.3.54
- Bump InvokeAI to evrsion v6.5.1
- Bump xformers for InvokeAI to version 0.0.31.post1

## [8.9.0] - 2025-08-28

### Updated

- Bump ComfyUI to version v0.3.53, Bump InvokeAI to evrsion v6.5.0

## [8.8.10] - 2025-08-24

### Updated

- Bump ComfyUI to version v0.3.52

## [8.8.9] - 2025-08-20

### Updated

- Bump ComfyUI to version v0.3.51

## [8.8.8] - 2025-08-19

### Updated

- Bump InvokeAI to evrsion v6.4.0

## [8.8.7] - 2025-08-13

### Updated

- Bump ComfyUI to version v0.3.50
- Bump ComfyUI to version v0.3.49

## [8.8.5] - 2025-08-05

### Updated

- Bump InvokeAI to evrsion v6.3.0

## [8.8.4] - 2025-08-02

### Updated

- Bump ComfyUI to version v0.3.48

## [v0.3.47] - 2025-07-30

### Updated

- Bump ComfyUI to version v0.3.47

## [8.8.2] - 2025-07-28

### Updated

- Bump ComfyUI to version v0.3.46

### Miscellaneous

- Bump

## [8.8.1] - 2025-07-25

### Updated

- Bump InvokeAI to evrsion v6.2.0

## [8.8.0] - 2025-07-22

### Updated

- Bump InvokeAI to evrsion v6.1.0
- Bump ComfyUI to version v0.3.45

## [8.7.1] - 2025-07-12

### Updated

- Bump InvokeAI to evrsion v6.0.2

### Miscellaneous

- Bump

## [8.7.0] - 2025-07-09

### Updated

- Bump InvokeAI to version v6.0.0

## [8.6.3] - 2025-07-08

### Fixed

- Fix Kohya_ss installation

### Updated

- Bump Kohya_ss GUI to version v25.2.1
- Bump ComfyUI to version v0.3.44

## [8.6.2] - 2025-06-28

### Updated

- Bump ComfyUI to version v0.3.43

## [8.6.1] - 2025-06-26

### Fixed

- Fix

### Updated

- Bump ComfyUI to version v0.3.42

## [8.6.0] - 2025-06-17

### Changed

- Copy gui.sh to the correct directory

### Fixed

- Fix
- Fixes for venv not being detected

### Updated

- Bump Kohya_ss to version v25.2.0
- Bump ComfyUI to version v0.3.41
- Bump InvokeAI to version v5.15.0
- Bump InvokeAI to version v5.14.0

### Miscellaneous

- Kohya+ss fix
- Bump

## [8.5.0] - 2025-06-05

### Fixed

- Delete unneccesary requirements for kohya_ss
- Pin bitsandbytes to 0.45.5
- Pin bitsandbytes to 0.44.0

### Updated

- Bumped ComfyUI to version v0.3.40
- Bump InvokeAI to version v5.13.0
- Bumped ComfyUI to version v0.3.39
- Bump Kohya_ss to version v25.1.2
- Bumped ComfyUI to version v0.3.36 and Kohya_ss to version v25.1.0
- Bump InvokeAI to version v5.12.0

### Miscellaneous

- Bump

## [8.0.1] - 2025-05-13

### Updated

- Bump ComfyUI to version v0.3.34

### Miscellaneous

- Bump

## [8.0.0] - 2025-05-13

### Changed

- Updated README
- Use system site packages

### Fixed

- Fix Kohya_ss requirements
- Fix kohya_ss install
- Don't link models

### Updated

- Bump kohya_ss requirements
- Bump CUDA to 12.4, Bump torch to 2.6.0, Bump xformers to 0.0.29.post3, Bump A1111 to 1.10.1, Bump ADetailer to v25.3.0, Bump Kohya_ss to v25.0.3, Bump InvokeAI to v5.11.0

## [7.4.4] - 2024-08-05

### Updated

- Bump ComfyUI to latest commit, Bump InvokeAT to version 4.2.7post1

## [7.4.3] - 2024-08-04

### Miscellaneous

- ComfyUI: Fix issue with some custom nodes.

## [7.4.2] - 2024-08-04

### Updated

- Bumped ComfyUI to latest commit

## [7.4.0] - 2024-08-02

### Updated

- Bumped Kohya_ss GUI to version v24.1.6

## [7.3.0] - 2024-08-01

### Changed

- Use A1111 template as base image

### Fixed

- Fix typos
- Fix ComfyUI variables
- Fix ComfyUI args
- Fix INDEX_URL
- Fix base image

### Miscellaneous

- Model caching

## [7.2.2] - 2024-08-01

### Updated

- Bumped base image version to 2.2.3, bumped ComfyUI to latest commit

## [7.2.1] - 2024-07-31

### Miscellaneous

- Default to not using compression for sync

## [7.2.0] - 2024-07-31

### Changed

- Set transformers to version 4.42.4

### Fixed

- Fixes
- Don't downgrade protobuf and bump transformers to latest version so that SD3 models can be loaded
- Fix inpaint anything extension
- Revert
- Removed inpaint anything extension which was causing issues

### Miscellaneous

- Point HF_HOME to /workspace for A1111
- Better sync, better logs

## [7.1.1] - 2024-07-30

### Added

- Added back --skip-install to fix protobuf issues when loading SD3 models

### Changed

- Updated rsync

### Fixed

- Fix InvokeAI torch and xformers versions

### Miscellaneous

- Different sync types for different storage types

## [7.1.0] - 2024-07-30

### Changed

- Updated config files

### Fixed

- Fix template name

### Updated

- Bumped base image to version 2.2.1, Bumped ComfyUI to latest commit, removed Dreambooth extension for A1111

### Miscellaneous

- Improved syncing

## [7.0.2] - 2024-07-28

### Updated

- Bump tensorboard and tensorflow

### Miscellaneous

- Bump

## [7.0.1] - 2024-07-28

### Updated

- Bump ComfyUI to latest commit

## [7.0.0] - 2024-07-27

### Updated

- Bump A1111 to version 1.10.0

## [6.10.0] - 2024-07-26

### Fixed

- fix: typo

### Updated

- Bump torch to version 2.4.0, bump xformers to version 0.0.27.post2, bump InvokeAI to version 4.2.7

## [6.9.0] - 2024-07-25

### Updated

- Bump Kohya_ss to version v24.1.5

## [6.8.3] - 2024-07-16

### Updated

- Bump ControlNet extension for A1111 to version v1.1.455

## [6.8.2] - 2024-07-16

### Updated

- Bump to latest ComfyUI commit, install accelerate, purge pip cache

### Miscellaneous

- Bump

## [6.8.1] - 2024-07-16

### Updated

- Bump InvokeAI to version v4.2.6post1

## [6.8.0] - 2024-07-15

### Updated

- Bump base image version and ControlNet commit, Bumped InvokeAI to version v4.2.6

## [6.7.0] - 2024-07-12

### Changed

- Use xformers when caching model

### Updated

- Bumped to latest ComfyUI commit

## [6.6.0] - 2024-07-10

### Updated

- Bump torch to version 2.3.1, xformers to version 0.0.27, and ControlNet extension for A1111 to version v1.1.454

## [6.5.1] - 2024-07-04

### Updated

- Bumped Application Manager to verion 1.2.1
- Bumped app-manager to version 1.2.0

## [6.5.0] - 2024-07-03

### Updated

- Bump ControlNet extension to version v1.1.452, bump ComfyUI to latest commit

## [6.4.0] - 2024-07-02

### Added

- Added instructions for starting InvokeAI

### Changed

- Split into stages

### Fixed

- Bug fixes
- Fix warnings
- Fix installation script for InvokeAI

### Updated

- Bumped base image version to 1.7.0, added code-server, keep InvokeAI and Kohya venvs on container disk instead of syncing

### Miscellaneous

- Cache model in 2 steps

## [6.3.0] - 2024-06-30

### Updated

- Bumped ControlNet and ComfyUI to latest commits, added Dynamic thresholding extension for A1111, Removed --skip-install from A1111 startup, bumped ADetailer to version v24.6.0

## [6.2.1] - 2024-06-27

### Updated

- Bump ComfyUI to latest commit

## [6.2.0] - 2024-06-27

### Updated

- Bumped InvokeAI to version 4.2.5

## [6.1.1] - 2024-06-14

### Added

- Support providing ComfyUI commit so the version can be tracked

## [6.1.0] - 2024-06-13

### Updated

- Bump base image to version 1.4.0, improve syncing
- Bumped InvokeAI to version v4.2.4

### Miscellaneous

- Change rsync to mv
- Bump

## [6.0.4] - 2024-05-31

### Changed

- Use correct environment variables

### Fixed

- Revert torch and xformers versions for Kohya_ss to 2.1.2 and 0.0.23.post respectively

### Miscellaneous

- Bump

## [6.0.3] - 2024-05-28

### Updated

- Bump A1111 to version 1.9.4

## [6.0.2] - 2024-05-24

### Miscellaneous

-  Bump InvokeAI to version v4.2.3

## [6.0.1] - 2024-05-21

### Updated

- Bump InvokeAI to version v4.2.2.post1

## [6.0.0] - 2024-05-21

### Changed

- Use venv for caching models
- Move caching of models back to Dockerfile
- Install ComfyUI and InvokeAI before Kohya_ss because Kohya_ss changes the most frequently

### Fixed

- Fix InvokeAI installation script
- Fix caching model
- Bug fix

### Updated

- Bump requirements for Kohya_ss

### Miscellaneous

- Skip CUDA test when caching models
- Major refactor to installation scripts, Bump base image version to 1.3.0, bump CUDA to 12.1, bump torch to version 2.3.0, bump xformers to version 0.0.26.post1

## [5.5.1] - 2024-05-11

### Updated

- Bump Kohya_ss to version v24.1.4

## [5.5.0] - 2024-05-10

### Added

- Add InvokeAI

### Changed

- Updated README

### Updated

- Bump app manager version

### Miscellaneous

- Bump

## [5.4.4] - 2024-05-10

### Updated

- Bump Kohya_ss to version v24.1.3

## [5.4.3] - 2024-05-08

### Updated

- Bumped Kohya_ss to version v24.1.2

## [5.4.2] - 2024-05-06

### Updated

- Bump base image to version 1.1.0 which includes cron service

### Miscellaneous

- Bump

## [5.4.1] - 2024-05-06

### Updated

- Bumped Kohya_ss to version v24.1.1

## [5.4.0] - 2024-05-06

### Fixed

- Fix typo

### Updated

- Bumped Kohya_ss to version v24.1.0

## [5.3.3] - 2024-04-29

### Updated

- Bumped Kohya_ss to version v24.0.9

## [5.3.2] - 2024-04-27

### Updated

- Bumped Kohya_ss to version v24.0.8

## [5.3.1] - 2024-04-26

### Updated

- Bumped Kohya_ss to version v24.0.7

### Miscellaneous

- Bump

## [5.3.0] - 2024-04-22

### Updated

- Bump A1111 to version v1.9.3

## [5.2.0] - 2024-04-22

### Added

- Add it back

### Changed

- Updated README

### Fixed

- Removed TensorRT extension which seems to remove a bunch of samplers

### Updated

- Bump A1111 to version v1.9.2
- Bump A1111 to version v1.9.1

## [5.1.0] - 2024-04-21

### Fixed

- Deleted Kohya_ss requirements.txt

### Updated

- Bumped Kohya_ss to version v24.0.6, Bumped ControlNet extension for A1111 to version v1.1.445, Added TensorRT extension for A1111
- Bump base image to version 1.0.2

### Miscellaneous

- Docker: configure registry & fix var name conflict
- Create FUNDING.yml

## [5.0.1] - 2024-04-13

### Fixed

- Revert Kohya_ss to version v23.1.3 because v23.1.5 is broken

## [5.0.0] - 2024-04-13

### Fixed

- Fix gradio in Kohya_ss

### Updated

- Bump Dreambooth extension for A1111 to latest commit
- Bump A1111 to version v1.9.0, civitai browser plus extension to version v3.5.4, and Kohya_Ss to version v23.1.5

## [4.4.2] - 2024-04-12

### Updated

- Bump to new base image to automatically update rclone

### Miscellaneous

- Bump

## [4.4.1] - 2024-04-11

### Fixed

- Clean up
- Fix typo

### Updated

- Bump app managaer to version 1.0.2
- Bump app manager to version 1.0.1

### Miscellaneous

- Bump

## [4.4.0] - 2024-04-10

### Added

- Added app-manager config

### Changed

- Updated README
- Streamline with base image

### Fixed

- Fix tensorboard
- Fix typo
- Fix typos
- Fix args
- Fix base image

### Miscellaneous

- Bump

## [4.3.3] - 2024-04-09

### Updated

- Bumped Kohya_ss to version v23.1.3

## [4.3.2] - 2024-04-08

### Updated

- Bumped Kohya_ss to version v23.1.2

## [4.3.1] - 2024-04-07

### Updated

- Bumped Kohya_ss to version v23.1.1

## [4.3.0] - 2024-04-07

### Updated

- Bumped Kohya_ss to version v23.1.0

## [4.2.12] - 2024-04-02

### Changed

- Updated README

### Fixed

- Fixes
- Fix

### Updated

- Bump CivitAI Downloader to version 2.1.0
- Bumped ControlNet to v1.1.443, CivitAI Browser Plus to v3.5.2 and CivitAI Downloader to 2.0.2

### Miscellaneous

- Bump

## [4.2.11] - 2024-03-27

### Added

- New civitai-downloader

### Changed

- Use Python script instead of bash script

### Fixed

- Fix typo
- Don't use --depth=1 for A1111 ControlNet extension

### Updated

- Bumped A1111 ControlNet extension commit

## [4.2.10] - 2024-03-26

### Added

- Added badges

### Fixed

- Clean up

### Updated

- Bumped ControlNet extension to version v1.1.442

## [4.2.9] - 2024-03-24

### Updated

- Bumped Kohya_ss to version v23.0.15

## [4.2.8] - 2024-03-19

### Updated

- Bumped Kohya_ss to version v23.0.14

## [4.2.7] - 2024-03-19

### Updated

- Bumped Kohya_ss to version v23.0.12

## [4.2.6] - 2024-03-17

### Added

- Add badges to README.md

### Changed

- Updated README

### Fixed

- Fix tensorboard version
- Reverted tensorflow version for Kohya_ss
- Fix variable
- Switch logic

### Miscellaneous

- Allow JUPYTER_PASSWORD to be set, but still default to not using a password

## [4.2.5] - 2024-03-14

### Updated

- Bump Kohya_ss to version v23.0.11

## [4.2.4] - 2024-03-13

### Changed

- Use APP variable
- Use USERNAME variable

### Updated

- Bump Kohya_ss to version v23.0.10

## [4.2.3] - 2024-03-13

### Updated

- Bump to Kohya_ss version v23.0.8

## [4.2.2] - 2024-03-12

### Changed

- Move RUNPODCTL_VERSION to docker-bake.hcl
- Updated README
- Use docker bake

### Fixed

- Fix typo
- Cleanup

### Updated

- Bump to Kohya_ss version v23.0.7

### Miscellaneous

- Better bake

## [4.2.1] - 2024-03-12

### Updated

- Bump Kohya_ss to v23.0.6

### Miscellaneous

- Bump

## [4.2.0] - 2024-03-12

### Changed

- Set python unbuffered in start scripts, bump Kohya_ss to v23.0.5, init the git submodule, and use Kohya_ss requirements from the repo instead of overriding them

### Miscellaneous

- Tensorflow fix for Kohya_ss

## [4.1.0] - 2024-03-11

### Changed

- Updated Kohya start script to set HF_HOME
- Use runpod requirements for Kohya_ss

### Fixed

- Downgrade xformers to 0.0.22 for Kohya_ss until new version of Kohya_ss is officially released
- Fix Kohya_ss
- Fix

### Updated

- Bump torch to 2.1.2, bump xformers to 0.0.23.post1, fix SSH server not starting when no PUBLIC_KEY environment variable is set

### Miscellaneous

- Kohya_ss fixes

## [4.0.1] - 2024-03-05

### Fixed

- Enabled Deforum extension

## [4.0.0] - 2024-03-04

### Added

- Addd venv to webui-user.sh
- Added requirements

### Changed

- Install requirements
- Updated README
- Updated requirements

### Fixed

- Downgrade CUDA, Torch and xformers
- Fix
- Fix index URL for Kohya_ss
- Fix Kohya_ss installation
- Bug fix

### Updated

- Bump Dreambooth extension
- Bumped to A1111 1.8.0, Support custom venv path and removed password for Jupyter

### Miscellaneous

- Various fixes

## [3.12.5] - 2024-02-24

### Updated

- Bump Kohya_ss to version v22.6.2

## [3.12.4] - 2024-02-21

### Added

- Added OhMyRunPod and RunPod File Uploader
- Added script to update Kohya_ss

## [3.12.3] - 2024-02-15

### Fixed

- Pin tensorboard to version 2.15.2, latest version has installation issues

### Updated

- Bump Kohya_ss to v22.6.1 and runpodctl to v1.13.0

## [3.12.2] - 2024-02-06

### Fixed

- Fix Jupyter

### Miscellaneous

- Changed ENTRYPOINT to CMD so that docker start command can be overriden
- Start ssh and jupyter while syncing is in progress, don't crash start script on error, install screen and tmux

## [3.12.1] - 2024-01-30

### Changed

- Updated config files and added back VAE and clip skip dropdowns

### Updated

- Bump ControlNet and template version

## [3.12.0] - 2024-01-28

### Changed

- Updated README

### Updated

- Bumped kohya_ss to version 22.6.0

## [3.11.2] - 2024-01-19

### Added

- Support bin files for all of the venvs

### Changed

- Updated template version

### Fixed

- Fixed typo
- Fix venv properly

## [3.11.1] - 2024-01-18

### Changed

- Updated 502 page
- Updated rsync commands to attempt to resolve issues with Network Volumes on RunPod
- Move torch and xformers versions to ARGs
- Updated README

### Fixed

- Bug fix for venv fixing script

### Miscellaneous

- Save template version
- Only sync if required
- Configure Filezilla SFTP for RunPod

## [3.11.0] - 2024-01-16

### Changed

- Updated model caching
- Updated README

### Updated

- Bump Kohya_ss to 22.5.0

## [3.10.1] - 2024-01-03

### Added

- Add docker-compose.yml

### Changed

- Updated README

### Updated

- Bump Kohya_ss to v22.4.1

## [3.10.0] - 2023-12-29

### Changed

- Updated README

### Updated

- Bump Kohya_ss to v22.4.0

## [3.9.1] - 2023-12-21

### Changed

- Updated README

### Updated

- Bump Kohya_ss to version v22.3.1

## [3.9.0] - 2023-12-16

### Changed

- Install fake-useragent module for CivitAI Browser plugin, and bump ControlNet to version  v1.1.423
- Updated A1111 configs

### Updated

- Bump requirements
- Bump A111 to version 1.7.0

### Miscellaneous

- Specify --no-half-vae when caching models

## [3.8.0] - 2023-12-07

### Changed

- Updated README

### Updated

- Bumped Kohya_ss to v22.3.0

## [3.7.0] - 2023-12-05

### Updated

- Bumped Kohya_ss to version 22.2.2

### Miscellaneous

- Configure ReActor to use the GPU instead of the CPU

## [3.5.1] - 2023-11-17

### Updated

- Bumped Kohya_ss to v22.2.1

## [3.6.0] - 2023-11-16

### Updated

- Bumped Kohya_ss to v22.2.0

### Miscellaneous

- Allow hidden files to be shown in Jupyter

## [3.5.0] - 2023-11-12

### Added

- Added CivitAI Browser+ extension for A1111

### Changed

- Updated README

### Fixed

- Fix installation of requirements for CivitAI Browser+ extension
- Fix SSH host keys

## [3.4.1] - 2023-11-11

### Changed

- Updated README
- Updated SSH

### Fixed

- Fix ReActor requirements
- Fix requirements

### Updated

- Bump Kohya_ss to v22.1.1

## [3.4.0] - 2023-10-19

### Changed

- Updated README

### Fixed

- Bug fix
- Swap out roop extension with ReActor extension and install requirements for ComfyUI manager

## [3.3.2] - 2023-10-17

### Changed

- Split out start up scripts for each application, attempt to resolve memory leak in ComfyUI when switching out LoRAs, and only create symlinks if they do not already exist

### Fixed

- Fix typo

## [3.3.1] - 2023-10-16

### Added

- Added CivitAI extension for A1111

### Changed

- Updated README
- Updated config files
- Install scipy for Kohya_ss

### Fixed

- Fix typo

## [3.3.0] - 2023-10-11

### Changed

- Install dependencies for inpaint anything extension for A1111
- Use the correct repo for inpaint anything extension

### Fixed

- Fix Kohya requirements files
- Fix typo
- Don't install xformers dependencies, otherwise Torch version conflicts

### Updated

- Bump Kohya_ss to 22.1.0, and hard-code Torch to 2.0.1 (no xformers support for Torch 2.1.0 yet)
- Bump after detailer extension to 23.10.0

### Miscellaneous

- * Bumped Torch to 2.1.0. * Bumped xformers to 0.0.22. * Added customised requirements files for Kohya_ss to bump requirements to latest versions. * Added Inpaint Anything extension for A1111. * Added Infinite Image Browsing extension for A1111.

## [3.2.0] - 2023-10-03

### Changed

- Updated README

### Fixed

- Reverted upgrade of broken Kohya_ss version

### Updated

- Bump Kohya_ss to v22.0.1
- Bump Kohya_ss to v22.0.0
- Bump gitpython from 3.1.34 to 3.1.35 in /a1111
- Bump gitpython from 3.1.32 to 3.1.34 in /a1111

## [3.1.0] - 2023-09-23

### Changed

- Install rclone to sync with the cloud
- Updated README

### Fixed

- Cleanup

### Updated

- Bump tag
- Bump Kohya_ss to v21.8.10 and added script to download SD 1.5 model and VAE

## [3.0.3] - 2023-09-13

### Changed

- Updated README
- Install inswapper model for roop extension

### Fixed

- Fix invalid symlinks

## [3.0.2] - 2023-09-11

### Changed

- Updated README
- Update model caching
- Install tensorrt and disable sending to trash in Jupyter lab

### Fixed

- Remove SD 1.5 model and VAE

## [3.0.1] - 2023-09-05

### Updated

- Bump ControlNet to v1.1.401

## [3.0.0] - 2023-09-04

### Updated

- Bump ControlNet to v1.1.400 with SDXL support

## [2.1.0] - 2023-09-03

### Changed

- Updated README
- Updated pre_start.sh script so application manager doesn't clutter the container logs

### Updated

- Bump xformers to 0.0.21
- Bump Kohya_ss to v21.8.9

## [2.0.0] - 2023-09-02

### Added

- Added application manager

### Fixed

- Fix rsync for app-manager

## [1.9.2] - 2023-08-31

### Added

- Add back Deforum extension

### Changed

- Updated script to cache model
- Updated README

### Miscellaneous

- Cache models before installing extensions

## [1.9.0] - 2023-08-31

### Changed

- Updated configs
- Install git-lfs
- Install ping and speedtest CLI
- Updated README
- Set Dreambooth extension commit to latest
- Updated nginx config

### Fixed

- Remove Deforum extension which does not work with A1111 1.6.0
- Don't cache model, bitsandbyes causes it to fail when there is no GPU
- Revert Dreambooth extension commit which seems to be causing issues and add ComfyUI Manager

### Updated

- Bump requirements and remove refiner extension
- Bump A1111 to 1.6.0

### Miscellaneous

- OOM killed when caching SDXL models
- Cache SDXL models
- Models need to be downloaded manually
- Attempt to fix 502 errors that get cached in Cloudflare

## [1.8.2] - 2023-08-23

### Changed

- Updated READNE
- Updated README

### Updated

- Bump A1111 Web UI to v1.5.2
- Bump Kohya_ss to v21.8.8

## [1.8.1] - 2023-08-23

### Added

- Added Docker command for running the container locally

### Changed

- Install croc
- Updated README
- Updated README files

### Fixed

- Fix path
- Switch out roop extension for A1111 to my own fork

### Updated

- Bump Dreambooth commit to latest version and install dos2unix

### Miscellaneous

- Styling of 502 page
- Attempt to improve HTTP 502 Cloudflare error
- Send tensorboard output to log file

## [1.8.0] - 2023-08-16

### Added

- Include SDXL models by default, and restructuring
- Added extra model paths for ComfyUI so it can share models with A1111
- Added ComfyUI to nginx config
- Add ComfyUI and download SDXL models in the background

### Changed

- Updated README

### Fixed

- Bug fix
- Fix tag name
- Revert gradio change, its very ugly

### Updated

- Bump bitsandbytes version for Kohya_ss

### Miscellaneous

- Some restructuring
- Some refactoring and bump Kohya_ss to v21.8.7

## [1.7.1] - 2023-08-15

### Fixed

- Remove progress, its too messy

### Updated

- Bump Gradio to 3.40.1

### Miscellaneous

- Minor bug fix

## [1.7.0] - 2023-08-12

### Added

- Added After Detailer extension

### Changed

- Updated README files
- Updated configs for After Detailer extension
- Updated git and rsync commands as per suggestion from PR, and check whether DOWNLOAD_SDXL has a value of 1

### Fixed

- Bug fix

## [1.6.8] - 2023-08-12

### Added

- Add a better VAE for SDXL
- Added more UI config for SDXL Refiner extension

### Changed

- Updated README

### Fixed

- Revert SDXL VAE models to the non-VAE versions because apparently the VAE ones cause issues training Kohya_ss
- Revert Kohya_ss version, new v21.8.6 is broken

### Miscellaneous

- Attempt to fix unresponsive UI

## [1.6.4] - 2023-08-06

### Added

- Include refiner extension and download SDXL models that include VAE
- Added option to install SDXL models

### Changed

- Updated README
- Updated config files
- Updated check
- Updated config.json

### Fixed

- Fix typo

### Updated

- Bump Kohya_ss to v21.8.6
- Bump Kohya_ss to v21.8.5

### Miscellaneous

- Download SDXL styles
- Only download the models if they have not already been downloaded previously
- Changed wording from install to download
- Start Tensorboard before downloading SDXL models
- Capital V for some reason

## [1.6.1] - 2023-07-27

### Updated

- Bump Automatic1111 Web UI to 1.5.1

## [1.6.0] - 2023-07-25

### Changed

- Updated README
- Updated config files for 1.5.0
- Updated requirements files for Web UI 1.5.0
- Install pip from apt instead of downloading it

### Updated

- Bump Web UI to v1.5.0

### Miscellaneous

- Increase the nginx max body size from the default of 1MB to 30MB

## [1.5.3] - 2023-07-14

### Added

- Added nginx reverse proxy, cache SD 1.5 model, and bumped Kohya_ss to 21.8.0

### Changed

- Updated README files

### Fixed

- Revert Gradio due to unresponsive interface
- Fix Kohya_ss dependencies
- Fix Jupyter and Tensorboard that were not starting
- Bug fix
- Fix caching of model

### Updated

- Bump gradio to 3.34.0
- Bump KOHYA_VERSION to v21.8.2

## [1.5.1] - 2023-07-05

### Added

- Support multiple SSH keys
- Added VAE and clip skip to quick settings
- Added zip

### Changed

- Updated A1111 configs for extra extensions
- Install python3-dev so insightface can be built for roop
- Install build-essential so insightface can be built for roop
- Install roop face swap extension
- Updated configs for Web UI

### Fixed

- Do not fix venv multiple times, otherwise container cannot start

### Updated

- Bumped ControlNet version to v1.1.229

## [1.5.0] - 2023-06-27

### Added

- Added CivitAI model downloader script
- Added Locon extension for generating LoRA weights for additional networks when training a LoRA using Dreambooth
- Add back Kohya_ss
- Added models
- Added a builder stage and runtime stage
- Add support for tensorboard and Kohya_ss

### Changed

- Updated README
- Updated requirements for Web UI
- Move to correct directory
- Install p7zip
- Updated start script to source venv to start Jupyter lab
- Install Torch
- Copy venv from Torch container
- Move to root
- Install tensorflow
- Install kohya_ss library
- Move Kohya_ss installation to its own venv
- Install some Python dependencies
- Use venv
- Updated start.sh script
- Install Python 3.10 in runtime
- Install curl in builder
- Updated Dreambooth commit

### Fixed

- Remove PIP_NO_CACHE_DIR env variable
- Fix Kohya_ss requirements
- Revert to Linux requirements
- Revert CUDA version
- Remove jupyter-archive extension which causes right click issues
- Switched out locan repo with my own fork that fixes a bug loading the LoRA with additional networks generated by Dreambooth extension not to load
- Bug fixes for Dreambooth extension and install Extra Networks extension
- Fix typo
- Fix typos
- Enable xformers so Dreambooth class images can be generated, and add ncdu and net-tools pckages to assist with debugging disk space and open ports
- Fix Jupyter lab
- Fix circular dependency
- Fix typos and use nvidia image as base
- Enable API
- Fix tensorboard
- Don't uninstall tb-nightly
- Fix package name
- Fix some bugs
- Bug fixes
- Fix Tensorboard
- Fix hang on Jupyter
- Fixes
- Fix launchers

### Updated

- Bump Automatic1111 Web UI to version 1.4.0
- Bumped Kohya_ss to version v21.7.15 and downgraded bitsandbytes to 0.35.0 to fix issue with poor quality training using 8Bit Adam
- Bump accelerate for Kohya_ss to 0.19.0 and added accelerate configuration
- Bump Kohya_ss to v21.7.14
- Bump Kohya_ss to 21.7.10
- Bump Kohya_ss to v21.7.8
- Bump CUDA to 12.1
- Bump Kohya_ss to v21.7.7
- Bump transformers to 4.30.1
- Bump Kohya_ss to 21.7.6
- Bump transformers to 4.30.0 to solve BFloat16 issue
- Bump to Web UI 1.3.1 and Kohya 21.7.3
- Bump Automatic1111 to 1.3.1 and set Tensorboard version to the one that Kohya_ss needs to start

### Miscellaneous

- Cache dir needed for web ui
- More optimization
- More optimizations
- Optimizations
- Better logging
- Start Kohya_ss headless and install Runpod requirements for it
- Requirements filename changed for Kohya_ss
- Dockerfile updates
- Start torch container from root
- Cannot start script from /workspace from a Network Volume
- Kohya_ss fix
- Version matching of requirements
- Link model and VAE
- Restructuring
- Various fixes
- More fixes

## [1.4.2] - 2023-06-01

### Added

- Add model and VAE

### Changed

- Move downloading of models out of Docker image
- Install ControlNet and Deforum extensions
- Install Dreambooth requirements and copy Web UI configs to container
- Updated README
- Install Dreambooth extension
- Install VAE and Dreambooth extension and use different base image

### Fixed

- Fix path
- Fixes for RunPod network volumes
- Fix typo
- Fixed issue with torch version not being installed correctly
- Fixed some bugs
- Remove duplication, added comments and cleanup
- Bug fix
- Fixes
- Fixed bugs in launcher script
- Fix incorrect filename

### Miscellaneous

- Already included in Dreambooth extension preload.py
- Put models back into Docker image, and disable Torch Dynamo which causes issues in Linux
- Minor updates
- Jupyter fix
- Various updates and use Ubuntu 22.04 CUDA base
- Initial commit

