variable "HERMES_WEBUI_VERSION" {
  default = "v0.52.753"
}

variable "HERMES_AGENT_VERSION_TAG" {
  default = "v0.23.5"
}

target "hermes-webui" {
  dockerfile = "hermes-webui/Dockerfile"
  args = {
    HERMES_AGENT_VERSION_TAG = "${HERMES_AGENT_VERSION_TAG}"
    HERMES_WEBUI_VERSION     = "${HERMES_WEBUI_VERSION}"
  }
}
