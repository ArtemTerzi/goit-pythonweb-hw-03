FROM python:3.14-slim

WORKDIR /app

COPY . .

RUN pip install pipenv
COPY Pipfile Pipfile.lock ./
RUN pipenv install --system --deploy

EXPOSE 3000

ENTRYPOINT [ "python", "main.py" ]