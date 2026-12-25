# Week 3: Run SciSphere with Docker

The Dockerfile packages the static SciSphere website with Nginx. It copies only the public website files into the image, exposes port 80, and checks that the home page responds.

## 1. Confirm Docker Desktop is ready

Open Docker Desktop and wait until it reports that the engine is running. In PowerShell or Git Bash, run:

```bash
docker --version
docker info
```

## 2. Build the image

From the repository folder:

```bash
docker build -t scisphere-school:week3 .
```

## 3. Run the container and open the site

```bash
docker run -d --name scisphere-school -p 8080:80 scisphere-school:week3
```

Open <http://localhost:8080> in Chrome. To check the container and its logs:

```bash
docker ps
docker logs scisphere-school
```

Stop and remove the container when finished:

```bash
docker stop scisphere-school
docker rm scisphere-school
```

## 4. Optional: publish the image to Docker Hub

Create/sign in to Docker Hub, then replace `YOUR_DOCKERHUB_USERNAME` with your Docker Hub username:

```bash
docker login
docker tag scisphere-school:week3 YOUR_DOCKERHUB_USERNAME/scisphere-school:week3
docker push YOUR_DOCKERHUB_USERNAME/scisphere-school:week3
```

Do not put a Docker Hub password or access token in the repository. Use the interactive `docker login` prompt. The repository's `auth-config.js` contains a public Supabase browser key; never add a Supabase secret or service-role key to a frontend or image.

## Build context

The `.dockerignore` file excludes Git metadata, local dependencies, and environment files from the image build context. The Dockerfile copies only the website files needed to serve the static site.
