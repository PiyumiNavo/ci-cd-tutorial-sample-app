FROM python:3.12-slim

WORKDIR /sample-app

COPY . /sample-app/

RUN pip install --no-cache-dir -r requirements.txt -r requirements-server.txt

EXPOSE 8000

CMD ["/bin/sh", "-c", "flask db upgrade && python seed.py && gunicorn app:app -b 0.0.0.0:${PORT:-8000}"]