# 🦊 Firefox Old Theme (Proton Anti-Nova Manager) 🇧🇷

<div align="center">

**🌐 Idiomas / Languages:**  
[![Documentação PT-BR](https://img.shields.io/badge/Documenta%C3%A7%C3%A3o-Portugu%C3%AAs%20(Brasil)-green?style=for-the-badge)](README.md)
[![Documentation EN](https://img.shields.io/badge/Documentation-English-0070F3?style=for-the-badge)](README-EN.md)

![Versão](https://img.shields.io/badge/Vers%C3%A3o-v1.0.0-blue?style=for-the-badge)
![Licença](https://img.shields.io/badge/Licen%C3%A7a-MIT-green?style=for-the-badge)
![Plataforma](https://img.shields.io/badge/Plataforma-Windows%2010%20%7C%2011-0078D4?style=for-the-badge)
![Idiomas](https://img.shields.io/badge/Idiomas-PT%20%7C%20EN-2ea44f?style=for-the-badge)

</div>

---

Gerenciador interativo em PowerShell para instalar, atualizar ou remover o tema clássico [**firefox-proton-anti-nova-theme**](https://github.com/JibsouX/firefox-proton-anti-nova-theme) (de **JibsouX**) no Mozilla Firefox para Windows — revertendo o visual **Nova** introduzido a partir do **Firefox 157**.

<div align="center">
  <img src="Screenshot_20261218201639.png" alt="Firefox Old Theme Preview" width="90%" />
</div>

---

## 🎯 Por que este projeto existe?

A partir do **Firefox 157** (lançado em setembro de 2026), a Mozilla introduziu o redesign **Nova** com cantos muito arredondados (formato *pill*), cores pastéis e mudanças nos ícones. O tema `firefox-proton-anti-nova-theme` restaura a estética clássica **Proton** via `userChrome.css` e `userContent.css`.

Este script automatiza todo o processo no Windows sem exigir edição manual de arquivos ou do `about:config`.

---

## 🚀 Principais Recursos

- **🌐 Detecção Automática de Idioma (PT / EN):** Detecta automaticamente o idioma de exibição do Windows (`CurrentUICulture`). Se for Português (`pt*`), inicia em **Português**; para qualquer outro idioma, inicia em **Inglês**.
- **🔎 Detecção Completa de Perfis:** Encontra perfis do Firefox tradicional (EXE/MSI) e da **Microsoft Store (MSIX)**, lendo `profiles.ini` e a pasta `Profiles`.
- **📊 Status em Tempo Real:** Exibe no menu quais perfis estão com `[Tema Instalado]` ou `[Padrao]`.
- **🛑 Encerramento Seguro:** Fecha o Firefox de forma limpa (aguarda até 5s antes de forçar processos residuais) e oferece reabrir ao final.
- **🗂️ Backups Organizados:** Salva automaticamente backups em `_proton_theme_backups` dentro de cada perfil e inclui opção no menu para limpar backups antigos/legados.
- **⚡ Limpeza de `startupCache`:** Limpa o cache de inicialização do Firefox para aplicar ou reverter o visual imediatamente.
- **↩️ Restauração Completa:** Remove a pasta `chrome`, limpa apenas as chaves gerenciadas do `user.js` (preservando outras configurações) e redefine o `prefs.js`.

---

## 📦 Como Usar

1. Baixe `Firefox-Old-Theme-Manager.ps1` (ou clone este repositório).
2. Clique com o botão direito no arquivo e selecione **"Executar com o PowerShell"** — ou rode no terminal:

```powershell
powershell -ExecutionPolicy Bypass -File .\Firefox-Old-Theme-Manager.ps1
```

3. Escolha uma opção no menu:
   - `[1]` Instalar ou atualizar o tema clássico (Proton Anti-Nova)
   - `[2]` Restaurar totalmente o visual padrão original do Firefox
   - `[3]` Limpar backups antigos criados pelo script
   - `[0]` Sair

### 💡 Como Forçar o Idioma (Opcional)

Você pode forçar Português ou Inglês por parâmetro ou variável de ambiente:

```powershell
# Por parâmetro
.\Firefox-Old-Theme-Manager.ps1 -Lang en
.\Firefox-Old-Theme-Manager.ps1 -Lang pt

# Por variável de ambiente
$env:FIREFOX_OLD_THEME_LANG = "en"
.\Firefox-Old-Theme-Manager.ps1
```

---

## 🙏 Créditos

- Tema original: [**JibsouX/firefox-proton-anti-nova-theme**](https://github.com/JibsouX/firefox-proton-anti-nova-theme)
- Gerenciador PowerShell e automação: **Emerson Teles (Emertels)**

---

## 👨‍💻 Sobre o Autor

Desenvolvido e mantido por **Emerson Teles** (**Emertels**).  
GitHub: [@Emertels](https://github.com/Emertels)
