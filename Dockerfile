FROM node:20-slim

# 必要なパッケージをインストール
RUN apt-get update && apt-get install -y --no-install-recommends \
        vim \
        python3 \
        make \
        g++ \
        man-db \
        curl \
        dnsutils \
        less \
        jq \
        bc \
        gh \
        git \
        unzip \
        rsync \
        ripgrep \
        procps \
        psmisc \
        lsof \
        socat \
        sudo  \
        nano \
        ca-certificates \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Arguments for user and group creation, can be overridden at build time.
ARG USER_ID=1000
ARG GROUP_ID=1000
ARG APP_USER=node
ARG APP_GROUP=node

# Create a non-root user and group for security.
# The user 'appuser' will own and run the application.
# RUN groupadd -g ${GROUP_ID} ${APP_GROUP} && useradd -ms /bin/bash -u ${USER_ID} -g ${APP_GROUP} ${APP_USER} \
RUN echo "alias ll='ls --color=auto -la'" >> /home/${APP_USER}/.bash_aliases \
    && echo "alias ll='ls --color=auto -la'" >> /root/.bashrc \
    && echo ${APP_USER} ALL=\(root\) NOPASSWD:ALL > /etc/sudoers.d/${APP_USER} \
    && chmod 0440 /etc/sudoers.d/${APP_USER}

# 作業ディレクトリ
WORKDIR /workspace

# Switch to the non-root user for subsequent commands.
USER ${APP_USER}

# Claude Code のインストール:
RUN sudo npm install -g @anthropic-ai/claude-code

# Claude Code Router をインストール:
# RUN npm install -g @musistudio/claude-code-router

CMD [ "bash" ]
