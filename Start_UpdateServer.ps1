[CmdletBinding()]
param(
    [int]$Port = 8765,
    [string]$Root
)

$ErrorActionPreference = "Stop"
if (-not $Root) {
    $Root = $PSScriptRoot
}
$Root = [IO.Path]::GetFullPath($Root)
if (-not (Test-Path -LiteralPath $Root -PathType Container)) {
    throw "Update server root does not exist: $Root"
}

$listener = New-Object Net.Sockets.TcpListener([Net.IPAddress]::Loopback, $Port)
$listener.Start()
Write-Host "CL-Skill update server is running."
Write-Host "Root: $Root"
Write-Host "Manifest: http://127.0.0.1:$Port/manifest.json"
Write-Host "Press Ctrl+C to stop."

$contentTypes = @{
    ".json" = "application/json; charset=utf-8"
    ".zip" = "application/zip"
    ".txt" = "text/plain; charset=utf-8"
    ".md" = "text/plain; charset=utf-8"
    ".cmd" = "text/plain; charset=utf-8"
    ".ps1" = "text/plain; charset=utf-8"
    ".il" = "text/plain; charset=utf-8"
}

try {
    while ($true) {
        $client = $listener.AcceptTcpClient()
        try {
            $stream = $client.GetStream()
            $reader = New-Object IO.StreamReader(
                $stream,
                [Text.Encoding]::ASCII,
                $false,
                1024,
                $true
            )

            $requestLine = $reader.ReadLine()
            if ([string]::IsNullOrWhiteSpace($requestLine)) {
                continue
            }
            while ($true) {
                $headerLine = $reader.ReadLine()
                if ([string]::IsNullOrEmpty($headerLine)) {
                    break
                }
            }

            $parts = $requestLine -split " "
            $method = $parts[0]
            $requestPath = if ($parts.Count -ge 2) { $parts[1] } else { "/" }
            $requestPath = [Uri]::UnescapeDataString(($requestPath -split "\?")[0])
            $relativePath = $requestPath.TrimStart("/").Replace("/", "\")
            $fullPath = [IO.Path]::GetFullPath((Join-Path $Root $relativePath))

            $status = "404 Not Found"
            $body = [Text.Encoding]::UTF8.GetBytes("Not Found")
            $contentType = "text/plain; charset=utf-8"

            if (
                $fullPath.StartsWith($Root, [StringComparison]::OrdinalIgnoreCase) -and
                (Test-Path -LiteralPath $fullPath -PathType Leaf)
            ) {
                $status = "200 OK"
                $body = [IO.File]::ReadAllBytes($fullPath)
                $extension = [IO.Path]::GetExtension($fullPath).ToLowerInvariant()
                if ($contentTypes.ContainsKey($extension)) {
                    $contentType = $contentTypes[$extension]
                }
            }

            $headers = (
                "HTTP/1.1 $status`r`n" +
                "Content-Type: $contentType`r`n" +
                "Content-Length: $($body.Length)`r`n" +
                "Cache-Control: no-store`r`n" +
                "Connection: close`r`n`r`n"
            )
            $headerBytes = [Text.Encoding]::ASCII.GetBytes($headers)
            $stream.Write($headerBytes, 0, $headerBytes.Length)
            if ($method -ne "HEAD") {
                $stream.Write($body, 0, $body.Length)
            }
            $stream.Flush()
            Write-Host "$(Get-Date -Format 'HH:mm:ss') $method $requestPath -> $status"
        }
        catch {
            Write-Warning $_.Exception.Message
        }
        finally {
            $client.Close()
        }
    }
}
finally {
    $listener.Stop()
}
