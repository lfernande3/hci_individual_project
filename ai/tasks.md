# CityUHK Mobile App - Development Tasks
## Based on PRD v1.0 (Oct 7, 2025)

---

## 📋 Project Overview
**Goal:** Improve CityUHK Mobile app's navigation and UX with 3 core features: onboarding flow, redesigned homepage with next event widget, and customizable bottom navbar.

**Timeline:** Oct 7-8, 2025  
**Deliverable:** Screenshots for visual demo (no functional deployment required)

---

## 🎯 Sprint Planning

### Phase 1: Clean Architecture Setup (Oct 7)
- [x] **TASK-001** Project initialization and dependencies ✅ COMPLETED
- [x] **TASK-002** Clean architecture folder structure ✅ COMPLETED
- [ ] **TASK-003** Dependency injection setup
- [ ] **TASK-004** Core routing configuration

### Phase 2: UI with Routing (Oct 7)
- [ ] **TASK-005** App theme and branding setup
- [ ] **TASK-006** Homepage UI implementation
- [ ] **TASK-007** Bottom navigation bar
- [ ] **TASK-008** Onboarding flow UI
- [ ] **TASK-009** Settings page for customization

### Phase 3: Logic/Mocks (Oct 7-8)
- [ ] **TASK-010** Mock data layer implementation
- [ ] **TASK-011** State management setup
- [ ] **TASK-012** Business logic implementation
- [ ] **TASK-013** Offline support and error handling

### Phase 4: Screenshots & Polish (Oct 8)
- [ ] **TASK-014** Visual testing and screenshots
- [ ] **TASK-015** Final polish and documentation

---

## 📝 Detailed Task Breakdown

### 🏗️ PHASE 1: Clean Architecture Setup

#### TASK-001: Project Initialization and Dependencies ✅ COMPLETED
**Priority:** High | **Estimated Time:** 30 min | **Assignee:** Developer

**Description:** Set up Flutter project with required dependencies

**Acceptance Criteria:**
- [x] Flutter project created with proper naming ✅
- [x] All required packages added to pubspec.yaml ✅
- [x] Dependencies resolved and working ✅

**Dependencies to Add:**
```yaml
dependencies:
  flutter:
    sdk: flutter
  go_router: ^12.0.0
  provider: ^6.0.5
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  intro_slider: ^4.2.1
  qr_flutter: ^4.1.0
  http: ^1.1.0
  get_it: ^7.6.4

dev_dependencies:
  flutter_test:
    sdk: flutter
  hive_generator: ^2.0.1
  build_runner: ^2.4.7
```

**Notes:** Ensure compatibility with iOS 15+ and Android 10+

---

#### TASK-002: Clean Architecture Folder Structure ✅ COMPLETED
**Priority:** High | **Estimated Time:** 20 min | **Assignee:** Developer

**Description:** Create clean architecture folder structure

**Acceptance Criteria:**
- [x] Proper folder structure created ✅
- [x] Barrel exports set up for each layer ✅
- [x] Initial files created with basic structure ✅

**Folder Structure:**
```
lib/
├── core/
│   ├── constants/
│   ├── errors/
│   ├── theme/
│   └── utils/
├── data/
│   ├── datasources/
│   ├── models/
│   ├── repositories/
│   └── mocks/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
├── presentation/
│   ├── pages/
│   ├── widgets/
│   ├── providers/
│   └── routes/
└── main.dart
```

---

#### TASK-003: Dependency Injection Setup
**Priority:** High | **Estimated Time:** 30 min | **Assignee:** Developer

**Description:** Configure GetIt for dependency injection

**Acceptance Criteria:**
- [ ] GetIt service locator configured
- [ ] All repositories and use cases registered
- [ ] Proper separation for easy API swapping

**Implementation Notes:**
- Create `injection_container.dart`
- Register mock repositories for demo
- Prepare structure for future API integration

---

#### TASK-004: Core Routing Configuration
**Priority:** High | **Estimated Time:** 45 min | **Assignee:** Developer

**Description:** Set up GoRouter for navigation

**Acceptance Criteria:**
- [ ] GoRouter configured with all routes
- [ ] Bottom navigation integration
- [ ] Proper route guards and redirects
- [ ] Deep linking support prepared

**Routes to Implement:**
- `/` - Homepage
- `/onboarding` - Onboarding flow
- `/timetable` - Timetable screen
- `/qr` - CityU ID QR screen
- `/settings` - Settings page
- `/login` - Login redirect

---

### 🎨 PHASE 2: UI with Routing

#### TASK-005: App Theme and Branding Setup
**Priority:** High | **Estimated Time:** 45 min | **Assignee:** Developer

**Description:** Implement CityU branding and theme system

**Acceptance Criteria:**
- [ ] CityU color scheme implemented (#A50034, #F58220, #6A1B9A)
- [ ] Helvetica font family configured
- [ ] Dark/light mode support
- [ ] Material 3 design system integration

**Color Specifications:**
- Primary: #A50034 (Burgundy)
- Secondary: #F58220 (Orange) / #6A1B9A (Purple)
- Background: System adaptive
- Surface: System adaptive with transparency support

---

#### TASK-006: Homepage UI Implementation
**Priority:** High | **Estimated Time:** 2 hours | **Assignee:** Developer

**Description:** Create minimalist homepage with next event widget and grid

**Acceptance Criteria:**
- [ ] App bar with CityUHK logo (left) and login status (right)
- [ ] Half-screen next event widget with burgundy accents
- [ ] 2-column grid below widget
- [ ] Scrollable feeds for News/CAP/CityUTube
- [ ] Responsive design for different screen sizes

**Widget Components:**
- Next event display with time/location/room
- Semester week count (e.g., "W5")
- Placeholder: "Welcome back to CityUHK Mobile"
- Grid items: Student Life, Campus, Grade Report, etc.

---

#### TASK-007: Bottom Navigation Bar
**Priority:** High | **Estimated Time:** 1.5 hours | **Assignee:** Developer

**Description:** Implement customizable bottom navigation

**Acceptance Criteria:**
- [ ] 5-button bottom navigation bar
- [ ] Material icons implementation
- [ ] Persistent across app navigation
- [ ] Integration with GoRouter

**Default Icons:**
- Timetable: `calendar_today`
- Chatbot: `chat_bubble`
- QR: `qr_code`
- Account: `account_circle`
- Settings: `settings`

---

#### TASK-008: Onboarding Flow UI
**Priority:** High | **Estimated Time:** 2 hours | **Assignee:** Developer

**Description:** Create 5-step onboarding tour using intro_slider

**Acceptance Criteria:**
- [ ] 5 onboarding slides implemented
- [ ] Skip/Remove options per element
- [ ] Rivian-inspired minimalist design
- [ ] Arrows and highlights for UI elements
- [ ] Accessibility support

**Onboarding Steps:**
1. Welcome (CityU branding)
2. App bar/login tour
3. Next event widget intro
4. Navbar customization
5. Permissions (notifications/location)

---

#### TASK-009: Settings Page for Customization
**Priority:** Medium | **Estimated Time:** 1.5 hours | **Assignee:** Developer

**Description:** Create settings page for navbar customization

**Acceptance Criteria:**
- [ ] Drag-to-reorder navbar items
- [ ] Add/remove navbar buttons
- [ ] Max 5 buttons enforcement
- [ ] Dark/light mode toggle
- [ ] Settings persistence with Hive

**Available Navbar Options:**
- Timetable, Chatbot, CityU ID QR, Account Info
- Campus Map, Room Availability, Academic Calendar
- Authenticator, Sports Facilities, Contacts, Emergency, News, CAP

---

### ⚙️ PHASE 3: Logic/Mocks

#### TASK-010: Mock Data Layer Implementation
**Priority:** High | **Estimated Time:** 1 hour | **Assignee:** Developer

**Description:** Create mock data sources and JSON files

**Acceptance Criteria:**
- [ ] Mock timetable data (JSON)
- [ ] Mock user data
- [ ] Mock news/CAP/CityUTube feeds
- [ ] Mock academic calendar events
- [ ] Modular structure for future API integration

**Mock Data Files:**
- `timetable_mock.json` - Lectures, exams, locations
- `user_mock.json` - User profile data
- `events_mock.json` - Academic events
- `feeds_mock.json` - News, CAP, CityUTube content

---

#### TASK-011: State Management Setup
**Priority:** High | **Estimated Time:** 1 hour | **Assignee:** Developer

**Description:** Implement Provider-based state management

**Acceptance Criteria:**
- [ ] User state provider
- [ ] Navigation state provider
- [ ] Theme state provider
- [ ] Onboarding state provider
- [ ] Proper state persistence with Hive

**Providers to Create:**
- `UserProvider` - Login status, user data
- `NavigationProvider` - Bottom navbar configuration
- `ThemeProvider` - Dark/light mode
- `OnboardingProvider` - Onboarding completion status

---

#### TASK-012: Business Logic Implementation
**Priority:** High | **Estimated Time:** 1.5 hours | **Assignee:** Developer

**Description:** Implement core business logic and use cases

**Acceptance Criteria:**
- [ ] Next event calculation logic
- [ ] Semester week count calculation
- [ ] Navbar customization logic
- [ ] Login status management
- [ ] Data filtering and sorting

**Use Cases:**
- `GetNextEventUseCase` - Find next academic event
- `CalculateWeekUseCase` - Calculate semester week
- `ManageNavbarUseCase` - Handle navbar customization
- `CheckLoginStatusUseCase` - Manage authentication state

---

#### TASK-013: Offline Support and Error Handling
**Priority:** Medium | **Estimated Time:** 1 hour | **Assignee:** Developer

**Description:** Implement offline mode and error handling

**Acceptance Criteria:**
- [ ] Offline data caching with Hive
- [ ] Retry buttons for failed loads
- [ ] Error state UI components
- [ ] Network connectivity detection
- [ ] Graceful degradation

**Error Scenarios:**
- No network connection
- Failed data loads
- Empty states (no events, no data)
- Invalid user states

---

### 📸 PHASE 4: Screenshots & Polish

#### TASK-014: Visual Testing and Screenshots
**Priority:** High | **Estimated Time:** 1 hour | **Assignee:** Developer

**Description:** Create comprehensive screenshots for demo

**Acceptance Criteria:**
- [ ] Homepage screenshots (light/dark mode)
- [ ] Onboarding flow screenshots
- [ ] Settings page screenshots
- [ ] Different screen sizes tested
- [ ] All user flows documented

**Screenshot Requirements:**
- iOS and Android versions
- Light and dark mode variants
- Different user states (logged in/out)
- Various screen sizes
- Error states and edge cases

---

#### TASK-015: Final Polish and Documentation
**Priority:** Medium | **Estimated Time:** 30 min | **Assignee:** Developer

**Description:** Final polish and create documentation

**Acceptance Criteria:**
- [ ] Code cleanup and optimization
- [ ] README.md updated
- [ ] Screenshots organized
- [ ] Demo flow documented
- [ ] Future API integration notes

---

## 🎯 User Story Mapping

### US-001: Onboarding Flow for New Users
**Related Tasks:** TASK-008, TASK-011, TASK-012
**Priority:** High
**Definition of Done:** New users see mandatory 5-step tour on first launch with skip options

### US-002: Clear Login Status
**Related Tasks:** TASK-006, TASK-011, TASK-012
**Priority:** High
**Definition of Done:** App bar shows clear login status with redirect to CityU login

### US-003: Next Event Widget
**Related Tasks:** TASK-006, TASK-010, TASK-012
**Priority:** High
**Definition of Done:** Half-screen widget shows next academic event with semester week count

### US-004: Customizable Bottom Navbar
**Related Tasks:** TASK-007, TASK-009, TASK-011
**Priority:** High
**Definition of Done:** Users can customize navbar with max 5 buttons, changes persist

### US-005: Offline Mode Support
**Related Tasks:** TASK-013
**Priority:** Medium
**Definition of Done:** App works offline with cached data and retry buttons

### US-006: Grid Layout for Screens
**Related Tasks:** TASK-006
**Priority:** Medium
**Definition of Done:** Homepage has 2-column grid with scrollable feeds

---

## ✅ Definition of Done

### For Each Task:
- [ ] Code implemented and tested
- [ ] Meets acceptance criteria
- [ ] Follows Flutter best practices
- [ ] Responsive design implemented
- [ ] Accessibility considerations addressed
- [ ] Code reviewed and documented

### For Each Feature:
- [ ] All related tasks completed
- [ ] User story acceptance criteria met
- [ ] Visual design matches specifications
- [ ] Performance requirements met (<1s load, <2 taps for daily tasks)
- [ ] Screenshots captured for demo

### For Project Completion:
- [ ] All high-priority user stories implemented
- [ ] Visual demo ready with screenshots
- [ ] Code is modular for future API integration
- [ ] Documentation updated
- [ ] Project ready for stakeholder review

---

## 🚨 Risks & Mitigation

| Risk | Impact | Mitigation | Owner |
|------|--------|------------|-------|
| Flutter rendering issues | High | Test on both iOS/Android simulators | Developer |
| Time constraints | Medium | Focus on high-priority features first | Developer |
| Mock data limitations | Low | Ensure modular structure for API swap | Developer |
| Design inconsistencies | Medium | Regular visual reviews against PRD | Developer |

---

## 📊 Progress Tracking

**Overall Progress:** 2/15 tasks completed (13.3%)

### Phase Progress:
- **Phase 1 (Setup):** 2/4 tasks (50%) ✅ TASK-001, TASK-002 COMPLETED
- **Phase 2 (UI):** 0/5 tasks (0%)
- **Phase 3 (Logic):** 0/4 tasks (0%)
- **Phase 4 (Polish):** 0/2 tasks (0%)

### Priority Breakdown:
- **High Priority:** 2/11 tasks (18.2%)
- **Medium Priority:** 0/4 tasks (0%)

---

## 📝 Notes

- Focus on visual appeal over functionality (screenshots only)
- Maintain modularity for future API integration
- Follow CityU branding guidelines strictly
- Test on multiple screen sizes and orientations
- Document any deviations from PRD requirements

---

**Last Updated:** Oct 7, 2025  
**Next Review:** After Phase 1 completion  
**Contact:** Development Team
