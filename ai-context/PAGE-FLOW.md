# Avatar Connex Application Page Flow

## Overview

This document outlines the complete page flow and navigation structure of the Avatar Connex Flutter application. The app uses `go_router` for navigation and follows a hierarchical structure with distinct flows for authentication, user experience, and creator features.

## 1. Entry & Authentication Flow

```
/onboarding (OnboardingPage)
├── "Sign Up" → /signup (SignupPage)
│   └── /age-confirmation (AgeConfirmationPage)
│       └── /terms-of-use (TermsOfUsePage)
│           └── Account Creation → /upload-profile-image
└── "Log In" → Descope Authentication
    ├── New User → /upload-profile-image
    └── Returning User → /welcome
```

### Profile Setup Flow (New Users)
```
/upload-profile-image (UploadProfileImagePage)
└── /select-interests (SelectInterestsPage)
    └── /credits-offer (CreditsOfferPage)
        └── /success (SuccessPage)
            └── /dashBoard (Main App)
```

### MFA Flow (Optional)
```
/welcome (WelcomePage)
└── /mfa-select (MFASelectPage)
    └── /otp (OtpPage)
        └── Verification Success → Return to previous context
```

## 2. Main Application Structure

### Dashboard (`/dashBoard`)
The main hub with bottom navigation:

```
/dashBoard (DashBoardPage)
├── Tab 1: Explore (ExplorePage)
│   ├── Popular Now Section
│   ├── My Favorites Section
│   └── Avatar Cards → User Profiles/Chats
├── Tab 2: Chat List (ChatListPage)
│   ├── /chat-page (ChatPage) - Individual conversations
│   ├── /video-call-page (VideoCallPage) - Video calls
│   └── /users-looks-profile-page (UsersLooksProfile) - User profiles
└── Tab 3: Search (SearchPage)
    └── Search functionality for users/content
```

### Top Navigation (Available on all main screens)
```
Profile Avatar → /account-menu-page
Credits Display → /add-credits
Notifications → /notification
```

## 3. Account & Settings Navigation

```
/account-menu-page (AccountMenuPage)
├── My Favorites → Dashboard (Favorites Tab)
├── My Credits → Credits Management
├── Settings → /settings (SettingsPage)
│   ├── Account Settings → /account-edit-page
│   ├── Password → /password_update-page
│   ├── My Activity → /my-activity-page
│   ├── Deleted Chats → /deleted-chats-page
│   ├── Chat Experience → /chat-experience-page
│   ├── Topics → /topics-page
│   ├── Payment Info → /payment-info-page
│   │   └── /add-card-page (AddCardPage)
│   └── Subscription → /subscription-page
│       └── /subscription-user-details-page
├── Become a Creator → Creator Onboarding
└── Log Out → /onboarding
```

## 4. Payment & Subscription Flows

### Add Credits
```
/add-credits (AddCreditsPage)
└── Payment Success → /payment-success (SuccessAnimationPage)
```

### Subscribe to Chat
```
/subscribe-chat (SubscribeChatPage)
└── Success → /subscribe-chat-success (SubScribeChatSuccessAnimationPage)
```

## 5. Creator Dashboard Flow

### Creator Onboarding
```
/creators_onboarding_welcome-page (CreatorsOnBoardiningWelcomePage)
└── /introductory-interview-chat-page (Interview Process)
    └── Completion → Creator Dashboard
```

### Creator Dashboard Structure
```
/creators_dashboard-page (CreatorsDashBoardPage)
├── My Avatars → /my-avatars-page (MyAvatarsPages)
│   └── Create New → /create-my-avatar-pages
├── Transactions → /transactions-list-page
├── Engagement → /engagement-page
├── Chat Logs → /chat-logs-page
│   └── View Chat → /chat-logs-chat-page
├── My Account → /my-account-page
├── Password Settings → /password-settings-page
└── Billing & Payouts → /billings-payouts-page
```

## 6. Navigation Patterns

### Route Types
- **Replace Navigation** (`context.go()`): Used for major flow transitions
- **Push Navigation** (`context.push()`): Used for drilling down into details
- **Pop Navigation** (`context.pop()`): Used for returning to previous screens
- **Replace Current** (`context.replace()`): Replace without history

### Protected Routes
- Authentication required for dashboard and all main features
- Redirect to `/onboarding` if not authenticated

### State Management
- Dashboard uses `IndexedStack` to preserve tab states
- Route parameters passed for user IDs, chat IDs, etc.
- Deep linking support throughout the application

## 7. Key Navigation Features

### User Flows
1. **New User Journey**: Onboarding → Signup → Profile Setup → Main App
2. **Returning User**: Login → Welcome → MFA (optional) → Main App
3. **Chat Flow**: Dashboard → Chat List → Individual Chat → Video Call
4. **Payment Flow**: Add Credits → Payment → Success Animation
5. **Creator Journey**: Apply → Interview → Dashboard → Manage Content

### Navigation Guards
- Authentication check on protected routes
- Age verification for new signups
- Terms acceptance required
- MFA enforcement when enabled

### Error Handling
- Unknown routes display error page with path
- Authentication failures redirect to login
- Network errors handled within pages

## 8. Route Configuration

All routes are defined in `/lib/core/router/app_router.dart` using the `go_router` package. The router configuration includes:

- Route paths and page builders
- Navigation observers
- Redirect logic for authentication
- Error handling for unknown routes
- Deep linking support

The application supports web, iOS, Android, and Windows platforms with consistent navigation behavior across all platforms.