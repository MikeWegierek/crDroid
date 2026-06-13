
# MAG
adb install (Join-Path $PSScriptRoot ".\magisk.apk")

# APK-GIT_DL
$gitList = Join-Path $PSScriptRoot ".\git.asc"
$apkGitDir = Join-Path $PSScriptRoot ".\apk-git"

New-Item -ItemType Directory -Force -Path $apkGitDir | Out-Null

Get-Content $gitList | Where-Object { $_.Trim() -ne "" } | ForEach-Object {
    $url = $_.Trim()
    $parts = $url -replace "https?://github\.com/", "" -split "/" | Where-Object { $_ -ne "" }
    if ($parts.Count -lt 2) {
        Write-Host "Skipping invalid URL: $url" -ForegroundColor Yellow
        return
    }
    $owner = $parts[0]; $repo = $parts[1]
    $apiUrl = "https://api.github.com/repos/$owner/$repo/releases/latest"

    try {
        $release = Invoke-RestMethod -Uri $apiUrl -Headers @{ "User-Agent" = "ps-adb-installer" }
        $apkAsset = $release.assets | Where-Object { $_.name -like "*.apk" } | Select-Object -First 1
        if ($null -eq $apkAsset) {
            Write-Host "No APK asset in latest release: $owner/$repo" -ForegroundColor Yellow
            return
        }
        $dest = Join-Path $apkGitDir $apkAsset.name
        Write-Host "Downloading $($apkAsset.name) from $owner/$repo..."
        Invoke-WebRequest -Uri $apkAsset.browser_download_url -OutFile $dest
    } catch {
        Write-Host "Failed to fetch release for $owner/$repo`: $_" -ForegroundColor Red
    }
}

# APK-GIT_INI
Get-ChildItem (Join-Path $PSScriptRoot ".\apk-git\*.apk") | ForEach-Object {
    Write-Host "Installing $($_.Name)..." -ForegroundColor Cyan
    adb install -t "$($_.FullName)"
}

# APK
Get-ChildItem ".\apk\*.apk" | ForEach-Object {
    Write-Host "Installing $($_.Name)..." -ForegroundColor Cyan
    adb install -t "$($_.FullName)"
}

# APKM
Get-ChildItem ".\apkms\*" -Include "*.apks","*.apkm" | ForEach-Object {
    $extractDir = ".\apkms\extracted\$($_.BaseName)"
    New-Item -ItemType Directory -Force -Path $extractDir | Out-Null
    Copy-Item $_.FullName "$extractDir\archive.zip"
    Expand-Archive -Force "$extractDir\archive.zip" -DestinationPath $extractDir
    $apks = Get-ChildItem "$extractDir\*.apk"
    if ($apks.Count -gt 0) {
        Write-Host "Installing $($_.Name) ($($apks.Count) splits)..."
        $apkPaths = $apks | ForEach-Object { $_.FullName }
        & adb -s $device install-multiple -t @apkPaths
    }
    Remove-Item -Recurse -Force $extractDir
}

# SET


adb push (Join-Path $PSScriptRoot ".\sdcard\") "/sdcard/"

Start-Sleep -Seconds 10
adb -s $device shell su -c "sh /sdcard/.vlt/setSettings.sh"
Remove-Item -Recurse -Force $apkGitDir
Write-Host "Complete." -ForegroundColor Cyan
