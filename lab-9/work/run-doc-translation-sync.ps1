# Synchronous single-document translation (quickstart REST): no storage or SAS needed.
$key = Read-Host "Paste Foundry resource Key 1"
curl.exe -i -X POST "https://foundry-lab9-mms.cognitiveservices.azure.com/translator/document:translate?targetLanguage=fr&api-version=2024-05-01" `
  -H "Ocp-Apim-Subscription-Key: $key" `
  -F "document=@sample-doc.docx;type=application/vnd.openxmlformats-officedocument.wordprocessingml.document" `
  -o sample-doc-fr.docx -D sync-headers.txt
Get-Content sync-headers.txt | Select-Object -First 12
Get-Item sample-doc-fr.docx | Select-Object Name, Length
