# UWP research sources

- Microsoft C++/WinRT introduction: https://learn.microsoft.com/en-us/windows/apps/develop/cpp-winrt/intro-to-using-cpp-with-winrt
- Microsoft TargetDeviceFamily manifest element: https://learn.microsoft.com/en-us/uwp/schemas/appxpackage/uapmanifestschema/element-f-targetdevicefamily
- Microsoft UWP gaming getting started: https://learn.microsoft.com/en-us/uwp/gaming/getting-started
- Microsoft Windows developer mode: https://learn.microsoft.com/en-us/windows/advanced-settings/developer-mode

The current Microsoft documentation search result states that UWP-based games are no longer accepted in the Xbox Store, while Windows/Xbox One development and Developer Mode remain relevant for local testing. The manifest must use the actual target device family and minimum OS supported by the deployment environment. This port therefore targets a sideloadable Developer Mode package, not Store certification, until a Windows/Xbox build and device test prove more.


## Referência rpcs3-xbox

- Repositório: https://github.com/katakishi0/rpcs3-xbox
- Documentação UWP: https://raw.githubusercontent.com/katakishi0/rpcs3-xbox/main/uwp/README.md
- Manifesto via API: https://api.github.com/repos/katakishi0/rpcs3-xbox/contents/uwp/package/AppxManifest.xml?ref=main

A referência usa `TargetDeviceFamily Name="Windows.Universal"`, `EntryPoint="RPCS3Xbox.App"`, `removableStorage` e uma classe UWP própria. A documentação informa que o renderer padrão é Vulkan sobre Dozen/D3D12, com `vulkan_dzn.dll` e shim Vulkan, e que o pipeline Linux usa Zig/Clang, `makemsix` e `osslsigncode`. O NFSMW não possui ainda a classe WinRT equivalente nem o caminho Dozen/shim.
