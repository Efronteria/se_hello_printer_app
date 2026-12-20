FROM python:3.14

WORKDIR /app

COPY requirements.txt .
RUN pip install -r requirements.txt

COPY hello_world/ ./hello_world/
COPY main.py .

EXPOSE 5000

CMD ["flask", "--app", "hello_world", "run", "--host=0.0.0.0"]
