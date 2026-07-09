param(
    [Parameter(Mandatory=$false)]
    [ValidateSet('up','down')]
    [string]$Action = 'up'
)

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$projectRoot = Resolve-Path (Join-Path $root '..')

if ($Action -eq 'up') {
    Write-Host 'Aplicando recursos de Kubernetes...' -ForegroundColor Cyan
    kubectl apply -f "$projectRoot/k8s/namespace.yaml"
    kubectl apply -f "$projectRoot/k8s/postgres.yaml"
    kubectl apply -f "$projectRoot/k8s/redis.yaml"
    kubectl apply -f "$projectRoot/k8s/security.yaml"
    kubectl apply -f "$projectRoot/k8s/licensing.yaml"
    kubectl apply -f "$projectRoot/k8s/crm.yaml"
    kubectl apply -f "$projectRoot/k8s/openai.yaml"
    kubectl apply -f "$projectRoot/k8s/gateway.yaml"

    Write-Host 'Esperando readiness...' -ForegroundColor Cyan
    kubectl rollout status deployment/gateway deployment/security deployment/licensing deployment/crm deployment/openai -n businessapp --timeout=300s

    Write-Host 'Estado actual:' -ForegroundColor Green
    kubectl get pods -n businessapp
    kubectl get svc -n businessapp
}
else {
    Write-Host 'Eliminando recursos de Kubernetes...' -ForegroundColor Yellow
    kubectl delete namespace businessapp --ignore-not-found=true
    Write-Host 'Listo.' -ForegroundColor Green
}
