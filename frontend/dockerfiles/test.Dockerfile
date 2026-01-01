FROM ghcr.io/cirruslabs/flutter:3.38.5 AS builder
WORKDIR /app
COPY . /app
RUN flutter test