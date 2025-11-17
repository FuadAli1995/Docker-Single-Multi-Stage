#Single Stage
#FROM python:3.8-slim

#WORKDIR /app

#COPY . .

#RUN apt-get update && apt-get install -y \
    #gcc \
    #python3-dev \
    #libmariadb-dev \
    #pkg-config

#RUN pip install flask mysqlclient

#EXPOSE 5002

#CMD ["python", "hello_flask/app.py"]

#Multi stage

#Stage 1
FROM python:3.8-slim as Build

WORKDIR /app

RUN apt-get update && apt-get install -y \
    gcc \
    python3-dev \
    libmariadb-dev \
    pkg-config

COPY . .

# Install dependencies into a portable directory
RUN pip install flask mysqlclient

# Stage 2: Production stage
FROM python:3.8-slim

WORKDIR /app

# Copy installed packages from build stage
COPY --from=Build /app /app


EXPOSE 5002

CMD ["python", "hello_flask/app.py"]


