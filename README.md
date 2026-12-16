# Brisa Lite

Sistema Linux ultraleve (Debian 12, 64 bits) com visual estilo macOS, feito para notebooks muito antigos (ex.: Atom 1,8 GHz, 4 GB de RAM).

Inclui: Openbox + tint2 (barra no topo) + Plank (dock), tema WhiteSur, Firefox ESR, zram, instalador Calamares e firmware de wifi. Sem compositor, sem Bluetooth, sem impressão.

## Como compilar no GitHub

1. Crie um repositório e envie **todos** estes arquivos (inclusive a pasta oculta `.github`).
   Pelo terminal: `git init && git add -A && git commit -m "ISO" && git remote add origin <URL> && git push -u origin main`
2. Abra a aba **Actions**, escolha **Compilar ISO** e clique em **Run workflow**.
3. Leva uns 15 a 25 minutos. Baixe a ISO em **Artifacts** (`brisa-lite-iso`).
4. Para gerar uma versão fixa (Release), crie uma tag: `git tag v1 && git push --tags`.

## Boot em máquinas problemáticas

A ISO sai com `nomodeset` por padrão (vídeo no modo seguro, o que costuma resolver travamentos em Atom/Intel GMA). Ao rodar o workflow você pode trocar os parâmetros, por exemplo:

- `nomodeset noapic irqpoll`
- `nomodeset acpi=off`

Na tela de boot também dá para apertar **Tab** (syslinux) ou **e** (GRUB) e editar a linha na hora.

Se travar mesmo assim, teste a RAM antes com o **Memtest86+** (ISO separada), pois RAM ruim trava qualquer sistema.

## Gravar e testar

- Teste antes: `qemu-system-x86_64 -m 1024 -cdrom brisa-lite-AAAAMMDD.iso`
- Grave no pendrive com Balena Etcher ou `sudo dd if=brisa-lite-*.iso of=/dev/sdX bs=4M status=progress`
- Usuário do modo live: `user` (senha `live`).

## Personalizar

- Pacotes: `config/package-lists/brisa.list.chroot`
- Visual/atalhos: `config/includes.chroot/etc/skel/`
- Parâmetros da ISO: `auto/config`

## Limitações

- **Roblox**: não roda nesse Atom (sem Vulkan/GPU adequada). Em máquinas melhores, instale o Sober via Flatpak.
- **Apps do Windows**: o Wine não vem por padrão (peso). Para adicionar, inclua `wine` na lista de pacotes.
- Esta configuração foi escrita sem teste de compilação. Se o workflow falhar, copie o erro do log da aba Actions e corrija o pacote ou a opção indicada.
