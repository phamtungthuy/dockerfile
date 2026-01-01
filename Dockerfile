FROM vllm/vllm-openai:v0.13.0

# cài tool tải model (nếu chưa có)
RUN pip install -U "huggingface_hub>=0.22.0"

# tải sẵn model DeepSeek vào image
RUN mkdir -p /models/deepseek-ocr \
 && huggingface-cli download deepseek-ai/DeepSeek-OCR \
      --local-dir /models/deepseek-ocr

ENV HF_HUB_OFFLINE=1
ENV VLLM_WORKDIR=/models

# vLLM server mặc định
CMD ["python3","-m","vllm.entrypoints.openai.api_server","--model","/models/deepseek-ocr"]
