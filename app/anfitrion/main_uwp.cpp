// UWP package host. It loads the edition module from the package dependency graph.
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <cwchar>
#include <windows.h>

int WINAPI wWinMain(HINSTANCE, HINSTANCE, PWSTR, int);

namespace {
// The UWP workflow packages the USA XEX and builds nfsmw_usa.dll.
constexpr wchar_t kEditionDll[] = L"nfsmw_usa.dll";
constexpr char kEditionExport[] = "NfsmwEjecutar";

void LogFailure(const wchar_t* stage, DWORD error) {
  wchar_t message[256] = {};
  std::swprintf(message, sizeof(message) / sizeof(*message),
                L"[NFSMW UWP] %ls failed (Win32 error %lu)\n", stage,
                static_cast<unsigned long>(error));
  OutputDebugStringW(message);
}

HMODULE LoadEdition() {
  return LoadPackagedLibrary(kEditionDll, 0);
}
}

int WINAPI wWinMain(HINSTANCE, HINSTANCE, PWSTR, int) {
  HMODULE module = LoadEdition();
  if (!module) {
    LogFailure(L"LoadPackagedLibrary(nfsmw_usa.dll)", GetLastError());
    return 2;
  }
  auto run = reinterpret_cast<int (*)()>(GetProcAddress(module, kEditionExport));
  if (!run) {
    LogFailure(L"GetProcAddress(NfsmwEjecutar)", GetLastError());
    FreeLibrary(module);
    return 3;
  }
  const int result = run();
  FreeLibrary(module);
  return result;
}
