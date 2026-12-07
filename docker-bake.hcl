variable "REGISTRY" {
    default = "docker.io"
}

variable "REGISTRY_USER" {
    default = "ashleykza"
}

variable "APP" {
    default = "stable-diffusion-webui"
}

variable "RELEASE" {
    default = "8.13.0"
}

variable "CU_VERSION" {
    default = "124"
}

# torch 2.7.1 and xformers 0.0.31.post1 are only published for CUDA 12.6 on the
# PyTorch index. Those wheels bundle their own CUDA runtime and run on the
# cu124 base image, which is why the torch index version differs from CU_VERSION.
variable "TORCH_CU_VERSION" {
    default = "126"
}

variable "BASE_IMAGE_REPOSITORY" {
    default = "ashleykza/a1111"
}

variable "BASE_IMAGE_VERSION" {
    default = "cu124-py312-1.10.1.post8"
}

variable "PYTHON_VERSION" {
    default = "3.12"
}

target "default" {
    dockerfile = "Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/${APP}:${RELEASE}"]
    labels = {
        "org.opencontainers.image.source" = "https://github.com/ashleykleynhans/stable-diffusion-docker"
    }
    args = {
        RELEASE = "${RELEASE}"
        BASE_IMAGE = "${BASE_IMAGE_REPOSITORY}:${BASE_IMAGE_VERSION}"
        INDEX_URL = "https://download.pytorch.org/whl/cu${TORCH_CU_VERSION}"

        KOHYA_VERSION = "v26.0.0"
        KOHYA_TORCH_VERSION = "2.7.1+cu${TORCH_CU_VERSION}"
        KOHYA_XFORMERS_VERSION = "0.0.31.post1"

        INVOKEAI_VERSION = "7.0.0"
        INVOKEAI_TORCH_VERSION = "2.7.1"
        INVOKEAI_XFORMERS_VERSION = "0.0.31.post1"

        COMFYUI_VERSION = "v0.47.0"
        COMFYUI_TORCH_VERSION = "2.7.1+cu${TORCH_CU_VERSION}"
        COMFYUI_XFORMERS_VERSION = "0.0.31.post1"

        VENV_PATH = "/workspace/venvs/a1111"
    }
}
