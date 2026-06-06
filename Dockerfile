FROM nginx:alpine
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
RUN echo "<html><body><h1>Frontend Innovatech Chile</h1><p>Desplegado con Docker y GitHub Actions</p></body></html>" > /usr/share/nginx/html/index.html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
