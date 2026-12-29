#pragma once

#include <string>

#include "absl/strings/string_view.h"

namespace Envoy {
namespace WebSocket {

// The Sec-WebSocket-Accept matching a Sec-WebSocket-Key (RFC 6455, section 4.2.2).
std::string computeAccept(absl::string_view key);

} // namespace WebSocket
} // namespace Envoy
