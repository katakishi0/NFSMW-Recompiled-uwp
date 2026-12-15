# NFSMW-Recompiled-uwp — plano técnico da porta

A branch `NFSMW-Recompiled-uwp` separa a porta empacotada do build desktop. O primeiro corte adiciona o perfil `uwp-x64`, o manifesto `Windows.Universal`, o host de pacote e a abstração de armazenamento gravável.

## Alterações desta etapa

- `app/CMakePresets.json` adiciona `uwp-x64` para Windows Store e x64.
- `app/CMakeLists.txt` evita diálogos COM e `shell32` no target UWP.
- `app/anfitrion/main_uwp.cpp` carrega o módulo local do pacote.
- `sdk/src/core/filesystem_win.cpp` expõe `ApplicationData::Current().LocalFolder()` como `GetUserFolder()` quando `NFSMW_UWP` está ativo.
- Saves, extração e logs usam `PastaDados()` no launcher.
- `uwp/pack.ps1` descreve staging, MakeAppx e assinatura.

## Bloqueios conhecidos

O entry point `NFSMW.App` ainda precisa de uma implementação C++/WinRT que inicialize o ciclo de vida UWP e conecte a janela SDL ao runtime. O projeto atual usa `wWinMain` e o SDK desktop.

O renderer do NFSMW ainda é Vulkan direto. O SDK tem backend D3D12, mas o app não foi convertido para ele. Em Xbox, Vulkan exige um caminho suportado pelo alvo, como Dozen/shim, ou um renderer D3D12 nativo validado.

O host Linux não tem MSVC, Windows SDK, C++/WinRT, MakeAppx, SignTool ou Xbox. Nenhum `.appx` foi gerado ou instalado nesta sessão.
