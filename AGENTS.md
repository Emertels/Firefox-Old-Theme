# AGENTS.md — Firefox Old Theme

> **Contexto para Agentes de IA**:  
> Este repositório contém um gerenciador em PowerShell 5.1 para instalar, atualizar e remover o tema clássico `JibsouX/firefox-proton-anti-nova-theme` no Mozilla Firefox (Windows), revertendo o redesign Nova introduzido a partir do Firefox 157.

## Estrutura do Repositório

- `Firefox-Old-Theme-Manager.ps1` — Script principal (PowerShell 5.1+, bilíngue PT/EN).
- `Screenshot_20261218201639.png` — Captura de tela exibida no README.
- `README.md` / `README-EN.md` — Documentação em Português e Inglês.
- `AGENTS.md` / `AGENTS-EN.md` — Diretrizes para agentes de IA.
- `CHANGELOG.md` — Histórico de versões.
- `LICENSE` — Licença MIT.

## Diretrizes para Manutenção

1. **Compatibilidade PowerShell 5.1:** Mantenha sintaxe compatível com Windows PowerShell 5.1 (sem operadores exclusivos do PowerShell 7 como `??` ou ternário `? :`).
2. **Apenas Dois Idiomas (PT e EN):** Toda string visível ao usuário deve ficar no hashtable `$Strings` com chaves `pt` e `en`. A detecção automática usa `[System.Globalization.CultureInfo]::CurrentUICulture.Name`: se começar com `pt`, usa `pt`; caso contrário, usa `en`.
3. **Encoding UTF-8 sem BOM:** Ao gravar `user.js` e `prefs.js`, mantenha `$Utf8NoBom`.
4. **Preservação de Configurações:** Ao restaurar ou atualizar, remova apenas as chaves listadas em `$ManagedPrefs`.
5. **Validação:** Sempre valide a sintaxe com `[System.Management.Automation.Language.Parser]::ParseFile(...)` após editar o script.
