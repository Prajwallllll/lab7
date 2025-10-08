
FROM python:3.9-slim

WORKDIR /app

COPY requirements.txt requirements.txt
RUN pip install -r requirements.txt

COPY . .


ENV FLASK_RUN_HOST=0.0.0.0
ENV FLASK_RUN_PORT=5000


EXPOSE ${FLASK_RUN_PORT}

CMD ["python", "app.py"]

