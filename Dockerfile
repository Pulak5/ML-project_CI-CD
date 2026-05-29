FROM python:3.11-slim-bookworm
WORKDIR /app
COPY requirements.txt .
RUN apt update -y && apt install awscli -y
RUN pip install --no-cache-dir -r requirements.txt
COPY . /app
CMD ["python3", "application.py"]