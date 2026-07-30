#Pegar o Diretório atual
$scriptDirectory = Split-Path -Parent $MyInvocation.MyCommand.Definition

#Arquivo saída com todos sql
$outputFile = Join-Path -Path $scriptDirectory -ChildPath "migration.sql"

#Verifica se arquivo ja existe, se sim deleta
if (Test-Path $outputFile) {
    Remove-Item $outputFile
}

#Pega conteudo dos arquivos
$sqlFiles = Get-ChildItem -Path $scriptDirectory -Filter "*.sql" -File | Sort-Object Name

#Concatena Arquivos
foreach ($file in $sqlFiles) {
    Get-Content $file.FullName | Out-File -Append -FilePath $outputFile
    "GO" | Out-File -Append -FilePath $outputFile
}

Write-Host "Arquivo migration.sql gerado com sucesso em: $outputFile"