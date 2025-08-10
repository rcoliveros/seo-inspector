# Solicita la URL al usuario
Write-Host "Ingresa la URL completa (ej. https://tusitio.com):" -ForegroundColor Cyan
$url = Read-Host

if ([string]::IsNullOrWhiteSpace($url)) {
    Write-Host "No ingresaste ninguna URL." -ForegroundColor Red
    exit
}

# Validación básica
if ($url -notmatch "^https?://") {
    Write-Host "URL inválida. Debe comenzar con http:// o https://" -ForegroundColor Red
    exit
}

# Intenta obtener el contenido HTML
try {
    $response = Invoke-WebRequest -Uri $url -UseBasicParsing
    $html = $response.Content
} catch {
    Write-Host "Error al acceder a la URL: $_" -ForegroundColor Red
    exit
}

# Función auxiliar para buscar etiquetas con atributo opcional
function Buscar-Etiqueta {
    param (
        [string]$html, 
        [string]$etiqueta, 
        [string]$atributo = ""
    )
    if ($atributo) {
        if ($html -match "<$etiqueta[^>]*$atributo\s*=\s*['""][^'""]+['""]") {
            return $true
        } else {
            return $false
        }
    } else {
        if ($html -match "<$etiqueta[^>]*>") {
            return $true
        } else {
            return $false
        }
    }
}

# Función para extraer contenido de meta description
function Obtener-MetaDescripcion {
    param([string]$html)

    $pattern1 = @"
<meta\s+name=['"]description['"]\s+content=['"](.*?)['"]
"@

    $pattern2 = @"
<meta\s+content=['"](.*?)['"]\s+name=['"]description['"]
"@

    if ($html -match $pattern1) {
        return $matches[1]
    } elseif ($html -match $pattern2) {
        return $matches[1]
    } else {
        return $null
    }
}


# Función para extraer todos los href de enlaces <a>
function Obtener-Enlaces {
    param([string]$html)

    $pattern = @'
<a\s+[^>]*href\s*=\s*["'"]([^"'"]+)["'"]
'@

    $matches = [regex]::Matches($html, $pattern)
    return $matches | ForEach-Object { $_.Groups[1].Value }
}


# Función para extraer recursos externos (src o href)
function Obtener-RecursosExternos {
    param([string]$html)

    $scriptPattern = @'
<script\s+[^>]*src\s*=\s*["'"]([^"'"]+)["'"]
'@

    $linkPattern = @'
<link\s+[^>]*href\s*=\s*["'"]([^"'"]+)["'"]
'@

    $imgPattern = @'
<img\s+[^>]*src\s*=\s*["'"]([^"'"]+)["'"]
'@

    $recursos = @()

    $scriptMatches = [regex]::Matches($html, $scriptPattern)
    $linkMatches = [regex]::Matches($html, $linkPattern)
    $imgMatches = [regex]::Matches($html, $imgPattern)

    $recursos += $scriptMatches | ForEach-Object { $_.Groups[1].Value }
    $recursos += $linkMatches | ForEach-Object { $_.Groups[1].Value }
    $recursos += $imgMatches | ForEach-Object { $_.Groups[1].Value }

    return $recursos
}


# Análisis SEO básico
Write-Host ""
Write-Host "Informe SEO técnico para: $url" -ForegroundColor Yellow
Write-Host "----------------------------------------"

# Título
if ($html -match "<title>(.*?)</title>") {
    Write-Host "Título encontrado: $($matches[1])"
} else {
    Write-Host "Título ausente"
}

# Meta descripción
$metaDesc = Obtener-MetaDescripcion -html $html
if ($metaDesc) {
    Write-Host "Meta descripción encontrada:" -ForegroundColor Cyan
    Write-Host " $metaDesc"
} else {
    Write-Host "Meta descripción ausente"
}

# H1 principal
if ($html -match "<h1[^>]*>(.*?)</h1>") {
    Write-Host "H1 encontrado: $($matches[1])"
} else {
    Write-Host "H1 ausente"
}

# Enlaces
$enlaces = Obtener-Enlaces -html $html
Write-Host "Enlaces detectados: $($enlaces.Count)"
if ($enlaces.Count -gt 0) {
    Write-Host "Lista de enlaces (href):" -ForegroundColor Cyan
    $enlaces | ForEach-Object { Write-Host " - $_" }
}

# Recursos externos
$recursos = Obtener-RecursosExternos -html $html
Write-Host "Recursos externos detectados: $($recursos.Count)"
if ($recursos.Count -gt 0) {
    Write-Host "Lista de recursos externos:" -ForegroundColor Cyan
    $recursos | ForEach-Object { Write-Host " - $_" }
}

# Peso estimado del HTML
$pesoKB = [math]::Round(($html.Length / 1024), 2)
Write-Host ("Peso estimado del HTML: {0} KB" -f $pesoKB) -ForegroundColor Green

Write-Host ""
Write-Host 'Auditoría completada.' -ForegroundColor Green
