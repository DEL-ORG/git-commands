# git-commands

A static Git and GitHub learning guide, served with Nginx.

Build an image independently of deployment:

```sh
docker build -t git-commands:1.0.0 .
```

Deploy the prebuilt image with Docker Compose (requires Docker with the Compose plugin):

```sh
IMAGE_TAG=1.0.0 docker compose up -d
```

Compose only deploys images; it does not build them. `IMAGE_NAME` defaults to
`git-commands` and `IMAGE_TAG` defaults to `latest`. Set these variables in your
shell or a local `.env` file to choose the image and version to deploy.

Optionally tag and push the image to a registry (replace the example registry
and namespace with your own, and authenticate with `docker login` first):

```sh
docker tag git-commands:1.0.0 registry.example.com/your-team/git-commands:1.0.0
docker push registry.example.com/your-team/git-commands:1.0.0
```

To deploy that version from the registry:

```sh
export IMAGE_NAME=registry.example.com/your-team/git-commands
export IMAGE_TAG=1.0.0
docker compose pull
docker compose up -d
```

Open http://localhost:8080. To use a different host port:

```sh
PORT=3000 IMAGE_TAG=1.0.0 docker compose up -d
```

Check status and logs:

```sh
docker compose ps
docker compose logs -f web
```

Stop and remove the container:

```sh
docker compose down
```
