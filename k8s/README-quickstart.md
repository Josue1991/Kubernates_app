# Quickstart Kubernetes local

## Estado actual

El gateway ya está corriendo en el clúster con la imagen local `business-gateway:local`.

## Servicios disponibles

- Gateway: http://localhost:30400/health

## Si quieres subir los demás servicios

### Opción A: usar imágenes públicas base

Puedes cambiar los deployments a imágenes públicas como:
- `nginx:alpine`
- `python:3.11-slim`
- `mcr.microsoft.com/dotnet/aspnet:8.0`

### Opción B: construir imágenes una por una

```powershell
docker build -t business-security:local ./Business-Security
docker build -t business-licensing:local ./Business-Licensing
docker build -t erp-crm-service-net8:local ./erp-crm-service-net8
docker build -t business-openai:local ./erp-OpenIA/AIService
```

## Verificar

```powershell
kubectl get pods -n businessapp
kubectl get svc -n businessapp
```
