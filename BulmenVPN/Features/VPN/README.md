# iOS VPN tunnel integration

The iOS app uses Apple's Network Extension API through `NETunnelProviderManager`.
A separate Packet Tunnel Extension target is required and must be signed with the
Network Extension entitlement and matching provisioning profiles.

The Android project was previously described as using an Xray-core based client
architecture, but no exact iOS-compatible engine package/version was confirmed.
The Android `VpnService` implementation cannot be reused as an iOS extension.

Next integration work:
1. Add a dedicated `.appex` target with bundle ID
   `com.bulmen.vpn.ios.PacketTunnel`.
2. Add `com.apple.developer.networking.networkextension` entitlement
   with `packet-tunnel-provider`.
3. Select and pin an iOS-compatible VLESS engine that supports TCP, gRPC and XHTTP.
4. Implement subscription parsing, tunnel settings, DNS/routes, lifecycle and failover.
5. Test on physical iPhones with signed development provisioning.

Until these steps are complete, the app must not show a connected state or fabricated
IP/ping/speed values.
