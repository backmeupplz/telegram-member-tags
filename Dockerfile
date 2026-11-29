FROM oven/bun:1.4.5-slim@sha256:b780593f3e10918cbdaec3d5a08d52224b9198069a65eb47812085c2ec007643
WORKDIR /app
# Bun images are never re-pushed, so pull Debian's zlib1g (CVE-2026-85091) and libzstd1 (CVE-2026-124851) security fixes here
RUN apt-get update && apt-get install -y --no-install-recommends --only-upgrade zlib1g libzstd1 && rm -rf /var/lib/apt/lists/*
COPY package.json bun.lockb ./
RUN --mount=type=cache,target=/root/.bun/install/cache bun install --frozen-lockfile --production --backend=copyfile
COPY . .
ENV NODE_ENV=production
CMD ["bun", "src/index.ts"]
