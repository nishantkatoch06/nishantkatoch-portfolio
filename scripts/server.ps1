$port = 8080
$folder = Join-Path (Split-Path -Parent $PSScriptRoot) "frontend"
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$port/")
$listener.Start()
Write-Output "Server running at http://localhost:$port/"

while ($listener.IsListening) {
    try {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response

        $path = $request.Url.LocalPath
        if ($path -eq "/" -or $path -eq "") {
            $path = "/index.html"
        }

        $localPath = Join-Path $folder ($path.TrimStart('/'))
        if (Test-Path $localPath -PathType Leaf) {
            $response.Headers.Add("Cache-Control", "no-cache, no-store, must-revalidate")
            $response.Headers.Add("Pragma", "no-cache")
            $response.Headers.Add("Expires", "0")
            $bytes = [System.IO.File]::ReadAllBytes($localPath)
            if ($localPath.EndsWith(".html")) {
                $response.ContentType = "text/html; charset=utf-8"
            } elseif ($localPath.EndsWith(".css")) {
                $response.ContentType = "text/css"
            } elseif ($localPath.EndsWith(".js")) {
                $response.ContentType = "application/javascript"
            } elseif ($localPath.EndsWith(".jpg") -or $localPath.EndsWith(".jpeg")) {
                $response.ContentType = "image/jpeg"
            } elseif ($localPath.EndsWith(".png")) {
                $response.ContentType = "image/png"
            } elseif ($localPath.EndsWith(".svg")) {
                $response.ContentType = "image/svg+xml"
            } elseif ($localPath.EndsWith(".mp4")) {
                $response.ContentType = "video/mp4"
            } elseif ($localPath.EndsWith(".webm")) {
                $response.ContentType = "video/webm"
            }
            $response.ContentLength64 = $bytes.Length
            $response.OutputStream.Write($bytes, 0, $bytes.Length)
        } else {
            $response.StatusCode = 404
            $buffer = [System.Text.Encoding]::UTF8.GetBytes("404 Not Found")
            $response.ContentLength64 = $buffer.Length
            $response.OutputStream.Write($buffer, 0, $buffer.Length)
        }
        $response.Close()
    } catch {
        # ignore error and keep running
    }
}
