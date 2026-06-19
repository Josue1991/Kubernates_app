$services = @(
    @{name="Gateway";        url="http://localhost:4000/health"},
    @{name="Security";       url="http://localhost:8000/health"},
    @{name="Licensing";      url="http://localhost:3001/api/health"},
    @{name="CRM";            url="http://localhost:8003/health"},
    @{name="Log";            url="http://localhost:3005/health"},
    @{name="Mensajeria";     url="http://localhost:3006/health"},
    @{name="Notificaciones"; url="http://localhost:3007/health"},
    @{name="Report";         url="http://localhost:3008/health"}
)

foreach ($s in $services) {
    try {
        $r = Invoke-WebRequest -Uri $s.url -TimeoutSec 8 -ErrorAction Stop
        Write-Host "$($s.name): HTTP $($r.StatusCode) - OK"
    }
    catch {
        Write-Host "$($s.name): ERROR - $($_.Exception.Message)"
    }
}
