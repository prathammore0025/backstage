# Backstage Platform on K3s

A production-ready Backstage deployment running on Kubernetes (K3s) with PostgreSQL.

---

# Repository Structure

```
backstage/
│
├── backstage/
│   ├── packages/
│   ├── app-config.yaml
│   ├── app-config.production.yaml
│   ├── package.json
│   └── ...
│
├── backstage-k8s-manifests/
│   ├── postgres.yaml
│   ├── backstage.yaml
│   ├── app-config.yaml
│   └── rbac.yaml
│
└── backstage-lab/
```

---

# Technology Stack

- Backstage
- Kubernetes (K3s)
- PostgreSQL 16
- Docker
- Node.js 22
- Yarn 4
- TypeScript

---

# Features

- Software Catalog
- Kubernetes Plugin
- Scaffolder
- TechDocs
- Search
- Notifications
- Signals
- GitHub Authentication
- PostgreSQL Backend

---

# Prerequisites

Install:

- Docker
- K3s
- kubectl
- Node.js 22+
- Yarn 4
- Git

---

# Clone Repository

```bash
git clone https://github.com/<username>/<repository>.git

cd backstage/backstage
```

---

# Install Dependencies

```bash
yarn install --immutable
```

---

# Build

```bash
yarn tsc

yarn build:backend
```

---

# Build Docker Image

```bash
yarn build-image
```

---

# Import Image into K3s

```bash
docker save backstage:latest -o backstage.tar

sudo k3s ctr images import backstage.tar
```

---

# Deploy PostgreSQL

```bash
kubectl apply -f backstage-k8s-manifests/postgres.yaml
```

---

# Deploy RBAC

```bash
kubectl apply -f backstage-k8s-manifests/rbac.yaml
```

---

# Deploy ConfigMap

```bash
kubectl apply -f backstage-k8s-manifests/app-config.yaml
```

---

# Deploy Backstage

```bash
kubectl apply -f backstage-k8s-manifests/backstage.yaml
```

---

# Verify

```bash
kubectl get pods -n backstage

kubectl get svc -n backstage

kubectl get deployments -n backstage
```

---

# Access Backstage

```
http://<NODE-IP>:30070
```

---

# Useful Commands

Restart deployment

```bash
kubectl rollout restart deployment backstage -n backstage
```

View logs

```bash
kubectl logs deployment/backstage -n backstage
```

Describe deployment

```bash
kubectl describe deployment backstage -n backstage
```

Delete deployment

```bash
kubectl delete -f backstage-k8s-manifests/backstage.yaml
```

---

# Repository Contents

- Complete Backstage source
- Kubernetes manifests
- PostgreSQL configuration
- RBAC configuration
- Deployment manifests
- Sample lab resources

---

# License

Apache 2.0
