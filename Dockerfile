FROM python:3.12-slim
WORKDIR /app
COPY app/ /app/
CMD ["python3", "main.py"]
