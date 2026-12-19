FROM python:3.12-slim

RUN apt-get update && apt-get install -y curl

WORKDIR /app

CMD sha256sum -c SHA256SUMS \
    && mkdir -p work \
    && cp --update=none config.json work/config.json \
    && exec ./start.sh --config work/config.json
