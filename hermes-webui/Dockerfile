ARG HERMES_HOME=/opt/devcontainers/hermes-home
ARG HERMES_WEBUI=/opt/devcontainers/hermes-webui


# === BUILDER STAGE: download tarballs, install into /opt/devcontainers paths ===
# hadolint ignore=DL3006
FROM base_context AS builder

ARG HERMES_AGENT_VERSION_TAG

# hadolint ignore=DL3002
USER root

SHELL ["/bin/bash", "-eo", "pipefail", "-c"]

ARG HERMES_HOME
ARG HERMES_WEBUI
ARG HERMES_WEBUI_VERSION

RUN --mount=type=bind,source=hermes-webui/cleanup-targets,target=/tmp/cleanup-targets \
    --mount=type=bind,source=hermes-webui/scripts,target=/tmp/scripts \
    <<EOF

# hermes-agent install
mkdir -p ${HERMES_HOME}
curl -fsSL https://raw.githubusercontent.com/NousResearch/hermes-agent/refs/tags/${HERMES_AGENT_VERSION_TAG}/scripts/install.sh \
  | bash -s -- \
    --branch ${HERMES_AGENT_VERSION_TAG} \
    --skip-computer-use \
    --skip-browser \
    --non-interactive \
    --verbose

# hermes-webui install
mkdir -p ${HERMES_WEBUI}
curl -fsSL https://github.com/nesquena/hermes-webui/archive/refs/tags/${HERMES_WEBUI_VERSION}.tar.gz \
  | tar xz --strip-components=1 -C ${HERMES_WEBUI}/

pip install --no-cache-dir pathspec==1.1.1
python /tmp/scripts/cleanup.py
EOF

# === FINAL STAGE: fresh base_context, copy only necessary content ====
# hadolint ignore=DL3006
FROM base_context AS final

ARG HERMES_HOME
# hadolint ignore=DL3004
RUN --mount=type=bind,from=builder,source=${HERMES_HOME},destination=/tmp/${HERMES_HOME} \
      sudo mkdir -p "${HERMES_HOME}/upstream" \
      && sudo cp -r "/tmp/${HERMES_HOME}/hermes-agent" "${HERMES_HOME}" \
      && sudo cp -r "/tmp/${HERMES_HOME}/installs" "${HERMES_HOME}" \
      && sudo cp -r "/tmp/${HERMES_HOME}/tools" "${HERMES_HOME}" \
      && sudo cp -r "/tmp/${HERMES_HOME}/skills" "${HERMES_HOME}/upstream" \
      && sudo chown -R "$(id -u)":"$(id -g)" "${HERMES_HOME}"
COPY --from=builder /root/.local/bin/hermes /usr/local/bin/hermes

ARG HERMES_WEBUI
# hadolint ignore=DL3004
RUN --mount=type=bind,from=builder,source=${HERMES_WEBUI},destination=/tmp/${HERMES_WEBUI} \
      sudo mkdir -p "$(dirname ${HERMES_WEBUI})" \
      && sudo cp -r "/tmp/${HERMES_WEBUI}" "${HERMES_WEBUI}" \
      && sudo chown -R "$(id -u)":"$(id -g)" "${HERMES_WEBUI}"

ENV HERMES_HOME=${HERMES_HOME}
ENV HERMES_WEBUI=${HERMES_WEBUI}

# Copy post_start_command and scripts
COPY common/post_start_command /opt/devcontainers/post_start_command
COPY hermes-webui/post_start_command /opt/devcontainers/post_start_commands/hermes-webui
COPY hermes-webui/scripts/finalize_port_public.py /opt/hermes-webui/scripts/finalize_port_public.py
