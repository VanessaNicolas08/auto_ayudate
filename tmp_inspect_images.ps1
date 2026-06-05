Add-Type -AssemblyName System.Drawing
Get-ChildItem -Path 'C:\Users\VaneS\AppData\Roaming\Code\User\workspaceStorage\vscode-chat-images' -Filter 'image-*.png' | Sort-Object Name | ForEach-Object {
    $img = [System.Drawing.Image]::FromFile($_.FullName)
    Write-Host $_.Name $img.Width $img.Height
    $img.Dispose()
}
