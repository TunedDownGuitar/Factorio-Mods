# Factorio mod dev tooling: FMTK (packaging + LuaLS type generation),
# lua-language-server (type checking), luacheck (linting), StyLua (formatting).
FROM node:22-bookworm-slim

ARG FMTK_VERSION=2.1.9
ARG LUALS_VERSION=3.19.4
ARG STYLUA_VERSION=2.7.0
ARG LUACHECK_VERSION=1.2.0

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      ca-certificates curl unzip zip git make gcc libc6-dev \
      lua5.2 liblua5.2-dev luarocks \
 && luarocks --lua-version=5.2 install luacheck ${LUACHECK_VERSION} \
 && curl -fsSL "https://github.com/LuaLS/lua-language-server/releases/download/${LUALS_VERSION}/lua-language-server-${LUALS_VERSION}-linux-x64.tar.gz" \
      -o /tmp/luals.tgz \
 && mkdir -p /opt/luals && tar -xzf /tmp/luals.tgz -C /opt/luals \
 && ln -s /opt/luals/bin/lua-language-server /usr/local/bin/lua-language-server \
 && curl -fsSL "https://github.com/JohnnyMorganz/StyLua/releases/download/v${STYLUA_VERSION}/stylua-linux-x86_64.zip" \
      -o /tmp/stylua.zip \
 && unzip /tmp/stylua.zip -d /usr/local/bin && chmod +x /usr/local/bin/stylua \
 && npm install -g "factoriomod-debug@${FMTK_VERSION}" \
 && rm -rf /var/lib/apt/lists/* /tmp/* /root/.npm /root/.cache

# LuaLS writes logs/meta here; keep it writable for any --user uid.
ENV HOME=/tmp/home
RUN mkdir -p /tmp/home && chmod 1777 /tmp/home

WORKDIR /work
