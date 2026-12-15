# NFSMW-Recompiled UWP

Este diretório prepara um pacote sideload para Windows/Xbox em Developer Mode. O manifesto usa `Windows.Universal` e o entry point de aplicação empacotada do host `nfsmw.exe`.

O pacote não é uma certificação Xbox. A validação exige Visual Studio/MSVC com Windows SDK, `makeappx`, `signtool`, instalação pelo Device Portal e execução em um Xbox autorizado.

O backend atual do jogo é Vulkan. A presença do backend D3D12 no SDK não prova que o app NFSMW consiga renderizar em Xbox. O backend deve ser escolhido e testado no ambiente Windows antes de qualquer afirmação de suporte.


## Estado do bootstrap

O manifesto segue o padrão UWP usado pelo `rpcs3-xbox`: `Windows.Universal` e uma entrada WinRT (`NFSMW.App`). O host atual do fork ainda é um `wWinMain` desktop. Falta implementar e compilar a classe `NFSMW.App` que inicializa o ciclo de vida UWP e encaminha a janela SDL para o runtime. Por isso o manifesto é uma especificação de destino e o pacote ainda não é instalável.

O `rpcs3-xbox` também usa um toolchain Linux cross-target, Vulkan Dozen e vários shims para APIs ausentes. O NFSMW usa SDL3, renderer Vulkan e runtime ReXGlue sem esses shims. Não foi copiado um backend ou uma dependência do outro projeto sem validar a compatibilidade.
