# StaticJinjaPlus Docker Port

This repository is a Docker port for the StaticJinjaPlus project.

The port allows building Docker images from the StaticJinjaPlus source code
without including the source code itself in this repository.

The user can choose:
- StaticJinjaPlus version (branch or ref)
- Base image (ubuntu or python-slim)

---

## Build image with default settings

By default, the image is built:
- from the `main` branch
- on top of `python:3.12-slim`

```bash
docker build -t static-jinja-plus .
```

---

## Build image with a specific StaticJinjaPlus version

You can choose a branch or ref of StaticJinjaPlus:

```bash
docker build \
  --build-arg SJP_REF=main \
  -t static-jinja-plus:develop .
```

---

## Build image using python-slim base image

```bash
docker build \
  --build-arg BASE_IMAGE=python:3.12-slim \
  -t static-jinja-plus:slim .
```

---

## Build image using ubuntu base image

```bash
docker build \
  --build-arg BASE_IMAGE=ubuntu:22.04 \
  -t static-jinja-plus:ubuntu .
```

---

## Build image with custom version and base image

```bash
docker build \
  --build-arg SJP_REF=main \
  --build-arg BASE_IMAGE=python:3.12-slim \
  -t static-jinja-plus:custom .
```

---

## Notes

- This repository does not contain StaticJinjaPlus source code.
- The source code is downloaded during the Docker build process.
- The build does not use `git clone` or `git checkout`.
