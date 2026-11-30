variable "HERMES_WEBUI_VERSION" {
  default = "v0.52.679"
}

variable "HERMES_AGENT_VERSION_TAG" {
  default = "v0.23.4"
}

target "hermes-webui" {
  dockerfile = "hermes-webui/Dockerfile"
  args = {
    HERMES_AGENT_VERSION_TAG = "${HERMES_AGENT_VERSION_TAG}"
    HERMES_WEBUI_VERSION     = "${HERMES_WEBUI_VERSION}"
  }
}
