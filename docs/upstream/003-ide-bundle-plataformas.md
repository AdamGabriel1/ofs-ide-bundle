# 003 - Plataformas publicadas pelo upstream para o pacote IDE

Pedido ao upstream (Samwns/Obsidian-Fault-Script) sobre plataformas do pacote IDE (`ofs-ide-bundle`).

## Estado local (o que foi lido)

- Bundle: `obsidian-fault-script-3.0.13.vsix`, com `SHA256SUMS` (sha256 confere: `SUCESSO`; checagem negativa em cópia alterada: `FALHOU`, exit 1).
- O `.vsix` traz binários só em `extension/bin/linux-x64/` (`ofscc`, `ofs`, `libofs_runtime.a`, `ir_hoist.awk`, `tools/`, `stdlib/`). Não há `win32-x64`, `darwin-arm64` nem outras pastas `bin/`.
- Origem: job `vscode_extension` do `.github/workflows/release.yml` do upstream copia só os binários `linux-x64` para `src/vscode-extension/bin/linux-x64` antes de empacotar o `.vsix`.
- Checksums da release: o upstream gera `CHECKSUMS.sha256` no job de publicação (`sha256sum *.deb *.rpm *.pkg *.pkg.tar.zst *.exe *.vsix *.tar.gz`). Não há `CHECKSUMS.sha256` da release 3.0.13 nesta máquina, então a afirmação do `LEIA-ME.md` de que o sha256 foi conferido contra ela não foi verificada aqui.

## Plataformas que o upstream publica (workflow `release.yml`, lido localmente)

| Artefato | Plataforma | Observação |
|---|---|---|
| `.deb`, `.rpm`, `.pkg.tar.zst` (instaladores nativos) | linux-x64 | job `build-linux` (ubuntu-22.04) |
| `.pkg` (instalador macOS) | macos-arm64 | job `build-macos` (macos-latest) |
| `.exe` (instalador) | windows-x64 | job `build-windows` (windows-2022) |
| `.tar.gz` | Termux (aarch64) | job `build-termux` |
| `.vsix` | multiplataforma (sem binário próprio) | só embute binários linux-x64 |
| APK Android | informativo | job `android-windows`, não publicado como artefato de release |

Teste de cocoa do macOS roda em x86_64 e arm64 (`test-macos-cocoa`), mas o pacote de release é só arm64.

## O que falta para o pacote IDE

1. Um `.vsix` com `bin/win32-x64` e/ou `bin/darwin-arm64` (ou um `.vsix` por plataforma), já que o upstream publica `.exe` e `.pkg` para essas plataformas mas não os coloca na extensão. Sem isso, o `ofs.lsp` e o compilador não funcionam fora de linux-x64.
2. O `CHECKSUMS.sha256` da release 3.0.13 publicado como arquivo na release, para que o `SHA256SUMS` do bundle possa ser conferido contra uma fonte independente.
3. Confirmar se o `.vsix` 3.0.13 publicado é o mesmo arquivo do bundle (hash `cc476417b299db34c1a784097a1e70d95cc3efe0bdcc96d76379cf0fd4fa2238`).

## Limites desta leitura

- Nenhum download da internet foi feito. Tudo acima vem de arquivos locais do clone `ofs-upstream/Obsidian-Fault-Script`.
- O clone local tem alterações não commitadas (`ofs/ofscc/llvmgen.ofs`, `ofs/tools/oalc_lib.ofs`) e não tem a tag v3.0.13; o workflow lido pode não ser o exato usado na release.
- Não foi verificado se o `.vsix` publicado no Marketplace tem os mesmos binários do bundle.
