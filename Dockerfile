# Stage 1 - Build CSS
FROM node:20-alpine AS builder

WORKDIR /app

COPY package.json .
RUN npm install

COPY . .

RUN npm run build


# Stage 2 - Production (Nginx)
FROM nginx:alpine


COPY --from=builder /app/*.html /usr/share/nginx/html/
COPY --from=builder /app/style.min.css /usr/share/nginx/html/

EXPOSE 80