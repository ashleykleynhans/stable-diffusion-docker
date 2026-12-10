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
    default = "8.13.2"
}

variable "CU_VERSION" {
    default = "128"
}

variable "BASE_IMAGE_REPOSITORY" {
    default = "ashleykza/a1111"
}

variable "BASE_IMAGE_VERSION" {
    default = "cu128-py312-1.10.1.post9"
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
        INDEX_URL = "https://download.pytorch.org/whl/cu${CU_VERSION}"

        KOHYA_VERSION = "v26.0.0"
        KOHYA_TORCH_VERSION = "2.7.1+cu${CU_VERSION}"
        KOHYA_XFORMERS_VERSION = "0.0.31.post1"

        INVOKEAI_VERSION = "7.0.0"
        INVOKEAI_TORCH_VERSION = "2.7.1+cu${CU_VERSION}"
        INVOKEAI_XFORMERS_VERSION = "0.0.31.post1"

        COMFYUI_VERSION = "v0.48.0"
        COMFYUI_TORCH_VERSION = "2.7.1+cu${CU_VERSION}"
        COMFYUI_XFORMERS_VERSION = "0.0.31.post1"

        VENV_PATH = "/workspace/venvs/a1111"
    }
}
