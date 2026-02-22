$root = "C:\Users\itsme\Desktop\Project_1"
$port = 8080
$listener = New-Object System.Net.HttpListener
$localIP = (Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.PrefixOrigin -eq "Dhcp" -or $_.PrefixOrigin -eq "Manual" } | Select-Object -First 1).IPAddress
$listener.Prefixes.Add("http://localhost:$port/")
$listener.Prefixes.Add("http://${localIP}:$port/")
$listener.Start()

Write-Host "AniWear server running!" -ForegroundColor Cyan
Write-Host "  Local:   http://localhost:$port" -ForegroundColor Green
Write-Host "  Mobile:  http://${localIP}:$port" -ForegroundColor Yellow
Write-Host "Press Ctrl+C to stop" -ForegroundColor DarkGray
Start-Process "http://localhost:$port"

while ($listener.IsListening) {
    $ctx = $listener.GetContext()
    $path = $ctx.Request.Url.LocalPath
    if ($path -eq "/") { $path = "/index.html" }
    $file = Join-Path $root $path.Replace("/", "\")

    if (Test-Path $file) {
        $ext = [System.IO.Path]::GetExtension($file)
        $mimeTypes = @{
            ".html" = "text/html"
            ".css"  = "text/css"
            ".js"   = "application/javascript"
            ".png"  = "image/png"
            ".jpg"  = "image/jpeg"
            ".svg"  = "image/svg+xml"
            ".webp" = "image/webp"
            ".json" = "application/json"
        }
        $ct = if ($mimeTypes.ContainsKey($ext)) { $mimeTypes[$ext] } else { "application/octet-stream" }
        $ctx.Response.ContentType = $ct
        $bytes = [System.IO.File]::ReadAllBytes($file)
        $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
    }
    else {
        $ctx.Response.StatusCode = 404
        $bytes = [System.Text.Encoding]::UTF8.GetBytes("Not Found")
        $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
    }
    $ctx.Response.Close()
}
