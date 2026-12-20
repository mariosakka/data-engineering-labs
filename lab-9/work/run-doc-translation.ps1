# Async batch document translation (quickstart REST). Secrets are pasted by you, never stored in this file.
$endpoint = "https://foundry-lab9-mms.cognitiveservices.azure.com"
$base = "https://stlab9mms2026.blob.core.windows.net"

function Read-Sas($container, $perm) {
  while ($true) {
    $v = (Read-Host "Paste $container Blob SAS token or URL ($perm)").Trim()
    $tok = $v.Substring($v.IndexOf("?") + 1)          # works for URL or bare token
    if ($tok -match "sp=$perm" -and $tok -match "&sig=.+%3D$") { return "$base/${container}?$tok" }
    Write-Host "Invalid or truncated (needs sp=$perm and a signature ending in %3D). Copy again with the copy icon." -ForegroundColor Red
  }
}
$src = Read-Sas "source" "rl"
$tgt = Read-Sas "target" "wl"
$key = Read-Host "Paste Foundry resource Key 1"

@{ inputs = @(@{ storageType = "File"; source = @{ sourceUrl = $src; storageSource = "AzureBlob" };
    targets = @(@{ targetUrl = $tgt; storageSource = "AzureBlob"; language = "fr" }) }) } |
  ConvertTo-Json -Depth 6 | Set-Content -Encoding ascii document-translation.json

curl.exe "$endpoint/translator/document/batches?api-version=2024-05-01" -i -X POST `
  --header "Content-Type: application/json" --header "Ocp-Apim-Subscription-Key: $key" `
  --data "@document-translation.json"

Remove-Item document-translation.json   # contains the SAS URLs
