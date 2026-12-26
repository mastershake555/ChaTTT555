FROM python:3.13-slim
ENV PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1
WORKDIR /srv
COPY chattt.zip /tmp/chattt.zip
RUN python -m zipfile -e /tmp/chattt.zip /srv && rm /tmp/chattt.zip \
    && test -f /srv/control/index.html && test -f /srv/pilot.py \
    && pip install --no-cache-dir --only-binary=:all: -r requirements.txt \
    && useradd --create-home pilot
USER pilot
EXPOSE 10000
CMD ["sh","-c","exec python -m uvicorn pilot:app --workers 1 --host 0.0.0.0 --port ${PORT:-10000} --no-access-log --limit-concurrency 32"]
