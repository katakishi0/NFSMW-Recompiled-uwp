# Resultado do baseline e do port UWP

## Preparação de dependências

`tools/fetch_thirdparty.py` inicialmente falhou ao seguir o link simbólico quebrado `thirdparty/moltenvk/Demos/Cube/include/cube`. O script foi corrigido para ignorar symlinks quebrados. A repetição copiou 18.895 arquivos.

## Configuração do SDK

A configuração seguinte foi executada com CMake/Ninja em Linux ARM64. O SDK encontrou GCC 13.3.0 e interrompeu em `CMakeLists.txt:94`, porque o ReXGlue exige Clang. Nenhum target foi compilado.

## UWP

O ambiente não possui Visual Studio, MSVC, Windows SDK, C++/WinRT, MakeAppx, SignTool ou Xbox. O pacote Appx não foi gerado, assinado, instalado ou iniciado.

## Referência usada

O workflow comparativo do `rpcs3-xbox` confirmou que o caminho Xbox usa entrada WinRT própria, `Windows.Gaming.Input`, armazenamento híbrido LocalState/USB e Vulkan Dozen/vkshim. Esses pontos foram registrados em `docs/uwp_research.md` e os blockers estão em `XBOX_VALIDATION.md`.
