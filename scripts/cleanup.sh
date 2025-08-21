#!/bin/bash

# K8N Cleanup Script
# Dieses Skript entfernt alle Kubernetes-Ressourcen

set -e

# Farben für Output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

NAMESPACE="k8n-learning"

echo -e "${BLUE}🧹 K8N Cleanup Script${NC}"
echo "========================"

echo -e "${YELLOW}⚠️  WARNUNG: Dies wird alle Ressourcen im Namespace '${NAMESPACE}' löschen!${NC}"
read -p "Bist du sicher? (y/N): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${YELLOW}❌ Cleanup abgebrochen${NC}"
    exit 1
fi

echo -e "${YELLOW}🗑️  Lösche Kubernetes Ressourcen...${NC}"

# Lösche alle Ressourcen im Namespace
kubectl delete all --all -n ${NAMESPACE} --ignore-not-found=true
kubectl delete configmap --all -n ${NAMESPACE} --ignore-not-found=true
kubectl delete secret --all -n ${NAMESPACE} --ignore-not-found=true

echo -e "${GREEN}✅ Kubernetes Ressourcen gelöscht${NC}"

echo -e "${YELLOW}🗑️  Lösche Docker Image...${NC}"
docker rmi k8n-simple-app:latest --force 2>/dev/null || true

echo -e "${GREEN}✅ Cleanup abgeschlossen!${NC}"
