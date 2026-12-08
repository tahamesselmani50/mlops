FROM python:3.11-slim
LABEL org.opencontainers.image.source="https://github.com/tahamesselmani50/mlops"
WORKDIR /app
COPY requirements-api.txt .
RUN pip install -r requirements-api.txt
COPY app.py .
COPY model/ model/
ENV MODEL_URI=model
EXPOSE 8000
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]