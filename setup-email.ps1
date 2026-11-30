# Writes Gmail SMTP settings into .env (used by setup-email.bat)
param([string]$Gmail, [string]$AppPass)
$p = Join-Path $PSScriptRoot '.env'
if (-not (Test-Path $p)) { Copy-Item (Join-Path $PSScriptRoot '.env.example') $p }
$t = Get-Content $p -Raw
$pass = $AppPass -replace '\s', ''
$set = [ordered]@{
  'MAIL_MAILER' = 'smtp'; 'MAIL_SCHEME' = 'null'; 'MAIL_HOST' = 'smtp.gmail.com'; 'MAIL_PORT' = '587';
  'MAIL_USERNAME' = $Gmail; 'MAIL_PASSWORD' = $pass;
  'MAIL_FROM_ADDRESS' = '"' + $Gmail + '"'; 'MAIL_FROM_NAME' = '"Barangay Amanoaoac"'
}
foreach ($k in $set.Keys) {
  $line = "$k=" + $set[$k]
  if ($t -match "(?m)^$k=.*$") { $t = [regex]::Replace($t, "(?m)^$k=.*$", { param($m) $line }) }
  else { $t += "`r`n$line" }
}
Set-Content -Path $p -Value $t -NoNewline
Write-Host "Saved email settings for $Gmail"
