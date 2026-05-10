# Pricing Configuration

## Monetization Model: Subscription (IAP)

## Subscription Group
- **Group Name**: LingoLeap Pro
- **Group ID**: LingoLeap_Pro

## Subscription Tiers

### 1. Monthly Subscription
- **Reference Name**: LingoLeap Pro Monthly
- **Product ID**: `com.zzoutuo.LingoLeap.monthly`
- **Price**: $2.99 per month
- **Display Name**: LingoLeap Pro Monthly
- **Description**: Full access: unlimited words, stats, AI
- **Localization**: English (US)

### 2. Yearly Subscription
- **Reference Name**: LingoLeap Pro Yearly
- **Product ID**: `com.zzoutuo.LingoLeap.yearly`
- **Price**: $19.99 per year (44% savings vs monthly)
- **Display Name**: LingoLeap Pro Yearly
- **Description**: Best value: full access for a year
- **Localization**: English (US)

### 3. Lifetime Purchase
- **Reference Name**: LingoLeap Pro Lifetime
- **Product ID**: `com.zzoutuo.LingoLeap.lifetime`
- **Price**: $39.99 one-time
- **Display Name**: LingoLeap Pro Lifetime
- **Description**: Pay once, access forever
- **Note**: Core SRS is local-only, no ongoing API costs for core features. AI examples (Phase 2) have API costs but are non-core.

## Free Tier Features (No Purchase Required)
- Complete SRS spaced repetition system
- All built-in vocabulary decks
- Custom vocabulary (up to 50 words)
- Unlimited daily study (no Hearts/Energy)
- Basic learning statistics
- Zero ads (forever)
- Streak tracking (no anxiety)
- Daily study reminder

## Pro Tier Features (Subscription/Lifetime Required)
- Unlimited custom vocabulary words
- Advanced statistics (heatmap + trends)
- AI-generated example sentences (30/day, Phase 2)
- Voice practice (Phase 2)
- Error analysis (Phase 2)
- iCloud sync (Phase 2)
- Home Screen Widget (Phase 2)
- Custom themes
- Data export

## Free Trial
- **Duration**: 7 days
- **Type**: Free trial (auto-converts to monthly subscription)
- **Applies to**: Monthly subscription only

## Policy Pages Required
- Support Page: Yes (Must include subscription management info)
- Privacy Policy: Yes
- Terms of Use: Yes (REQUIRED for subscription apps)

## Apple IAP Compliance Checklist
- [x] Auto-renewal terms included in Terms
- [x] Cancellation instructions included
- [x] Pricing clearly stated
- [x] Free trial terms included
- [x] Restore purchases functionality implemented

## Competitive Pricing Comparison
| App | Monthly | Yearly | Lifetime |
|-----|---------|--------|----------|
| Duolingo Super | $13.99 | $83.99 | N/A |
| Babbel | $6.99 | $59.99 | N/A |
| Memrise | $7.99 | $59.99 | $325 |
| Anki (iOS) | N/A | N/A | $24.99 |
| **LingoLeap Pro** | **$2.99** | **$19.99** | **$39.99** |

## StoreKit Configuration
- StoreKit2 API (iOS 17+)
- Transaction verification via `Product.purchase()`
- Entitlement check via `Transaction.currentEntitlements`
- Restore via `AppStore.sync()`
- Subscription status via `Product.SubscriptionInfo`
