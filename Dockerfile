# Multi-stage build: build with Node, serve static files with nginx
FROM node:20-alpine AS builder
WORKDIR /app

# Install deps (use CI for reproducible installs)
COPY package*.json ./
RUN npm ci

# Copy source and build
COPY . .
RUN npm run build

FROM nginx:stable-alpine AS production
COPY --from=builder /app/dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
