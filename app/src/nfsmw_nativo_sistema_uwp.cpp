// NFSMW UWP/Xbox backend shim.
//
// The full NFSMW native renderer is Vulkan-only. Xbox Developer Mode uses the
// ReXGlue Xenos D3D12 plugin instead, so this translation unit preserves the
// small progress API used by optional diagnostics and blocking waits without
// installing a second graphics system.

#include "nfsmw_nativo_sistema.h"

namespace nfsmw::nativo {

bool Activo() { return false; }

uint64_t SwapsNativos() { return 0; }

std::unique_ptr<rex::system::IGraphicsSystem> CrearSistemaGrafico() { return nullptr; }

}  // namespace nfsmw::nativo
