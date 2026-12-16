# Build de teste para Xbox One Developer Mode

Este guia descreve a execução final em um computador Windows. O repositório atual contém o preset UWP e o script de staging, mas a build precisa ser feita em Windows com o SDK instalado.

## Requisitos

- Windows 10 ou 11.
- Visual Studio 2022 com Desktop development with C++.
- Windows 10/11 SDK com `makeappx.exe` e `signtool.exe`.
- LLVM/Clang com `clang-cl.exe` no `PATH`.
- PowerShell 5.1 ou PowerShell 7.
- Xbox One em Developer Mode na mesma rede.
- Device Portal habilitado no Xbox.
- Certificado de desenvolvimento cujo Publisher corresponda a `CN=Katakishi` no manifesto.
- Cópia legal dos dados de Need for Speed: Most Wanted.

## GitHub Actions

O workflow `.github/workflows/uwp-xbox.yml` executa a build em `windows-2022`. O SDK público gera `app/generated/rexglue.cmake` e os fontes de recompilação durante o codegen. O workflow precisa de um repositório privado de build controlado por você para fornecer uma cópia legal de `xex/default.xex`.

Crie a variável `NFSMW_BUILD_REPO` em **Settings → Secrets and variables → Actions → Variables** com o valor `seu-usuario/seu-repositorio-privado`. Esse repositório privado deve conter `xex/default.xex`. Crie também o segredo `XEX_TOKEN` em **Settings → Secrets and variables → Actions → Secrets**. O token deve ter permissão somente leitura nesse repositório. Sem esses dois valores, a ação para antes do CMake e não produz artefato.

## Preparação

Abra um Developer PowerShell para Visual Studio e confirme as ferramentas:

```powershell
clang-cl --version
cmake --version
makeappx.exe /?
signtool.exe /?
```

Clone a branch publicada:

```powershell
git clone --branch NFSMW-Recompiled-uwp https://github.com/katakishi0/NFSMW-Recompiled-uwp.git
cd NFSMW-Recompiled-uwp
```

## Build e staging

Execute o script a partir de qualquer diretório. Os caminhos relativos são resolvidos em relação ao repositório:

```powershell
pwsh -NoProfile -File .\uwp\pack.ps1 `
  -BuildDir .\out\build\uwp-x64 `
  -Configuration Release `
  -OutputDir .\artifacts `
  -Certificate .\certs\Katakishi.pfx
```

O script deve produzir:

```text
artifacts/
  NFSMW-Recompiled-uwp.appx
  stage/
    nfsmw.exe
    nfsmw_*.dll
    rexgpu-xenos*.dll          # quando produzido pelo build
    Package.appxmanifest
    assets/
```

Ele interrompe antes do `makeappx` quando faltam o executável, uma DLL do runtime, o manifesto, os assets, `makeappx` ou o certificado informado.

## Verificação do pacote

Valide o pacote antes de instalar:

```powershell
makeappx.exe unpack `
  /p .\artifacts\NFSMW-Recompiled-uwp.appx `
  /d .\artifacts\unpacked `
  /o

signtool.exe verify /pa .\artifacts\NFSMW-Recompiled-uwp.appx
```

Confira que `unpacked` contém o manifesto, `nfsmw.exe`, `nfsmw_es.dll`, os assets e o plugin gráfico produzido pelo build.

## Instalação no Xbox One

1. Abra o Device Portal do Xbox no navegador.
2. Use **Add** ou **Install App**.
3. Selecione `NFSMW-Recompiled-uwp.appx`.
4. Se o portal solicitar dependências, adicione-as a partir do mesmo build.
5. Confirme que o Publisher do certificado é aceito pelo dispositivo.
6. Inicie o aplicativo pela lista de apps do Developer Mode.

## Testes obrigatórios

Registre o resultado de cada item em `XBOX_VALIDATION.md`:

- Ativação do manifesto e resolução de `NFSMW.App`.
- Carregamento de `nfsmw_es.dll` e resolução de `NfsmwEjecutar`.
- Criação da janela e apresentação de frames.
- Renderização de shaders e funcionamento do plugin `rexgpu-xenos`.
- Gamepad, áudio e encerramento.
- Suspensão e retomada do aplicativo.
- Criação e persistência dos saves em `LocalState`.
- Carregamento dos dados legais do jogo.
- Reinício do app após encerramento e ausência de DLLs faltantes.

A versão só deve ser marcada como suportada depois que o pacote for instalado e todos os testes forem registrados no Xbox One. O ambiente Linux desta sessão não executa essas etapas.
