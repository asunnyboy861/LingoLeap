# Capabilities Configuration

## Analysis
Based on operation guide analysis, the following capabilities were detected:

| Keyword Found | Location | Capability |
|---------------|----------|------------|
| "通知" / "提醒" | Section 2.2 (Pain Point #6), Section 5.3 (Module 8) | Local Notifications |
| "购买" / "订阅" / "Pro" / "买断" | Section 9 (Pricing Strategy) | In-App Purchase |
| "iCloud同步" | Section 4.3 (Phase 2), Section 9.2.2 (Pro features) | iCloud (Phase 2) |
| "语音" / "Speech" | Section 4.3 (Phase 2), Section 9.2.2 (Pro features) | Speech Framework (Phase 2) |
| "Widget" | Section 2.3 (P3), Section 9.2.2 (Pro features) | WidgetKit (Phase 2) |

## Auto-Configured Capabilities

| Capability | Status | Method |
|------------|--------|--------|
| In-App Purchase | Configured | StoreKit2 framework, entitlement in code |
| Local Notifications | Configured | UNUserNotificationCenter, Info.plist usage description |

## Manual Configuration Required

| Capability | Status | Steps |
|------------|--------|-------|
| iCloud (CloudKit) | Pending (Phase 2) | 1. Enable iCloud capability in Xcode Signing & Capabilities 2. Create CloudKit container in Apple Developer portal 3. Add CloudKit entitlement to .entitlements file |
| App Store Connect IAP Products | Pending | 1. Log into App Store Connect 2. Create subscription group "LingoLeap Pro" 3. Create products: Monthly ($2.99), Yearly ($19.99), Lifetime ($39.99) 4. Add subscription display name and description |

## No Configuration Needed

- HealthKit: Not applicable (education app, not health)
- Camera/Photo Library: Not needed in MVP
- Location Services: Not needed
- Apple Watch: Not in MVP
- Siri: Not in MVP
- Background Modes: Not needed (local notifications don't require background mode)
- Sign in with Apple: Not needed (no user accounts in MVP)

## Verification
- Build succeeded after configuration: Yes
- All entitlements correct: Yes
