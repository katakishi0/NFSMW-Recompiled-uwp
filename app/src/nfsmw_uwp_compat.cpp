// UWP compatibility shims for optional diagnostics disabled in the USA build.
#include <atomic>
#include <cmath>
#include <cstdint>

#include <rex/runtime.h>

std::atomic<uint64_t> g_nfsmw_fotogramas_juego{0};

namespace nfsmw::video_nativo {
uint64_t FotogramasNativos() { return 0; }
}

namespace nfsmw::prueba {
void EnvolverEntrada(rex::RuntimeConfig&) {}
}

extern "C" float roundevenf(float value) {
  // The UWP CRT used by the Xbox target does not export roundevenf.
  // This path is only a compatibility fallback for the shader/tooling code.
  return std::round(value);
}
