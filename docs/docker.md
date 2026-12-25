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

The image has been pushed as [`urx96/scisphere-school:week3`](https://hub.docker.com/r/urx96/scisphere-school). To download and run it on another machine:

```bash
docker login
docker pull urx96/scisphere-school:week3
docker run -d --name scisphere-school -p 8080:80 urx96/scisphere-school:week3
```

To rebuild and publish an updated version:

```bash
docker build -t scisphere-school:week3 .
docker tag scisphere-school:week3 urx96/scisphere-school:week3
docker push urx96/scisphere-school:week3
```

Do not put a Docker Hub password or access token in the repository. Use the interactive `docker login` prompt. The repository's `auth-config.js` contains a public Supabase browser key; never add a Supabase secret or service-role key to a frontend or image.

## Build context

The `.dockerignore` file excludes Git metadata, local dependencies, and environment files from the image build context. The Dockerfile copies only the website files needed to serve the static site.
