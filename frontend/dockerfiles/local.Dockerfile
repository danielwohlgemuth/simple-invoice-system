FROM nginx:1.29.4-alpine AS runner
COPY ./build/web /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]