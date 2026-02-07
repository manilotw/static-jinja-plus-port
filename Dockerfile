ARG BASE_IMAGE=python:3.12-slim
FROM ${BASE_IMAGE}

ARG SJP_REF=main

WORKDIR /app

ADD https://github.com/MrDave/StaticJinjaPlus/archive/refs/heads/${SJP_REF}.zip /tmp/sjp.zip

RUN if command -v apt-get >/dev/null; then \
        apt-get update && \
        apt-get install -y --no-install-recommends unzip && \
        apt-get clean && \
        rm -rf /var/lib/apt/lists/*; \
    fi

RUN unzip /tmp/sjp.zip \
 && mv StaticJinjaPlus-*/* . \
 && rm -rf /tmp/sjp.zip StaticJinjaPlus-*

RUN pip install --no-cache-dir -r requirements.txt

CMD ["python", "main.py"]
