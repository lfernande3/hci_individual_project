# CityUHK Mobile App Navigation Improvement
## Product Requirements Document (PRD)

---

## 1. Overview

### 🎯 Product Vision
The main point of this project is to improve the CityUHK Mobile app's information architecture (IA), UX, and navigation to allow users to find features faster, reducing cognitive stress and time spent. This update targets new users (e.g., freshmen, exchange students, campus visitors) with quick onboarding and basics, and existing students/residence residents with efficient daily access. By tackling issues like unclear login status, lack of onboarding, cluttered home screens, excessive taps, distracting info, and overwhelming drawers, the app will become more intuitive and user-centric, aligning with the Double Diamond design process (focusing on Define and Develop phases).

**Inspirations:** 
- **Rivian app** for minimalism (clean layouts, status indicators, quick controls)
- **Revolut** for at-a-glance info (prominent widgets for key data like next events, without extras like illustrations or stats)

### 🚨 Problem Statement
New and existing users experience frustration when navigating the CityUHK Mobile app daily on campus or in residences, as unclear status indicators, absent onboarding, and overloaded interfaces require excessive taps and scanning to access essential academic features, leading to reduced efficiency and higher cognitive load.

### ❓ HMW Question (Guiding Ideation)
> **How Might We** redesign the homepage and navigation to prioritize quick academic access for all users so that daily tasks can be completed in under 2 taps without overwhelming options?

### 👥 Target Users

| User Type | Focus Area | Priority |
|-----------|------------|----------|
| **Primary:** New users (freshmen, exchange students, campus visitors) | Mandatory onboarding and simple flows | High |
| **Secondary:** Existing students and residence residents | Customization and efficiency | High |

### 📋 Scope

**This MVP demo focuses on 3 core features:**

1. **Onboarding flow** (mandatory on first download, with per-element opt-out/remove options)
2. **Redesigned homepage** with next event widget and grid access to key screens
3. **Customizable bottom navbar** (max 5 buttons) for quick navigation

**Out of scope:** Real API integrations (use mocks, modular for future connections), non-academic features, advanced personalization beyond navbar/settings, full app redesign. For this demo, focus is on screenshots with no functional deployment—visual appeal is sufficient.

### 📊 Success Metrics

#### Quantitative
- **<2 taps** for daily tasks (e.g., timetable, CityU ID QR)
- **Reduce feature find time by 50%** (simulated tests)
- **App load <1s** (mocked)

#### Qualitative
- User feedback on reduced stress (**>4/5 ease score**)
- Validation via **3+ demo tests** showing faster navigation (visual review)

### 🛠 Tech Stack

| Component | Technology | Purpose |
|-----------|------------|---------|
| **Framework** | Flutter | Cross-platform for iOS/Android |
| **Routing** | GoRouter | Navigation |
| **Architecture** | Clean Architecture | Layers: presentation/UI with routing, domain/business logic, data/repos with mocks |

#### Recommended Packages

| Package | Purpose | Notes |
|---------|---------|-------|
| **Provider** | State Management | Simple, modular |
| **Hive** | Storage | Offline caching, user prefs like navbar customizations |
| **intro_slider** | Onboarding | For tour |
| **flutter/material.dart** | Theme | ThemeData with system dark/light support |
| **qr_flutter** | QR | For ID code |
| **http** | Future API | Mocked |
| **flutter_bloc** | Logic | Optional, kept minimal |

#### Modularity
- Use dependency injection (e.g., get_it) for easy API swaps
- Separate mocks in data layer (e.g., JSON files) for future real integrations
- Keep implementation simple and modular for future additions (e.g., new buttons/screens via config)

## 2. User Stories

> *Prioritized based on research hypotheses, interviews, and focus on all problems (login visibility, onboarding absence, feature access, taps, clutter, drawer overload).*

### 🔴 High Priority

#### US-001: Onboarding Flow for New Users
**As a** freshman (new user)  
**I want** a mandatory onboarding flow on first download  
**So that** I can learn key navigation without confusion, with options to skip or remove elements if unwanted

**Priority:** High (Addresses Hypotheses 1 & 2)

---

#### US-002: Clear Login Status
**As an** exchange student (visitor)  
**I want** a clear login status in the app bar (redirecting to official CityU login)  
**So that** I can authenticate easily, with a subtle logout notice

**Priority:** High (Addresses Hypothesis 1)

---

#### US-003: Next Event Widget
**As a** residence resident (existing user)  
**I want** a homepage with a prominent next event widget (academic only, showing next lecture/exam and semester week count)  
**So that** I get at-a-glance info without distractions

**Priority:** High (Addresses Hypotheses 3, 4, 5)

---

#### US-004: Customizable Bottom Navbar
**As** any user  
**I want** a customizable bottom navbar (max 5 buttons, editable in settings) with defaults like CityU ID QR, timetable, account info, campus map, etc.  
**So that** I can access daily tasks in <2 taps

**Priority:** High (Addresses Hypotheses 3, 4, 6)

### 🟡 Medium Priority

#### US-005: Offline Mode Support
**As a** user  
**I want** offline mode support with retry buttons for data loads  
**So that** I can use basic features without connectivity

**Priority:** Medium (Addresses general UX resilience)

---

#### US-006: Grid Layout for Screens
**As** any user  
**I want** a grid below the widget (max 2 per row) for screens like Student Life, Campus, Grade Report, etc., with vertical scrollable feeds for News, CAP, and CityUTube  
**So that** I can access various features efficiently

**Priority:** Medium (Addresses Hypotheses 5 & 6)



## 3. Key Features & Requirements

### 🚀 Feature 1: Onboarding Flow

#### Description
Mandatory 5-step tour on first download only (welcome, app bar/login tour, next event widget intro, navbar customization, permissions for notifications/location). Skippable with "Remove/Skip" per element (e.g., skip permissions); Detect via Hive to show once.

#### Requirements

| Component | Specification |
|-----------|---------------|
| **Steps** | Welcome (CityU branding), highlight app bar/login, widget tour, navbar intro, permissions |
| **Personalization** | None; Generic flow |
| **Visuals** | Arrows/highlights; Rivian-inspired minimalism (clean slides) |

#### Technical Implementation
- **Tech:** Flutter package like `intro_slider`; Store completion in Hive
- **Edge Cases:** Offline (static tour); Accessibility (voice-over)

---

### 🏠 Feature 2: Homepage with Next Event Widget and Grid

#### Description
Minimalist homepage inspired by Rivian/Revolut: Top app bar with static CityUHK logo icon (left), user full name or login button (right, redirects to official CityU login page, subtle logout notice). Prominent half-screen widget with transparent background, next academic event (lecture/exam from mock timetable/schedule), semester week count (e.g., "W5" top left/right per space), clickable to timetable with time/location/room. Below: Grid (2 per row, Rivian-style no order) for screens (Student Life, Campus, Grade Report, Important Contacts, News, CityU CAP, CityUTube); Vertical scrollable feeds for News/CAP/CityUTube (5 hardcoded items, load more mocked).

#### Requirements

| Component | Specification |
|-----------|---------------|
| **Widget** | Half-screen, transparent with burgundy accents (#A50034); Clickable to mock timetable; Include time/location/room; Week count top left/right if space allows |
| **Placeholder** | "Welcome back to CityUHK Mobile" if no events |
| **Background** | Follow system dark/light mode (toggle in settings); Use university colors (primary #A50034, secondary orange #F58220/purple #6A1B9A per branding; Helvetica font, webpage-style clean, subtle logout notice not too visible but noticeable—e.g., grayed "Log In" text) |
| **Grid** | Card-based, tappable; No illustrations/stats |

#### Technical Implementation
- **Tech:** Flutter widgets (Card/GridView/ListView for feeds); Mocks in data layer (JSON)
- **Edge Cases:** No events (placeholder); Offline (cached data, retry button on load fail)

---

### 🧭 Feature 3: Customizable Bottom Navbar

#### Description
Bottom navigation bar with up to 5 buttons, customizable in settings (add/remove/reorder). Defaults: Timetable, Chatbot, CityU ID QR, Timetable (duplicate intentional?), Account Info. Additional options: Campus Map, Room Availability, Academic Calendar, Authenticator, Sports Facilities Booking, Contacts, Emergency, News, CAP.

#### Requirements

| Component | Specification |
|-----------|---------------|
| **Icons/Labels** | Material icons (Timetable: `calendar_today`, Chatbot: `chat_bubble`, QR: `qrcode`, Account: `account_circle`); Persistent |
| **Customization** | Settings page with drag-to-reorder list; Defaults as listed |
| **Performance** | <2 taps for essentials (e.g., direct to timetable screen) |

#### Technical Implementation
- **Tech:** Flutter's BottomNavigationBar with GoRouter; Store prefs in Hive
- **Edge Cases:** Max 5 enforcement; Offline navigation (static routes)

## 4. Acceptance Criteria

### 🌐 General Requirements

| Criterion | Specification |
|-----------|---------------|
| **Performance** | App loads <1s (mocked) |
| **Compatibility** | iOS 15+/Android 10+ |
| **Branding** | Follows CityU branding (#A50034 primary, #F58220/#6A1B9A secondary, Helvetica) |
| **Accessibility** | Screen reader, high contrast support |
| **Deployment** | Screenshots only, no functional deployment—visual appeal sufficient |

### 🎯 Feature-Specific Criteria

#### Onboarding Flow
- ✅ Shows once only
- ✅ Completes in <1 min
- ✅ Per-element skip works

#### Homepage
- ✅ Next event widget half-screen, clickable
- ✅ <2 taps to daily tasks
- ✅ Grid/scroll smooth

#### Bottom Navbar
- ✅ Custom changes persist
- ✅ No crashes on reorder

### 🔒 Security & Testing

| Area | Requirements |
|------|-------------|
| **Security** | Mock auth only; Sanitize any inputs (future-ready) |
| **Testing** | Unit for logic (e.g., week count); E2E for flows; UX audit (visibility—login notice, efficiency—<2 taps per Fitts' Law, A/B mock tests) |

## 5. Risks & Dependencies

### ⚠️ Risks

| Risk | Mitigation |
|------|------------|
| **Flutter platform rendering** | Test both iOS and Android |
| **Mock data limits** | Ensure modularity for future API integration |

### 🔗 Dependencies

| Type | Description |
|------|-------------|
| **Current** | None (demo mocks) |
| **Future** | Easy API connect via data layer repos |

### 📅 Timeline

| Phase | Duration | Tasks |
|-------|----------|-------|
| **Clean Architecture Setup** | Oct 7 | Project structure, dependencies |
| **UI with Routing** | Oct 7 | Homepage, navigation, components |
| **Logic/Mocks** | Oct 7-8 | Business logic, mock data, state management |
| **Screenshots** | Oct 8 | Visual documentation, final polish |

---

## 6. Appendices

### 📚 References
- **Rivian** (minimal status/controls)
- **Revolut** (at-a-glance widgets)
- **CityU webpages** for style

### 🎨 Wireframes
**Layout Description:**
- Top bar: Logo icon left, Name/Login right (subtle logout)
- Half-screen widget center with "W5" top left
- Grid below (2xN)
- Bottom navbar with 5 icons
- *Attach Figma sketches*

### 📝 Change Log
- **Updated draft** - Oct 7, 2025

---

## 7. Cursor Prompt Structure

### 🏗️ Clean Architecture Setup
> "Generate a Flutter clean architecture skeleton with presentation (UI/routing), domain (business logic), data (mocks with JSON), using GoRouter, Provider, Hive. Modular for API swap."

### 🎨 UI with Routing
> "Design homepage UI: AppBar (CityU logo static left, Name/Login right), half-screen Next Event widget (transparent, burgundy accents, W5 top left), 2xN Grid (Student Life, Campus...), BottomNavBar (5 customizable icons). Use GoRouter for routes."

### ⚙️ Logic/Mocks
> "Add logic: Mock next event data (JSON: lecture time/location/room), offline retry button, navbar prefs in Hive. No API calls."