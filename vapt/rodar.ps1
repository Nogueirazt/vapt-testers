# Dispara os testadores de IA no Vapt (Android) e mostra o andamento.
# Uso, na pasta do repositório:
#   powershell -ExecutionPolicy Bypass -File .\vapt\rodar.ps1                 # os 4 personagens do Vapt
#   powershell -ExecutionPolicy Bypass -File .\vapt\rodar.ps1 -Personas cida   # só um (mais barato)
#   powershell -ExecutionPolicy Bypass -File .\vapt\rodar.ps1 -Modelo haiku    # modelo mais barato
#
# O APK não é compilado aqui: ele é baixado do link guardado no segredo BUILD_ARGS
# (link do build "preview" do EAS, que aponta para o Supabase de testes).
param(
  [string]$Personas = "cida,rafael,bia,jorge",
  [string]$Modelo = "sonnet",
  [switch]$Video
)
$ErrorActionPreference = "Stop"
gh auth status *> $null; if ($LASTEXITCODE -ne 0) { Write-Host "Faça login primeiro: gh auth login"; exit 1 }

$segredos = (gh secret list --json name -q ".[].name") -split "`n"
foreach ($s in "ARTIFACT_PASSPHRASE", "BUILD_ARGS") {
  if ($segredos -notcontains $s) { Write-Host "Falta o segredo $s. Veja vapt/LEIAME.md."; exit 1 }
}
if (($segredos -notcontains "CLAUDE_CODE_OAUTH_TOKEN") -and ($segredos -notcontains "ANTHROPIC_API_KEY")) {
  Write-Host "Falta o acesso ao Claude: rode .\setup.ps1"; exit 1
}
if ($segredos -notcontains "VAPT_TEST_ACCOUNTS") {
  Write-Host "Aviso: sem o segredo VAPT_TEST_ACCOUNTS os testadores param no login. Veja vapt/LEIAME.md."
}

$gravar = if ($Video) { "true" } else { "false" }
gh workflow run agent-testers.yml `
  -f app_dir=. `
  -f app_id=br.com.vapt.app `
  -f framework=native `
  -f 'android_build=curl -fsSL -o vapt.apk $BUILD_ARGS_SECRET' `
  -f apk_path=vapt.apk `
  -f android_personas=$Personas `
  -f ios_personas=none `
  -f brief=briefs/vapt.md `
  -f model=$Modelo `
  -f record_video=$gravar
if ($LASTEXITCODE -ne 0) { exit 1 }

Start-Sleep -Seconds 5
$id = gh run list --workflow agent-testers.yml --limit 1 --json databaseId -q ".[0].databaseId"
Write-Host ""
Write-Host "Rodando: execução $id (uns 20 a 40 minutos)."
Write-Host "Quando terminar, junte os relatórios com:"
Write-Host "  bash scripts/collect.sh $id"
gh run watch $id
