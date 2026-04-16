FROM pytorch/pytorch:2.2.0-cuda12.1-cudnn8-runtime

WORKDIR /workspace

COPY ml/ ./ml

CMD ["python", "ml/train.py"]