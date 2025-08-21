#!/bin/bash

# K8N Build and Deploy Script
# Dieses Skript baut das Docker Image und deployed es in Kubernetes

set -e  # Exit on any error

# Farben für Output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Konfiguration
IMAGE_NAME="k8n-simple-app"
IMAGE_TAG="latest"
NAMESPACE="k8n-learning"

echo -e "${BLUE}🚀 K8N Build and Deploy Script${NC}"
echo "=================================="

# Prüfe ob Docker läuft
if ! docker info > /dev/null 2>&1; then
    echo -e "${RED}❌ Docker ist nicht verfügbar. Bitte starte Docker Desktop.${NC}"
    exit 1
fi

# Prüfe ob kubectl verfügbar ist
if ! command -v kubectl &> /dev/null; then
    echo -e "${RED}❌ kubectl ist nicht installiert.${NC}"
    exit 1
fi

echo -e "${YELLOW}📦 Baue Docker Image...${NC}"
cd apps/simple-app
docker build -t ${IMAGE_NAME}:${IMAGE_TAG} .
cd ../..

echo -e "${GREEN}✅ Docker Image erfolgreich gebaut${NC}"

# Prüfe ob Namespace existiert, erstelle ihn falls nicht
if ! kubectl get namespace ${NAMESPACE} &> /dev/null; then
    echo -e "${YELLOW}📁 Erstelle Namespace ${NAMESPACE}...${NC}"
    kubectl apply -f k8s/namespaces/
fi

echo -e "${YELLOW}🔧 Deploye Kubernetes Ressourcen...${NC}"

# Deploye ConfigMap
kubectl apply -f k8s/configmaps/

# Deploye Deployment
kubectl apply -f k8s/deployments/

# Deploye Service
kubectl apply -f k8s/services/

echo -e "${GREEN}✅ Deployment abgeschlossen!${NC}"

# Warte auf Pods
echo -e "${YELLOW}⏳ Warte auf Pods...${NC}"
kubectl wait --for=condition=ready pod -l app=k8n-simple-app -n ${NAMESPACE} --timeout=120s

echo -e "${GREEN}🎉 Deployment erfolgreich!${NC}"
echo ""
echo -e "${BLUE}📊 Status:${NC}"
kubectl get pods -n ${NAMESPACE}
echo ""
echo -e "${BLUE}🌐 Service:${NC}"
kubectl get svc -n ${NAMESPACE}
echo ""
echo -e "${YELLOW}💡 Nächste Schritte:${NC}"
echo "1. Port-Forward zum Service: kubectl port-forward svc/k8n-simple-app-service 8080:80 -n ${NAMESPACE}"
echo "2. Öffne http://localhost:8080 im Browser"
echo "3. Health Check: http://localhost:8080/health"
