$key = Read-Host "Paste Foundry resource Key 1"
curl.exe "https://foundry-lab9-mms.cognitiveservices.azure.com/translator/document/batches/8d408eac-cb34-4192-9430-306691a21da8?api-version=2024-05-01" --header "Ocp-Apim-Subscription-Key: $key"
