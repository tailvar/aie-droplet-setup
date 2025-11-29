# GPU-ready PyTorch image with CUDA & cuDNN
from pytorch/pytorch:2.4.0-cuda12.1-cudnn9-runtime

# Work in /Workapce inside the container
WORKDIR /workspace

# Install Python dependencies
COPY requirements.txt .
RUN pip install --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

RUN apt-get update && apt-get install -y bash

# copy the rest of the project onto the image
COPY . /workspace

# Default to a bash shell - you can override with docker run...
CMD ["bash"]
