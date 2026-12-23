# Bulmen VPN iOS

Native SwiftUI iOS client for iPhone 12 through iPhone 15 Pro Max.

## Design brief
- Black and warm-gold interface, blue neon edge glow, subtle smoke/ambient motion.
- Home: connection state and timer, Download/Upload cards, large glowing power control, selected server card with country/IP/latency.
- Navigation: Home, All Servers, Profile, plus Bulmen AI local chat.
- The top-right purchase action is **КУПИТЬ VPN** and opens https://t.me/derzobi22.

## Important implementation status
This repository starts the native iOS shell. The VPN tunnel provider and a bundled local language model are not yet integrated. The UI must not claim that a tunnel or local model is running until the respective runtime is actually connected and verified.

## Local AI
The AI experience is designed for on-device inference only (no cloud API). A model runtime and a compatible quantized model file must be added and validated for memory/performance on supported iPhones before enabling real responses.

## Build
GitHub Actions builds an unsigned iOS app package on macOS. An unsigned IPA is not installable on a normal iPhone. Device installation/TestFlight distribution requires Apple signing assets and the Network Extension entitlement where applicable. Add signing credentials as GitHub Actions secrets only after they are available.

## VPN implementation
Real VPN support requires a Packet Tunnel Network Extension target, provisioning profile/entitlements, and a compatible iOS tunnel engine. Android VpnService/Xray Android libraries cannot be copied directly into iOS.
