# LingoLeap - iOS Development Guide

## Executive Summary

**LingoLeap** is a smart vocabulary and spaced repetition (SRS) language learning app for iOS 17+. It targets the US market with a clear mission: deliver Duolingo's ease of use combined with Anki's learning effectiveness, without either's drawbacks.

**Key Differentiators**:
- Zero Hearts/Energy system — learning is never interrupted
- Zero ads — even in the free tier
- Professional SM-2 SRS algorithm — scientifically proven retention
- Active recall testing — not passive multiple choice
- Extreme value pricing — $2.99/month vs Duolingo's $13.99/month
- No streak anxiety — positive motivation, not guilt-driven engagement
- Complete offline support — study anywhere, anytime

**Target Audience**: US-based language learners (18-45) frustrated with gamification-over-learning apps, seeking effective vocabulary acquisition with professional SRS scheduling.

**App Store Identity**:
- App Name: LingoLeap: Smart Vocab & SRS
- Subtitle: Learn Languages with Flashcards
- Category: Education
- Bundle ID: com.zzoutuo.LingoLeap
- Minimum iOS: 17.0

## Competitive Analysis

| App | Strengths | Weaknesses | Our Advantage |
|-----|-----------|------------|---------------|
| **Duolingo** | Massive user base, brand recognition, gamification drives engagement | Hearts/Energy limit learning, excessive gamification, $13.99/mo, ads in free tier, poor actual language outcomes | No Hearts/Energy, no ads, $2.99/mo, focus on real learning outcomes, SRS-based |
| **Anki** | Most powerful SRS (SM-2/FSRS), fully customizable, $24.99 one-time | Extremely steep learning curve, dated UI, no built-in content, no mobile creation | Same SRS power with intuitive UI, built-in decks, modern SwiftUI design, easy onboarding |
| **Memrise** | Native speaker videos, gamified but moderate, $7.99/mo | Limited customization, ads in free tier, SRS not as powerful | Full customization, no ads, professional SM-2, cheaper at $2.99/mo |
| **Babbel** | Structured lessons, good grammar coverage, $6.99-13.99/mo | Very limited free tier (7-day trial), no custom vocab, fixed learning path | Generous free tier, custom vocab, SRS scheduling, lower price |
| **FlashRecall** | AI-powered card creation from PDFs/YouTube, multi-format input | Newer app, limited market presence, AI-dependent | Proven SM-2 algorithm, no AI dependency for core features, offline-first |
| **Mora** | Modern UI, typing & recall modes, CSV import | Limited language support, smaller community | More built-in decks, multi-language, subscription + one-time purchase option |

## Feature Inventory

### Primary Features (MVP)

| # | Feature | User Operation Flow | Data Input | Processing | Data Output | Persistence | Acceptance Criteria |
|---|---------|--------------------|------------|------------|-------------|-------------|---------------------|
| 1 | SRS Spaced Repetition System | 1. User opens app → 2. Sees due cards count → 3. Starts review → 4. Sees card front → 5. Taps to reveal → 6. Rates Again/Hard/Good/Easy → 7. SM-2 calculates next review date | Quality rating (0-5), current card state (interval, easeFactor, repetition) | SM-2 algorithm: calculate new interval, easeFactor, repetition, nextReviewDate | Updated card SRS state, StudyLog entry | SwiftData VocabCard (interval, easeFactor, repetition, nextReviewDate), StudyLog (cardId, quality, timestamp) | Cards appear for review on calculated nextReviewDate; Again cards return to queue end; intervals increase correctly per SM-2 |
| 2 | Unlimited Learning (No Hearts/Energy) | 1. User studies cards → 2. Makes mistakes → 3. Continues studying without interruption | None (system behavior) | No limit checks, no energy deduction | Unlimited study sessions | None (absence of restriction) | User can study any number of cards without being blocked; no Hearts/Energy UI elements exist |
| 3 | Active Recall Testing | 1. Card front shows word only → 2. User thinks/recalls meaning → 3. Taps to reveal answer → 4. Self-assesses with 4-button rating | Tap gesture on card | Card flip animation (rotation3DEffect), answer reveal | Card back with meaning + example sentence | None (UI behavior) | Answer is NOT visible until user taps; 3D flip animation works; 4 rating buttons (Again=Red, Hard=Orange, Good=Green, Easy=Blue) appear after reveal |
| 4 | Preset Vocabulary Decks | 1. User opens Library → 2. Browses built-in decks → 3. Taps Download on a deck → 4. Deck cards loaded into SwiftData | Deck selection tap | JSON parsing → SwiftData VocabCard + Deck creation | Deck appears in "My Decks" section with card count | SwiftData Deck (isBuiltIn=true), VocabCard; JSON files in bundle | All 8 built-in decks load correctly; cards have word, meaning, exampleSentence, exampleTranslation, difficulty, tags; deck shows correct card count |
| 5 | Custom Vocabulary Addition | 1. User taps + Add Word → 2. Enters word + meaning → 3. Optionally adds example sentence → 4. Saves | Word (required), meaning (required), exampleSentence (optional), exampleTranslation (optional), languageCode, tags | Validation (word+meaning required), SwiftData insert | New card appears in deck | SwiftData VocabCard | Card saved with all fields; appears in deck immediately; free users limited to 50 custom cards; Pro users unlimited |
| 6 | Progress Tracking | 1. User opens Home → 2. Sees words mastered count, streak days, accuracy rate → 3. Views daily/weekly stats | Automatic from study sessions | Calculate mastered words (repetition>=5), streak count, accuracy (correctReviews/totalReviews) | Dashboard with stats, progress bar | SwiftData DailyStats, UserDefaults (streak, dailyGoal) | Mastered count updates after each session; streak increments on daily study; accuracy calculated from StudyLog; stats persist across app launches |
| 7 | Daily Study Reminder | 1. User sets reminder time in Settings → 2. Receives daily notification at set time → 3. Taps notification → 4. Opens to due cards | Reminder time (UserDefaults), notification permission | UNUserNotificationCenter scheduling | Local notification with friendly message | UserDefaults (reminderTime, reminderEnabled) | Notification fires at set time; friendly non-guilt-tripping message; tapping opens app to Home screen |
| 8 | Onboarding Flow | 1. Welcome screen → 2. Choose target language → 3. Pick topic → 4. First 5-card study session | Language selection, topic selection | Load corresponding deck, start mini session | 5-card intro session, user learns basic interaction | UserDefaults (hasCompletedOnboarding, selectedLanguage) | Flow completes in <60 seconds; user experiences card flip + rating; onboarding never shows again after completion |
| 9 | Subscription / IAP (Pro) | 1. User taps Pro features → 2. Sees paywall → 3. Chooses monthly/yearly/lifetime → 4. Completes Apple purchase → 5. Pro features unlocked | Subscription selection, Apple IAP | StoreKit2 transaction verification, entitlement check | Pro badge, unlocked features (unlimited custom vocab, advanced stats, AI examples, iCloud sync, widgets) | StoreKit2 transaction records, UserDefaults (isPro) | Monthly $2.99, Yearly $19.99, Lifetime $39.99 options; transaction verified; Pro features accessible after purchase; restore purchases works |
| 10 | Settings & Preferences | 1. User taps Settings → 2. Adjusts daily new card limit, reminder time, theme → 3. Views Pro status → 4. Accesses support/privacy/terms | Daily new cards limit, reminder toggle/time, theme preference | Save to UserDefaults, apply immediately | Updated settings reflected in app behavior | UserDefaults (dailyNewCardsLimit, reminderTime, reminderEnabled, themePreference) | Settings persist; daily new card limit affects queue generation; reminder toggles on/off; theme changes apply |

### Sub-Features & Detail Interactions

| # | Parent Feature | Sub-Feature | Detail Description | Interaction Pattern |
|---|---------------|-------------|-------------------|--------------------|
| 1.1 | SRS System | Daily Review Queue Generation | App queries cards where nextReviewDate <= today, plus new cards (repetition==0) up to daily limit, merges with review priority | Automatic on app launch / pull-to-refresh |
| 1.2 | SRS System | Again Card Re-queue | When user rates "Again", card goes to end of current session queue for re-review | Automatic after rating |
| 1.3 | SRS System | Session Summary | After completing all cards, show session stats: cards reviewed, accuracy, time spent | Automatic on session complete |
| 3.1 | Active Recall | Card Flip Animation | 3D rotation effect (Y-axis, 180 degrees) when revealing answer | Tap on card |
| 3.2 | Active Recall | Progress Bar | Thin progress indicator at bottom showing cards completed vs total | Automatic update per card |
| 4.1 | Preset Decks | Deck Search | Search across deck names and word content | Type in search bar |
| 4.2 | Preset Decks | Deck Download | Built-in decks shown in "Built-in Decks" section; tap Download to load into SwiftData | Tap Download button |
| 5.1 | Custom Vocab | Free Tier Limit | Show "Upgrade to Pro for unlimited custom words" when hitting 50-card limit | Alert on save attempt |
| 5.2 | Custom Vocab | Edit/Delete Word | Swipe left on word to delete; tap to edit | Swipe / Tap |
| 6.1 | Progress | Streak Tracking | Count consecutive days with at least 1 card reviewed; no punishment for missing, just reset | Automatic |
| 6.2 | Progress | Streak Freeze | 2 free streak freezes per week; prevents streak reset on missed day | Automatic when day missed |
| 8.1 | Onboarding | Language Selection | Grid of language options: Spanish, French, German, Japanese, Korean, Italian | Tap to select |
| 8.2 | Onboarding | Topic Selection | Topic cards: Travel, Business, Daily, Exam | Tap to select |
| 9.1 | Subscription | Restore Purchases | Button in Settings to restore previous purchases | Tap Restore |
| 9.2 | Subscription | Paywall Screen | Feature comparison table, pricing options, Apple subscription UI | Tap Pro feature |

### Cross-Feature Dependencies

| Dependency | Source Feature | Target Feature | Data Passed | Trigger Condition |
|------------|---------------|----------------|-------------|-------------------|
| Study updates progress | SRS System | Progress Tracking | reviewedCount, correctCount, session duration | After each card rating |
| New cards from deck | Preset Decks | SRS System | VocabCard objects with default SRS state | When deck is downloaded/activated |
| Custom words enter SRS | Custom Vocab | SRS System | New VocabCard with default SRS state | When user saves custom word |
| Pro unlocks features | Subscription | Custom Vocab | Remove 50-card limit | When Pro subscription active |
| Pro unlocks features | Subscription | Progress Tracking | Enable advanced stats (heatmap, trends) | When Pro subscription active |
| Onboarding sets language | Onboarding | Preset Decks | Selected language code | When onboarding completes |
| Reminder opens app | Daily Reminder | SRS System | Deep link to Home screen | When notification tapped |
| Settings affect queue | Settings | SRS System | dailyNewCardsLimit | When user changes setting |

## Apple Design Guidelines Compliance

- **Clarity**: Clean, content-first UI. Card study is the primary focus with minimal chrome. Navigation uses standard Tab Bar with 4 tabs.
- **Deference**: Content (vocabulary cards) dominates the interface. Translucent materials and subtle shadows provide depth without distraction.
- **Depth**: Card flip uses 3D rotation effect. Modal sheets for onboarding and paywall. Navigation hierarchy is flat (max 2 levels deep).
- **Consistency**: System colors (systemBlue, systemGreen, systemOrange, systemRed) for rating buttons. SF Pro font family. Standard iOS navigation patterns.
- **Accessibility**: Dynamic Type support for all text. Minimum 44x44pt touch targets for all buttons. Color-coded ratings supplemented with text labels. VoiceOver labels on all interactive elements.
- **Dark Mode**: Full support using semantic colors. All color values have light and dark variants.
- **Haptics**: Subtle haptic feedback on card flip and rating selection.
- **Touch-first**: All interactions designed for thumb-zone accessibility. Swipe gestures for card navigation. Large tap targets for rating buttons.

## Technical Architecture

- **Language**: Swift 5.9+
- **Framework**: SwiftUI (primary), SwiftData (persistence), StoreKit2 (IAP)
- **SRS Algorithm**: SM-2 (SuperMemo2), custom Swift implementation
- **Data**: SwiftData (local), CloudKit (optional Phase 2 sync), UserDefaults (preferences)
- **Notifications**: UNUserNotificationCenter (local reminders)
- **Audio**: AVFoundation (Phase 2 listening practice)
- **Architecture**: MVVM with @Observable + SwiftData
- **Minimum iOS**: 17.0
- **Device**: iPhone (primary), iPad (compatible)

## Module Structure

```
LingoLeap/
├── LingoLeapApp.swift
├── Views/
│   ├── Home/
│   │   ├── HomeView.swift
│   │   └── HomeViewModel.swift
│   ├── Study/
│   │   ├── StudySessionView.swift
│   │   ├── StudySessionViewModel.swift
│   │   ├── CardView.swift
│   │   └── SessionSummaryView.swift
│   ├── Library/
│   │   ├── LibraryView.swift
│   │   ├── LibraryViewModel.swift
│   │   ├── DeckDetailView.swift
│   │   └── AddWordView.swift
│   ├── Profile/
│   │   ├── ProfileView.swift
│   │   └── ProfileViewModel.swift
│   ├── Onboarding/
│   │   ├── OnboardingView.swift
│   │   └── OnboardingViewModel.swift
│   ├── Settings/
│   │   ├── SettingsView.swift
│   │   └── SettingsViewModel.swift
│   └── Paywall/
│       ├── PaywallView.swift
│       └── PaywallViewModel.swift
├── Models/
│   ├── VocabCard.swift
│   ├── Deck.swift
│   ├── StudyLog.swift
│   └── DailyStats.swift
├── Services/
│   ├── SRSEngine.swift
│   ├── StudySessionManager.swift
│   ├── BuiltInDeckLoader.swift
│   ├── NotificationManager.swift
│   ├── StoreManager.swift
│   └── StreakManager.swift
├── Resources/
│   └── Decks/
│       ├── spanish_travel.json
│       ├── spanish_daily.json
│       ├── french_travel.json
│       ├── french_daily.json
│       ├── german_travel.json
│       ├── german_daily.json
│       ├── japanese_jlpt_n5.json
│       └── korean_daily.json
└── Utilities/
    ├── Constants.swift
    └── Extensions.swift
```

## Data Flow Diagram

### Feature 1: SRS Spaced Repetition
```
┌───────────────────────────────────────────────────────────┐
│  User Input                                               │
│  └── Tap card to reveal → Tap rating button (Again/Hard/Good/Easy) │
│       │                                                   │
│  ViewModel Processing                                     │
│  └── StudySessionViewModel → SRSEngine.calculateNextReview() │
│      → Update VocabCard SRS fields → Insert StudyLog      │
│       │                                                   │
│  Model/Persistence                                        │
│  └── SwiftData VocabCard (interval, easeFactor, repetition, nextReviewDate) │
│      SwiftData StudyLog (cardId, quality, responseTime, timestamp) │
│       │                                                   │
│  Display Output                                           │
│  └── Next card shown / Session summary if queue empty     │
│       │                                                   │
│  Cross-Feature Output                                     │
│  └── Progress Tracking: reviewedCount++, correctCount if quality>=3 │
│      StreakManager: update streak if first review today   │
└───────────────────────────────────────────────────────────┘
```

### Feature 4: Preset Vocabulary Decks
```
┌───────────────────────────────────────────────────────────┐
│  User Input                                               │
│  └── Tap "Download" on built-in deck card                 │
│       │                                                   │
│  ViewModel Processing                                     │
│  └── LibraryViewModel → BuiltInDeckLoader.loadDeck()      │
│      → JSON decode → create Deck + VocabCard SwiftData objects │
│       │                                                   │
│  Model/Persistence                                        │
│  └── SwiftData Deck (isBuiltIn=true) + VocabCard array    │
│      JSON files in app bundle (Resources/Decks/)          │
│       │                                                   │
│  Display Output                                           │
│  └── Deck moves to "My Decks" section with card count     │
│       │                                                   │
│  Cross-Feature Output                                     │
│  └── SRS System: new cards available for study queue      │
│      Home: due card count updates                         │
└───────────────────────────────────────────────────────────┘
```

### Feature 5: Custom Vocabulary Addition
```
┌───────────────────────────────────────────────────────────┐
│  User Input                                               │
│  └── Enter word + meaning + optional example → Tap Save   │
│       │                                                   │
│  ViewModel Processing                                     │
│  └── LibraryViewModel → validate (word+meaning required)  │
│      → check free tier limit (50 cards) → create VocabCard │
│       │                                                   │
│  Model/Persistence                                        │
│  └── SwiftData VocabCard (word, meaning, exampleSentence, │
│      languageCode, default SRS state)                     │
│       │                                                   │
│  Display Output                                           │
│  └── New card appears in deck list immediately            │
│       │                                                   │
│  Cross-Feature Output                                     │
│  └── SRS System: new card enters study queue              │
│      Paywall: show upgrade prompt if at 50-card limit     │
└───────────────────────────────────────────────────────────┘
```

### Feature 6: Progress Tracking
```
┌───────────────────────────────────────────────────────────┐
│  User Input                                               │
│  └── Opens Home tab (automatic data display)              │
│       │                                                   │
│  ViewModel Processing                                     │
│  └── HomeViewModel → query SwiftData for stats            │
│      → calculate mastered words (repetition>=5)           │
│      → calculate streak from DailyStats                   │
│      → calculate accuracy from StudyLog                   │
│       │                                                   │
│  Model/Persistence                                        │
│  └── SwiftData DailyStats (date, cardsReviewed, newCardsLearned, correctRate) │
│      UserDefaults (streak count, lastStudyDate)           │
│       │                                                   │
│  Display Output                                           │
│  └── Dashboard: mastered count, streak days, accuracy %, progress bar │
│       │                                                   │
│  Cross-Feature Output                                     │
│  └── Notification: update badge if due cards remain       │
└───────────────────────────────────────────────────────────┘
```

### Feature 9: Subscription / IAP
```
┌───────────────────────────────────────────────────────────┐
│  User Input                                               │
│  └── Tap Pro feature / Upgrade button → Select plan → Apple purchase │
│       │                                                   │
│  ViewModel Processing                                     │
│  └── StoreManager → StoreKit2 Product lookup              │
│      → Purchase flow → Transaction verification           │
│      → Update entitlement state                           │
│       │                                                   │
│  Model/Persistence                                        │
│  └── StoreKit2 transaction records                        │
│      UserDefaults (isPro boolean)                         │
│       │                                                   │
│  Display Output                                           │
│  └── Pro badge shown, locked features accessible          │
│       │                                                   │
│  Cross-Feature Output                                     │
│  └── Custom Vocab: remove 50-card limit                   │
│      Progress: unlock advanced stats                      │
│      Settings: show Pro status                            │
└───────────────────────────────────────────────────────────┘
```

## Implementation Flow

1. Create Xcode project with SwiftUI + SwiftData
2. Implement SwiftData models (VocabCard, Deck, StudyLog, DailyStats)
3. Implement SRSEngine (SM-2 algorithm)
4. Create built-in deck JSON files (8 decks)
5. Implement BuiltInDeckLoader service
6. Build Study Session UI (card flip + rating)
7. Build Library UI (deck browsing + management)
8. Build Home/Progress UI (dashboard + stats)
9. Implement custom vocabulary addition
10. Implement StreakManager service
11. Implement NotificationManager service
12. Build Onboarding flow
13. Implement StoreManager (StoreKit2)
14. Build Paywall UI
15. Build Settings UI
16. Integrate all modules
17. Test and fix

## UI/UX Design Specifications

- **Color Scheme**:
  - Primary: #007AFF (Vibrant Blue) / Dark: #0A84FF
  - Secondary: #FF9500 (Warm Orange) — progress/achievement
  - Success: #34C759 (Fresh Green) — Good/Easy rating
  - Warning: #FF3B30 (Soft Red) — Again rating
  - Background: #FFFFFF / Dark: #000000
  - Secondary BG: #F2F2F7 / Dark: #1C1C1E
  - Text: #1C1C1E / Dark: #FFFFFF

- **Typography**: SF Pro family
  - Large Title: 34pt Bold
  - Title: 22pt Semibold
  - Body: 17pt Regular
  - Card Word: 28pt Bold
  - Card Meaning: 20pt Regular
  - Rating Button: 15pt Medium
  - Caption: 13pt Regular

- **Layout**:
  - Screen margin: 20pt
  - Card padding: 16pt, corner radius: 16pt
  - Button padding: 12pt vertical, corner radius: 12pt
  - List item padding: 12pt, corner radius: 12pt
  - Element spacing: 12pt
  - Touch target minimum: 44x44pt

- **Animations**:
  - Card flip: rotation3DEffect Y-axis 180° with spring animation
  - Rating button: scale effect on tap (0.95 → 1.0)
  - Progress bar: animated width change
  - Tab transition: default iOS crossfade

- **Tab Bar**: 4 tabs — Home, Study, Library, Profile

## Code Generation Rules

- One feature per module, high cohesion, low coupling
- MVVM architecture: View → ViewModel → Model/Service
- @Observable for ViewModels, @Model for SwiftData entities
- @MainActor on ViewModels for thread safety
- Semantic naming: Views suffixed with View, ViewModels suffixed with ViewModel
- Never add comments in code unless asked
- Apple native first: SwiftUI, SwiftData, StoreKit2, UserNotifications
- All user-facing strings use String(localized:) for future localization
- Error handling: use try? + optional values, never try!
- SRS calculations centralized in SRSEngine, never in UI layer

## Build & Deployment Checklist

- [ ] Xcode project created with SwiftUI + SwiftData
- [ ] All SwiftData models compile and migrate correctly
- [ ] SM-2 algorithm produces correct intervals (unit tested)
- [ ] All 8 built-in deck JSON files load without errors
- [ ] Card flip animation works smoothly (60fps)
- [ ] Rating buttons update SRS state correctly
- [ ] Free tier 50-card limit enforced
- [ ] StoreKit2 subscription flow completes in sandbox
- [ ] Local notifications fire at configured time
- [ ] Onboarding completes and saves preferences
- [ ] Dark mode renders correctly on all screens
- [ ] Dynamic Type scales all text properly
- [ ] VoiceOver labels on all interactive elements
- [ ] App builds without warnings on Xcode 16+
- [ ] TestFlight distribution ready
