#!/bin/bash

helm repo add traefik https://traefik.github.io/charts

helm repo update

helm upgrade --install \
  --namespace traefik --create-namespace \
  --values traefik-values.yaml \
  --version 43.4.0 \
  traefik traefik/traefik