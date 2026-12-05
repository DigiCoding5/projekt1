# Lokale Vorschau der Website: http://localhost:8080
# Start:  powershell -ExecutionPolicy Bypass -File .\vorschau.ps1
# Beenden: Strg+C
param([int]$Port = 8080)

$root = $PSScriptRoot
$types = @{
  ".html" = "text/html; charset=utf-8"; ".css" = "text/css; charset=utf-8"
  ".js" = "text/javascript; charset=utf-8"; ".svg" = "image/svg+xml"
  ".webp" = "image/webp"; ".png" = "image/png"; ".jpg" = "image/jpeg"
  ".xml" = "application/xml"; ".txt" = "text/plain; charset=utf-8"
  ".woff2" = "font/woff2"; ".ico" = "image/x-icon"
}

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$Port/")
$listener.Start()
Write-Host "Vorschau laeuft auf http://localhost:$Port  (Beenden mit Strg+C)"

try {
  while ($listener.IsListening) {
    $ctx = $listener.GetContext()
    $path = [Uri]::UnescapeDataString($ctx.Request.Url.AbsolutePath).TrimStart("/")
    if ($path -eq "" -or $path.EndsWith("/")) { $path += "index.html" }
    $file = [IO.Path]::GetFullPath((Join-Path $root $path))

    if ($file.StartsWith($root) -and (Test-Path $file -PathType Leaf)) {
      $bytes = [IO.File]::ReadAllBytes($file)
      $ext = [IO.Path]::GetExtension($file).ToLower()
      $ctx.Response.ContentType = if ($types[$ext]) { $types[$ext] } else { "application/octet-stream" }
      $ctx.Response.StatusCode = 200
    } else {
      $bytes = [Text.Encoding]::UTF8.GetBytes("404 - nicht gefunden: $path")
      $ctx.Response.StatusCode = 404
    }
    $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
    $ctx.Response.Close()
    Write-Host "$($ctx.Response.StatusCode) /$path"
  }
} finally {
  $listener.Stop()
}
