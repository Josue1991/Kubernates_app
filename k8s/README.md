# Kubernetes local para BusinessApp

## Requisitos

- Docker Desktop con Kubernetes activado, o
- Kind/k3d

## Construir imágenes locales

Desde la raíz del proyecto:

```powershell
docker build -t business-gateway:local ./Business-Gateway
docker build -t business-security:local ./Business-Security
docker build -t business-licensing:local ./Business-Licensing
docker build -t erp-crm-service-net8:local ./erp-crm-service-net8
docker build -t business-openai:local ./erp-OpenIA/AIService
```

## Desplegar

```powershell
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/postgres.yaml
kubectl apply -f k8s/redis.yaml
kubectl apply -f k8s/security.yaml
kubectl apply -f k8s/licensing.yaml
kubectl apply -f k8s/crm.yaml
kubectl apply -f k8s/openai.yaml
kubectl apply -f k8s/gateway.yaml
```

## Verificar

```powershell
kubectl get pods -n businessapp
kubectl get svc -n businessapp
```

## Probar

El gateway quedará expuesto en:

```powershell
http://localhost:30400/health
```
