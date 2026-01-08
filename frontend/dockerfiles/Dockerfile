FROM ghcr.io/cirruslabs/flutter:3.38.5 AS builder
WORKDIR /app

COPY pubspec.* ./
RUN flutter pub get

COPY . /app
RUN flutter build web

FROM nginx:1.29.4-alpine AS runner
COPY dockerfiles/nginx.conf /etc/nginx/nginx.conf
COPY --from=builder /app/build/web /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]