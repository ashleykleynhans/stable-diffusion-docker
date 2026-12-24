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
    default = "8.15.7"
}

variable "CU_VERSION" {
    default = "128"
}

variable "BASE_IMAGE_REPOSITORY" {
    default = "ghcr.io/ashleykleynhans/a1111"
}

variable "BASE_IMAGE_VERSION" {
    default = "cu128-py312-1.10.1.post13"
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

        # Kohya_ss v27 and later install through uv and pin torch in the repo's
        # uv.lock, so torch is no longer set here. xformers is skipped in
        # build/install_kohya.sh.
        KOHYA_VERSION = "v28.2.0"

        INVOKEAI_VERSION = "7.0.1"
        INVOKEAI_TORCH_VERSION = "2.11.0+cu${CU_VERSION}"

        COMFYUI_VERSION = "v0.50.0"
        COMFYUI_TORCH_VERSION = "2.11.0+cu${CU_VERSION}"

        VENV_PATH = "/workspace/venvs/a1111"
    }
}
