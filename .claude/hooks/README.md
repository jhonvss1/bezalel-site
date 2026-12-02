# Hooks do Claude Code no site

Configurados em `.claude/settings.json`. O comando usa `${CLAUDE_PROJECT_DIR}`, então funciona em qualquer clone. **Reabra a sessão** do Claude depois de alterar a configuração.

| Quando | Script | O que faz |
|---|---|---|
| Antes de Bash/PowerShell | `bloquear-coautoria.ps1` | Bloqueia `git commit` com trailer `Co-Authored-By` no texto do comando. Mesmo script do `bezalel-comercial`. |

## Limites

- O hook só enxerga o **texto do comando**. Mensagem lida de arquivo (`git commit -F arquivo`), montada por variável ou escrita no editor não é analisada.
- O `.ps1` não tem acento de propósito: o PowerShell 5.1 lê arquivo sem BOM como ANSI.
