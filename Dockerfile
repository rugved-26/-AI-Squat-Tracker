FROM python:3.10-slim

ENV DEBIAN_FRONTEND=noninteractive

# Install system deps for OpenCV/ffmpeg
RUN apt-get update \
    && apt-get install -y --no-install-recommends ffmpeg libgl1 libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy and install Python dependencies
COPY requirements.txt /app/requirements.txt
RUN pip install --no-cache-dir -r /app/requirements.txt

# Copy project
COPY . /app

# Default: run the tracker (note: Docker containers usually don't have access to a host webcam).
CMD ["python", "main.py"]
