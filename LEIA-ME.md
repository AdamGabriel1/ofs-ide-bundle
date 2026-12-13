# Pacote da extensão OFS para VS Code / VSCodium

Conteúdo:
- `obsidian-fault-script-3.0.13.vsix`: extensão oficial do upstream (Samwns/Obsidian-Fault-Script, release v3.0.13), sem alteração. Traz o servidor LSP (`lsp/server.js`) e um compilador `ofs` para linux-x64 em `extension/bin/linux-x64`.
- `SHA256SUMS`: sha256 conferido contra o `CHECKSUMS.sha256` da release.
- `settings.recomendado.json`: liga o servidor de linguagem e a formatação.
- `instalar.sh`: confere o sha256 e instala o `.vsix` no editor.

## Uso

    ./instalar.sh            # usa code, codium ou code-oss
    ./instalar.sh codium     # ou escolha o editor

Depois copie as linhas de `settings.recomendado.json` para as configurações do editor.

## Estado

- Verificado: sha256 dos dois arquivos; o servidor LSP responde a `initialize`, anuncia definição, referências, renomear, completar e hover, e devolve diagnósticos de sintaxe com a linha e a coluna certas.
- Não verificado: a instalação no editor (nenhum VS Code ou VSCodium está instalado nesta máquina) e o funcionamento em outras plataformas (o compilador embutido é só linux-x64).
- Não feito: uma IDE empacotada como aplicativo próprio (VSCodium modificado). Compilar o VSCodium pede dezenas de GB e horas de CPU; esta máquina tem 2 núcleos, 3,7 GB de RAM e 1,9 GB de `/tmp`. Isso precisa de uma máquina de build maior ou de um runner de CI.

## Marca

O nome "OFS" e o nome "Obsidian Fault Script" pertencem ao autor (ver `TRADEMARK.md` do upstream). Este pacote distribui a extensão oficial sem alteração, o que é permitido. Uma IDE derivada, com outro nome, não pode usar "OFS" como marca principal e precisa se declarar como fork.

## Licença

Apache 2.0, do upstream. Mantenha o aviso do upstream ao redistribuir.
