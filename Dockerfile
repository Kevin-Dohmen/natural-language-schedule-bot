FROM python:bookworm as base

COPY requirements.txt /tmp/
RUN pip install --no-cache-dir -r /tmp/requirements.txt
COPY ./src /app
WORKDIR /app

ENTRYPOINT [ "python", "app.py" ]
