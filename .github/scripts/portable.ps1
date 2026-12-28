# Run from source on a fresh Windows Actions runner, after the portable build.
$ErrorActionPreference = "Stop"
$stage = New-Item -ItemType Directory (Join-Path $env:RUNNER_TEMP "Tally portable")
Copy-Item src-tauri/target/release/tally.exe "$stage/Tally.exe"
Copy-Item ../LICENSE, ../THIRD_PARTY_NOTICES.md, ../docs/portable.txt $stage
$zip = "../out/Tally-Windows-x64-portable.zip"
Compress-Archive -Path "$stage/*" -DestinationPath $zip
$first = Join-Path $env:RUNNER_TEMP "First location"
$second = Join-Path $env:RUNNER_TEMP "Moved copy"
Expand-Archive $zip $first
if ((Get-Item "$first/Tally.exe").VersionInfo.ProductVersion -ne $env:VERSION) {
    throw "Portable executable version mismatch"
}

# Use a real sheet and the launch backup as evidence of which file the app read.
$fixture = '{"version":1,"sheets":[{"id":"test","text":"6 * 85","created":1,"updated":1}],"settings":{"reopenMinutes":17}}'
New-Item -ItemType Directory "$first/Data" | Out-Null
Set-Content "$first/Data/tally.json" $fixture -NoNewline
foreach ($dir in @($first, $second)) {
    $process = Start-Process "$dir/Tally.exe" -WorkingDirectory $env:RUNNER_TEMP -PassThru
    try {
        for ($i = 0; $i -lt 60; $i++) {
            if ($process.HasExited) { throw "Tally exited early" }
            if ((Test-Path "$dir/Data/tally.bak.json") -and (Test-Path "$dir/Data/WebView")) { break }
            Start-Sleep -Milliseconds 500
        }
        if (!(Test-Path "$dir/Data/WebView")) { throw "Missing portable webview profile" }
        if ((Get-Content "$dir/Data/tally.bak.json" -Raw) -ne $fixture) { throw "Portable data mismatch" }
        if (Test-Path "$env:APPDATA/nz.poj.tally.portable/autostart-initialised") { throw "Unexpected startup registration" }
    } finally {
        if (!$process.HasExited) { $process.Kill($true); $process.WaitForExit() }
    }
    if ($dir -eq $first) {
        Start-Sleep -Seconds 2
        Move-Item $first $second
        Rename-Item "$second/Data/tally.bak.json" "first-location.json"
    }
}
