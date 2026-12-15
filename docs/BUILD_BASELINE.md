# Resultado do baseline e do port UWP

## Preparação de dependências

`tools/fetch_thirdparty.py` inicialmente falhou ao seguir o link simbólico quebrado `thirdparty/moltenvk/Demos/Cube/include/cube`. O script foi corrigido para ignorar symlinks quebrados. A repetição copiou 18.895 arquivos.

## Configuração do SDK

A primeira configuração foi executada com CMake/Ninja em Linux ARM64. O SDK encontrou GCC 13.3.0 e interrompeu em `CMakeLists.txt:94`, porque o ReXGlue exige Clang. A repetição com Clang 18.1.3 passou da validação de dependências, mas o host não possui o pacote `x11-xcb` exigido pelo backend Linux em `sdk/src/ui/CMakeLists.txt:172`; portanto nenhum target foi compilado. A validação de terceiros foi ajustada para aceitar a árvore vendorizada sem diretórios `.git` (`b15ff56`).

## UWP

O preset `uwp-x64` está condicionado ao host Windows e retorna corretamente como desabilitado no Linux. O ambiente não possui Visual Studio, MSVC/Clang-cl, Windows SDK, C++/WinRT, MakeAppx, SignTool ou Xbox. O pacote Appx não foi gerado, assinado, instalado ou iniciado.

## Referência usada

O workflow comparativo do `rpcs3-xbox` confirmou que o caminho Xbox usa entrada WinRT própria, `Windows.Gaming.Input`, armazenamento híbrido LocalState/USB e Vulkan Dozen/vkshim. Esses pontos foram registrados em `docs/uwp_research.md` e os blockers estão em `XBOX_VALIDATION.md`.
