FROM nginx:alpine
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
