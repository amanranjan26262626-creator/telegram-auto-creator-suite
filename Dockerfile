FROM python:3.12-slim
# tgcrypto has no wheel for this image and must compile: needs a compiler + headers
RUN apt-get update && apt-get install -y --no-install-recommends gcc python3-dev libssl-dev && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY auto_creator ./auto_creator
COPY run_auto_creator.py .
CMD ["python", "-u", "run_auto_creator.py"]
