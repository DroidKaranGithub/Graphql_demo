# AV-2545: High Severity Security Issues - TODO List

**JIRA Ticket**: AV-2545  
**Project**: connex-app  
**Priority**: High Severity  
**Date Created**: 2025-01-24  

## Overview
This document tracks the resolution of three high-severity security issues identified in the Avatar Connex Flutter application.

---

## Issue 1: Hardcoded Credentials in Source Code
**Status**: ✅ **COMPLETED**  
**Evidence/Location(s)**: `lib/services/descope_service.dart`, `lib/bootstrap.dart` (Descope Project ID)

### ✅ Tasks Completed:
- [x] **Created environment configuration system**
  - Created `lib/config/app_config.dart` - Central configuration class
  - Created flavor-specific environment files:
    - `lib/config/env/env_development.dart`
    - `lib/config/env/env_staging.dart`  
    - `lib/config/env/env_production.dart`

- [x] **Updated main entry points**
  - Modified `lib/main_development.dart` to initialize development config
  - Modified `lib/main_staging.dart` to initialize staging config
  - Modified `lib/main_production.dart` to initialize production config

- [x] **Removed hardcoded credentials**
  - Updated `lib/bootstrap.dart:45` - Now uses `AppConfig.instance.descopeProjectId`
  - Updated `lib/services/descope_service.dart:24` - Now uses `AppConfig.instance.descopeFlowUrl`

- [x] **Added security measures**
  - Created `.env.example` file with placeholder values (safe to commit)
  - Created environment-specific `.env` files:
    - `.env.development` - Development credentials
    - `.env.staging` - Staging credentials  
    - `.env.production` - Production credentials
  - Updated `.gitignore` to exclude all `.env` files from version control

### ✅ Resolution Summary:
- **Before**: Hardcoded `'P2uwMzPpOM1sK2VTPyaTPeWg3vom'` in source code
- **After**: Uses `--dart-define` flags or environment configuration
- **Security Impact**: Credentials no longer exposed in source code

### Usage Instructions:
```bash
# Run with environment variables
flutter run --flavor development --target lib/main_development.dart \
  --dart-define=DESCOPE_PROJECT_ID=your_project_id \
  --dart-define=DESCOPE_FLOW_URL=your_flow_url
```

---

## Issue 2: Missing Critical Android Permissions  
**Status**: ❌ **PENDING**  
**Evidence/Location(s)**: `android/app/src/main/AndroidManifest.xml` (CAMERA, RECORD_AUDIO, STORAGE missing)

### 📋 Tasks To Complete:
- [ ] **Audit current Android permissions**
  - [ ] Review `android/app/src/main/AndroidManifest.xml`
  - [ ] Document currently declared permissions
  - [ ] Identify missing critical permissions

- [ ] **Add missing camera permissions**
  - [ ] Add `<uses-permission android:name="android.permission.CAMERA" />`
  - [ ] Add camera feature requirement if needed
  - [ ] Test camera functionality on Android devices

- [ ] **Add missing audio permissions**
  - [ ] Add `<uses-permission android:name="android.permission.RECORD_AUDIO" />`
  - [ ] Add `<uses-permission android:name="android.permission.MODIFY_AUDIO_SETTINGS" />` if needed
  - [ ] Test audio recording functionality

- [ ] **Add missing storage permissions**
  - [ ] Add `<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />`
  - [ ] Add `<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />`
  - [ ] Consider Android 13+ granular media permissions
  - [ ] Add `<uses-permission android:name="android.permission.READ_MEDIA_IMAGES" />` (API 33+)
  - [ ] Add `<uses-permission android:name="android.permission.READ_MEDIA_VIDEO" />` (API 33+)

- [ ] **Update runtime permission handling**
  - [ ] Verify `permission_handler` package usage
  - [ ] Update permission request flows in the app
  - [ ] Add proper permission denied handling

- [ ] **Test and validate**
  - [ ] Test on Android devices with different API levels
  - [ ] Verify all media capture features work
  - [ ] Test file access and storage functionality

### 🔍 Investigation Required:
- Review app features to determine exact permissions needed
- Check if app handles runtime permissions properly
- Verify compatibility with Android 13+ permission model

---

## Issue 3: Insecure JWT Token Storage
**Status**: ✅ **COMPLETED**  
**Evidence/Location(s)**: `lib/repositories/auth/auth_repository_impl.dart` (tokens stored in memory only)

### ✅ Tasks Completed:
- [x] **Added secure storage dependency**
  - Added `flutter_secure_storage: ^9.2.2` to `pubspec.yaml`
  - Installed dependencies with `flutter pub get`

- [x] **Created secure token storage service**
  - Created `lib/services/secure_token_storage_service.dart`
  - Features implemented:
    - Encrypted storage (iOS Keychain, Android Keystore)
    - Persistent storage across app restarts
    - Token expiration handling (5-minute buffer)
    - User data storage alongside tokens
    - Automatic cleanup on logout
    - Session validation checks

- [x] **Updated auth repository**
  - Modified `lib/repositories/auth/auth_repository_impl.dart`:
    - Replaced in-memory `String? _token` with `SecureTokenStorageService`
    - Updated `isLoggedIn()` to return `Future<bool>` 
    - Added secure token storage on successful login
    - Added secure user data storage
    - Added helper methods: `getCurrentToken()`, `getStoredUserData()`

- [x] **Updated abstract interface**
  - Modified `lib/repositories/auth/auth_repository.dart`:
    - Changed `bool isLoggedIn()` → `Future<bool> isLoggedIn()`

- [x] **Verified compatibility**
  - Confirmed no breaking changes to existing code
  - Router continues to use `DescopeService.isLoggedIn` (unchanged)
  - No ViewModels directly call `AuthRepository.isLoggedIn()`
  - Code compiles successfully with `flutter analyze`

### ✅ Resolution Summary:
- **Before**: JWT tokens stored only in memory (`String? _token`)
- **After**: Encrypted storage with iOS Keychain/Android Keystore
- **Security Impact**: 
  - ✅ Persistent secure storage
  - ✅ OS-level encryption  
  - ✅ Automatic expiration handling
  - ✅ Cross-platform compatibility

---

## Overall Progress

| Issue | Status | Priority | Completed |
|-------|--------|----------|-----------|
| **Hardcoded Credentials** | ✅ Complete | High | 2025-01-24 |
| **Missing Android Permissions** | ❌ Pending | High | - |
| **Insecure JWT Storage** | ✅ Complete | High | 2025-01-24 |

### Summary:
- **Completed**: 2/3 issues (67%)
- **Remaining**: 1/3 issues (33%)
- **Next Priority**: Android permissions audit and implementation

---

## Next Steps

1. **Immediate Action Required**: 
   - Complete Android permissions analysis and implementation
   - Test permission handling on various Android devices

2. **Testing & Validation**:
   - Comprehensive testing of all resolved security issues
   - Security review of implemented solutions
   - Performance impact assessment

3. **Documentation**:
   - Update deployment documentation with new environment variable requirements
   - Create security guidelines for future development

---

## Notes

- **Environment Configuration**: Developers need to set up `.env` files or use `--dart-define` flags
- **Backward Compatibility**: All changes maintain backward compatibility with existing app functionality
- **Security Best Practices**: All solutions follow Flutter/Android security best practices

**Last Updated**: 2025-01-24  
**Assignee**: Development Team  
**Reviewer**: Security Team