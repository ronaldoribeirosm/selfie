$sh = Invoke-RestMethod 'https://raw.githubusercontent.com/ronaldoribeirosm/selfie/main/selfie.sh'
$frames = foreach ($m in [regex]::Matches($sh, "echo '([A-Za-z0-9+/=]+)'")) {
  $ms = New-Object IO.MemoryStream(,[Convert]::FromBase64String($m.Groups[1].Value))
  $gz = New-Object IO.Compression.GZipStream($ms, [IO.Compression.CompressionMode]::Decompress)
  (New-Object IO.StreamReader($gz)).ReadToEnd()
}
$e = [char]27
try {
  [Console]::Write("$e[?1049h$e[?25l$e[2J")
  while ($true) {
    foreach ($f in $frames) {
      [Console]::Write("$e[H$f")
      Start-Sleep -Milliseconds 120
    }
  }
} finally {
  [Console]::Write("$e[0m$e[?25h$e[?1049l")
}
