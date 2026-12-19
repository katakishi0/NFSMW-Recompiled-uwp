// UWP/Xbox uses the ReXGlue Xenos D3D12 plugin; it does not generate SPIR-V.
#include "lanzador/shaders.h"
#include "edicion.h"

#include <cstddef>

namespace nfsmw::shaders {

std::filesystem::path RutaBiblioteca() { return edicion::BibliotecaPropia(); }
bool PuedeGenerar() { return false; }
bool BibliotecaActual(const std::filesystem::path&) { return false; }
std::string Sha256Fichero(const std::filesystem::path&) { return {}; }
std::string Sha256Datos(const uint8_t*, size_t) { return {}; }
std::string Generar(const std::filesystem::path&, const std::filesystem::path&, const Progreso&,
                    const std::atomic<bool>&) {
  return "A geração de SPIR-V não é usada no alvo UWP/Xbox D3D12.";
}

}  // namespace nfsmw::shaders
