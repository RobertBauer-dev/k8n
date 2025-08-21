# K8N - Kubernetes Learning Project

Ein professionelles Kubernetes-Projekt zum Lernen und Deployen von Anwendungen.

## Projektstruktur

```
k8n/
├── k8s/                    # Kubernetes Manifests
│   ├── namespaces/         # Namespace-Definitionen
│   ├── deployments/        # Deployment-Konfigurationen
│   ├── services/          # Service-Definitionen
│   ├── configmaps/        # ConfigMap-Definitionen
│   └── secrets/           # Secret-Definitionen
├── apps/                  # Anwendungs-Code
│   └── simple-app/        # Einfache Demo-Anwendung
├── scripts/               # Deployment-Skripte
├── docs/                  # Dokumentation
└── helm/                  # Helm Charts (später)
```

## Setup

1. **Prerequisites installieren:**
   - Docker Desktop mit Kubernetes
   - kubectl CLI
   - Helm (optional)

2. **Namespace erstellen:**
   ```bash
   kubectl apply -f k8s/namespaces/
   ```

3. **Anwendung deployen:**
   ```bash
   kubectl apply -f k8s/
   ```

## Nächste Schritte

- [ ] Einfache Demo-Anwendung erstellen
- [ ] Kubernetes Manifests definieren
- [ ] Deployment-Skripte schreiben
- [ ] Monitoring und Logging hinzufügen
- [ ] CI/CD Pipeline aufsetzen
