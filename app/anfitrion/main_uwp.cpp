// UWP package host. It loads the edition module from the package dependency graph.
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <string>

int WINAPI wWinMain(HINSTANCE, HINSTANCE, PWSTR, int);

namespace {
HMODULE LoadEdition(const wchar_t* name) {
  return LoadPackagedLibrary(name, 0);
}
}

int WINAPI wWinMain(HINSTANCE, HINSTANCE, PWSTR, int) {
  HMODULE module = LoadEdition(L"nfsmw_es.dll");
  auto run = module ? reinterpret_cast<int (*)()>(GetProcAddress(module, "NfsmwEjecutar")) : nullptr;
  return run ? run() : 1;
}
