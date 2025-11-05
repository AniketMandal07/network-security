FROM python:3.10-slim-buster
WORKDIR /app
COPY . /app

RUN apy update -y && apt pip install awscli -y

RUN apt-get update && pip install -r requirements.txt
CMD ["python3", "app.py"]