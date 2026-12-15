# Matriz de validação Xbox/UWP

| Etapa | Resultado nesta sessão | Evidência exigida |
|---|---|---|
| Configuração CMake UWP | Preset preparado; desabilitado no host Linux | CMake com `CMAKE_SYSTEM_NAME=WindowsStore` em Windows |
| Build x64 | Não executada | MSVC/Clang Windows + Windows SDK sem erros |
| Bootstrap WinRT | Pendente | `NFSMW.App` compilado e ciclo de vida iniciado |
| Renderer | Pendente | D3D12 ou Vulkan/Dozen validado no alvo |
| Pacote `.appx` | Não gerado | `makeappx`/`makemsix` aceitam o layout |
| Assinatura | Não executada | Certificado confiável no dispositivo |
| Instalação | Não executada | Device Portal instala sem dependências faltantes |
| Inicialização | Não executada | App abre no Xbox Developer Mode |
| Jogo legal | Não executada | Cópia legal do jogo carrega |
| Input/áudio/saves | Não executada | Gamepad, áudio e persistência passam no dispositivo |

Suporte Xbox/UWP só pode ser marcado após as evidências de build, pacote, instalação, inicialização e execução.
