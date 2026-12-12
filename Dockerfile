FROM ghcr.io/lehigh-university-libraries/python3.13:main@sha256:9ed5bd8aa65a8dbb4e351ab2dc9fdec3bd441bf5c4691d9d0d72e738bdda1e59

WORKDIR /app

COPY requirements.txt /app
RUN uv pip install \
   --break-system-packages \
   --system \
   -r /app/requirements.txt

COPY . /app

ENV FLASK_APP=application:app \
    HOME=/tmp \
    PORT=5000
