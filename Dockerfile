ARG BASE_IMAGE=python:3.12-slim@sha256:9e01bf1ae5db7649a236da7be1e94ffbbbdd7a93f867dd0d8d5720d9e1f89fab
FROM ${BASE_IMAGE}

ARG SJP_REF=main

WORKDIR /app

ADD --checksum=sha256:REPLACE_WITH_REAL_SHA256 \
    https://codeload.github.com/MrDave/StaticJinjaPlus/zip/refs/heads/${SJP_REF} \
    /tmp/sjp.zip

RUN if command -v apt-get >/dev/null; then \
        apt-get update && \
        apt-get install -y --no-install-recommends unzip python3 python3-pip && \
        apt-get clean && \
        rm -rf /var/lib/apt/lists/*; \
    fi

RUN unzip /tmp/sjp.zip \
    && mv StaticJinjaPlus-*/* . \
    && rm -rf /tmp/sjp.zip StaticJinjaPlus-*

RUN pip install --no-cache-dir -r requirements.txt

CMD ["python", "main.py"]
