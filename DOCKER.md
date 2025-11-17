# Docker usage

This project can be containerized and served via `nginx` using the provided `Dockerfile` and `nginx.conf`.

Build a local Docker image:

```powershell
docker build -t <your-username>/hospital-frontend:latest .
```

Run the image locally:

```powershell
docker run -p 8080:80 --rm <your-username>/hospital-frontend:latest
```

Then open `http://localhost:8080`.

Use `docker-compose` (production build + serve):

```powershell
docker compose build --no-cache
docker compose up -d
```

Development mode with `docker-compose` (bind-mounted source, hot reloading):

```powershell
docker-compose run --service-ports dev
```

Push to Docker Hub (replace `<your-username>`):

```powershell
docker login

# If you want to push using docker compose: set `DOCKER_IMAGE` or replace `<your-username>` in `docker-compose.yml`.
# Example (PowerShell):
${env:DOCKER_IMAGE = '<your-username>/hospital-frontend:latest'}
docker compose build --no-cache
docker compose push
```

Notes:
- Replace `<your-username>` with your Docker Hub username or your registry path.
- The `Dockerfile` uses a multi-stage build: Node builds the production `dist/` and `nginx` serves the built files.
