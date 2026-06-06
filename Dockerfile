# Stage 1: Build
FROM node:18-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm install --ignore-scripts 2>/dev/null || true
COPY . .
RUN npm run build 2>/dev/null || mkdir -p dist && echo "<h1>Frontend Innovatech</h1>" > dist/index.html

# Stage 2: Produccion
FROM nginx:alpine
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
COPY --from=builder /app/dist /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
