FROM ubuntu:24.04@sha256:541f4bc68ba6724c7bbf055e3f8e9fd1be134f690a5521a22e7904249ed82f09
RUN apt-get -o APT::Update::Error-Mode=any update && apt-get install -y --no-install-recommends \
       ca-certificates=20261130ubuntu0.24.04.1 curl=8.5.0-2ubuntu10.18 \
       clang=1:18.0-59~exp2 lld=1:18.0-59~exp2 libc6-dev=2.39-0ubuntu8.14 \
    && rm -rf /var/lib/apt/lists/*
RUN mkdir -p /opt/blood \
    && curl --fail --location --proto '=https' --max-time 300 --retry 2 \
       https://github.com/anomalyco/blood/releases/download/v0.0.28/blood-0.0.28-linux-x86_64.tar.gz -o /tmp/blood.tar.gz \
    && echo '6722f48ec0407017595c0539682077132385607710f1657e3766884a6483365b  /tmp/blood.tar.gz' | sha256sum -c - \
    && tar --no-same-owner -xzf /tmp/blood.tar.gz -C /opt/blood \
    && rm /tmp/blood.tar.gz \
    && test -x /opt/blood/blood && test -s /opt/blood/std-store/sysroot.k2
ENV PATH="/opt/blood:${PATH}" BLOOD_CPU=generic HOME=/home/learner
RUN useradd --create-home --uid 10001 learner \
    && mkdir -p /home/learner/project \
    && chown 10001:10001 /home/learner/project
USER learner
WORKDIR /home/learner
RUN blood --version
COPY --chown=10001:10001 app/package.blood app/main.blood /home/learner/project/
COPY scripts/verify-container.sh /usr/local/bin/verify-blood
WORKDIR /home/learner/project
