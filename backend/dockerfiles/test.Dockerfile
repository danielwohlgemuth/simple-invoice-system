FROM dart:3.10.7-sdk AS builder
WORKDIR /app
COPY . /app
RUN dart test