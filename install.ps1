# Instala (ou atualiza) o ForPM no Windows a partir da versão mais recente em
# https://github.com/ronaldcampanari/forpm/releases/latest
#
#   irm https://raw.githubusercontent.com/ronaldcampanari/forpm/main/install.ps1 | iex
#
# Baixa o instalador, confere o SHA-256 com o SHA256SUMS.txt da mesma versão e
# instala em modo silencioso, só para o seu usuário (sem senha de administrador).
# Não envia nenhum dado: só baixa do GitHub. Funciona no Windows PowerShell 5.1
# (o que já vem no Windows) e no PowerShell 7.

& {
  $ErrorActionPreference = 'Stop'
  $ProgressPreference = 'SilentlyContinue'
  [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

  $repo = 'ronaldcampanari/forpm'
  $base = "https://github.com/$repo/releases/latest/download"

  function Fail([string] $message) {
    Write-Host ''
    Write-Host "Erro: $message" -ForegroundColor Red
    throw "ForPM: $message"
  }

  if ($env:OS -ne 'Windows_NT') { Fail "este script é para Windows. No macOS, veja https://github.com/$repo#macos-12-ou-mais-recente" }
  if (-not [Environment]::Is64BitOperatingSystem) { Fail 'o ForPM precisa do Windows de 64 bits.' }

  $tmp = Join-Path ([IO.Path]::GetTempPath()) ("forpm-" + [Guid]::NewGuid().ToString('N'))
  New-Item -ItemType Directory -Path $tmp | Out-Null
  try {
    Write-Host '-> Procurando a versão mais recente...'
    $sumsPath = Join-Path $tmp 'SHA256SUMS.txt'
    try { Invoke-WebRequest -UseBasicParsing -Uri "$base/SHA256SUMS.txt" -OutFile $sumsPath }
    catch { Fail 'não consegui baixar o SHA256SUMS.txt. Confira a internet.' }

    $line = Get-Content $sumsPath | Where-Object { $_ -match '_x64-setup\.exe$' } | Select-Object -First 1
    if (-not $line) { Fail 'não achei o instalador do Windows na versão mais recente.' }
    $expected, $file = $line -split '\s+', 2
    $version = $file -replace '^ForPM_', '' -replace '_x64-setup\.exe$', ''

    Write-Host "-> Baixando $file..."
    $exe = Join-Path $tmp $file
    try { Invoke-WebRequest -UseBasicParsing -Uri "$base/$file" -OutFile $exe }
    catch { Fail "o download do $file falhou." }

    Write-Host '-> Conferindo o SHA-256...'
    $actual = (Get-FileHash -Algorithm SHA256 -Path $exe).Hash.ToLowerInvariant()
    if ($actual -ne $expected.ToLowerInvariant()) {
      Fail "o SHA-256 não confere (esperado $expected, veio $actual). Nada foi instalado."
    }

    Write-Host '-> Instalando (o ForPM aberto é fechado)...'
    $proc = Start-Process -FilePath $exe -ArgumentList '/S' -Wait -PassThru
    if ($proc.ExitCode -ne 0) { Fail "o instalador terminou com o código $($proc.ExitCode)." }

    $app = Join-Path $env:LOCALAPPDATA 'ForPM\ForPM.exe'
    Write-Host ''
    Write-Host "OK: ForPM $version instalado." -ForegroundColor Green
    if (Test-Path $app) { Write-Host "    Abra pelo menu Iniciar ou em $app" }
    else { Write-Host '    Abra pelo menu Iniciar.' }
  }
  finally {
    Remove-Item -Recurse -Force -Path $tmp -ErrorAction SilentlyContinue
  }
}
