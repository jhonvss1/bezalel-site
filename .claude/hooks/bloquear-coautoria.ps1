# PreToolUse: verifica trailers inline em chamadas de commit; nao executa Git.
# (Sem acentos de proposito: o PowerShell 5.1 le .ps1 sem BOM como ANSI e estraga a mensagem.)
try {
    $entrada = [Console]::In.ReadToEnd() | ConvertFrom-Json
    $comando = [string]$entrada.tool_input.command
    if (-not $comando) { $comando = [string]$entrada.tool_input.cmd }
    $ehCommit = $comando -match '(?i)\bgit(?:\.exe)?\s+(?:[^\r\n;|]+?\s+)?commit\b'
    $temTrailer = $comando -match '(?i)co-authored-by:\s*[^<\r\n"]+<[^>\r\n]+@[^>\r\n]+>'
    if ($ehCommit -and $temTrailer) {
        [Console]::Error.WriteLine('Commit bloqueado: remova o trailer Co-Authored-By da mensagem.')
        exit 2
    }
} catch {
    [Console]::Error.WriteLine('Nao foi possivel validar a chamada de commit: JSON de entrada invalido.')
    exit 2
}
exit 0
