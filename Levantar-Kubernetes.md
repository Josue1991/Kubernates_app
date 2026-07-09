# Levantar Kubernetes

Este documento describe cómo levantar la pila local de BusinessApp usando Kubernetes en Docker Desktop.

## Requisitos

- Docker Desktop instalado y en ejecución
- Kubernetes habilitado en Docker Desktop
- kubectl instalado y configurado

## Verificar que el cluster esté listo

```powershell
kubectl cluster-info
kubectl get nodes
```

## Aplicar la configuración de Kubernetes

Desde la raíz del proyecto:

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

## Verificar estado

```powershell
kubectl get pods -n businessapp
kubectl get svc -n businessapp
kubectl rollout status deployment/gateway deployment/security deployment/licensing deployment/crm deployment/openai -n businessapp --timeout=300s
```

## Acceso local

Una vez que todos los pods estén en Running:

- Gateway: http://localhost:30400/
- Health: http://localhost:30400/health

## Limpiar la pila

```powershell
kubectl delete namespace businessapp
```
