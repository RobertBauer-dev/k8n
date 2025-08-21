# Getting Started mit K8N

## Voraussetzungen

Bevor du mit dem K8N-Projekt beginnst, stelle sicher, dass du folgende Tools installiert hast:

### 1. Docker Desktop
- Lade Docker Desktop von [docker.com](https://www.docker.com/products/docker-desktop) herunter
- Installiere und starte Docker Desktop
- Aktiviere Kubernetes in den Docker Desktop Einstellungen

### 2. kubectl CLI
```bash
# macOS (mit Homebrew)
brew install kubectl

# Oder direkt herunterladen
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/darwin/amd64/kubectl"
chmod +x kubectl
sudo mv kubectl /usr/local/bin/
```

### 3. Optional: Helm
```bash
# macOS (mit Homebrew)
brew install helm
```

## Erste Schritte

### 1. Projekt klonen/setup
```bash
git clone <repository-url>
cd k8n
```

### 2. Anwendung deployen
```bash
# Führe das Build- und Deploy-Skript aus
./scripts/build-and-deploy.sh
```

### 3. Anwendung testen
```bash
# Port-Forward zum Service
kubectl port-forward svc/k8n-simple-app-service 8080:80 -n k8n-learning

# Öffne im Browser: http://localhost:8080
```

## Kubernetes-Konzepte erklärt

### Namespace
- Isoliert Ressourcen in Kubernetes
- Unser Namespace: `k8n-learning`

### Deployment
- Verwaltet Pods und stellt sicher, dass die gewünschte Anzahl läuft
- Unser Deployment: `k8n-simple-app` mit 3 Replicas

### Service
- Bietet einen stabilen Endpunkt für Pods
- Unser Service: `k8n-simple-app-service` (ClusterIP)

### ConfigMap
- Speichert Konfigurationsdaten
- Unser ConfigMap: `k8n-app-config`

## Nützliche kubectl Befehle

```bash
# Pods anzeigen
kubectl get pods -n k8n-learning

# Services anzeigen
kubectl get svc -n k8n-learning

# Logs eines Pods anzeigen
kubectl logs <pod-name> -n k8n-learning

# In einen Pod einsteigen
kubectl exec -it <pod-name> -n k8n-learning -- /bin/sh

# Deployment Status
kubectl describe deployment k8n-simple-app -n k8n-learning

# Events im Namespace
kubectl get events -n k8n-learning
```

## Troubleshooting

### Pod startet nicht
```bash
# Pod Details anzeigen
kubectl describe pod <pod-name> -n k8n-learning

# Logs anzeigen
kubectl logs <pod-name> -n k8n-learning
```

### Service nicht erreichbar
```bash
# Service Details
kubectl describe svc k8n-simple-app-service -n k8n-learning

# Endpoints prüfen
kubectl get endpoints -n k8n-learning
```

## Nächste Schritte

1. **Ingress hinzufügen** - Für externen Zugriff
2. **Persistent Volumes** - Für Datenpersistenz
3. **Secrets** - Für sensitive Daten
4. **Helm Charts** - Für besseres Deployment Management
5. **Monitoring** - Prometheus und Grafana
6. **CI/CD Pipeline** - Automatisierte Deployments
