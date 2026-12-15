# Build Windows necessário

1. Abra um Developer PowerShell do Visual Studio 2022 com workload Desktop C++ e Windows 10/11 SDK.
2. Gere com `cmake --preset uwp-x64 -S app -B build-uwp`.
3. Compile com `cmake --build build-uwp --config Release`.
4. Execute `uwp/pack.ps1` para montar o `.appx`.
5. Assine o pacote com um certificado de desenvolvimento confiável no dispositivo.
6. Instale pelo Device Portal em Windows/Xbox Developer Mode.

O sandbox Linux não possui MSVC, Windows SDK, MakeAppx, SignTool ou console Xbox. Essas etapas permanecem não executadas aqui.
