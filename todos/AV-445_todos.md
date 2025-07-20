# AV-445: Use Simple and Readable Language in UI Text and Instructions

## Jira Description
**User Experience:** Users should be able to easily understand UI text, instructions, and system messages without confusion. The language should be clear, concise, and free from complex terminology or jargon.

**System Process:** The system should ensure all text content, including buttons, labels, notifications, and help messages, is written in simple and plain language. Readability tests should be performed to ensure accessibility.

**Benefits:** Enhances comprehension for users with cognitive disabilities, non-native speakers, and those with low literacy levels, ensuring a better overall user experience.

## Acceptance Criteria

### AC1: Readability of UI Text
- **Given** an interface with UI text
- **When** a user interacts with it
- **Then** all text should be written at a reading level no higher than Grade 8

### AC2: Clarity of Instructions and System Messages
- **Given** an instruction or system message
- **When** a user reads it
- **Then** it should be easy to understand without requiring additional clarification

### AC3 Detailed Scenarios:

#### Scenario 1: Short and Simple Labels for Buttons and Controls
- **Given** a button or control
- **When** a user views it
- **Then** the label should be concise, using simple and direct language that clearly describes the action (e.g., "Go", "Next", "Submit")

#### Scenario 2: Plain Language for Error Messages
- **Given** an error occurs
- **When** the error message is displayed
- **Then** it should be written in plain language, explaining the issue in simple terms and providing clear steps to resolve it

#### Scenario 3: Readable Text with Sufficient Contrast
- **Given** UI text is displayed on the screen
- **When** a user views the text
- **Then** the contrast between the text and background should be high enough to meet accessibility standards for readability

## Implementation Tasks

### 1. Content Audit and Analysis
- [ ] **Comprehensive audit of all UI text content**
  - Inventory all text strings in the application
  - Analyze current reading level using readability tools
  - Identify complex terminology and jargon
  - Document text that exceeds Grade 8 reading level
  - Priority: High | Estimated: 12 hours

- [ ] **Analyze current localization files**
  - Review `assets/lang/en_US.json` for readability
  - Check `lib/l10n/arb/app_en.arb` and `app_es.arb` files
  - Identify inconsistent language patterns
  - Document translation complexity issues
  - Priority: High | Estimated: 8 hours

### 2. Plain Language Guidelines and Standards
- [ ] **Establish plain language writing guidelines**
  - Create Grade 8 reading level standards
  - Define vocabulary and sentence structure guidelines
  - Establish tone and voice consistency rules
  - Create plain language checklist for content
  - Location: `ai-context/PLAIN-LANGUAGE-GUIDELINES.md`
  - Priority: High | Estimated: 6 hours

- [ ] **Create readability testing framework**
  - Implement automated readability scoring
  - Add Flesch-Kincaid readability tests
  - Create vocabulary complexity analysis
  - Build readability validation tools
  - Location: `lib/utils/readability_utils.dart`
  - Priority: Medium | Estimated: 10 hours

### 3. Button and Control Label Simplification
- [ ] **Simplify all button labels and actions**
  - Replace complex button text with simple actions
  - Use action verbs for button labels
  - Ensure button text clearly describes the action
  - Create consistent button labeling patterns
  - Priority: High | Estimated: 8 hours

- [ ] **Update navigation and menu text**
  - Simplify navigation menu labels
  - Use clear, descriptive menu item names
  - Replace technical terms with user-friendly language
  - Ensure consistent navigation terminology
  - Priority: High | Estimated: 6 hours

### 4. Error Message and System Feedback Rewrite
- [ ] **Rewrite all error messages in plain language**
  - Replace technical error codes with user-friendly messages
  - Provide clear steps to resolve errors
  - Use empathetic and helpful tone
  - Include specific actions users can take
  - Priority: High | Estimated: 12 hours

- [ ] **Simplify system notifications and alerts**
  - Rewrite success messages in plain language
  - Simplify warning and confirmation messages
  - Use clear, direct language for system status
  - Ensure consistent messaging tone
  - Priority: High | Estimated: 8 hours

### 5. Form and Instruction Text Improvement
- [ ] **Simplify form labels and instructions**
  - Use clear, descriptive field labels
  - Provide simple, actionable instructions
  - Replace technical terms with everyday language
  - Add helpful examples where needed
  - Priority: High | Estimated: 10 hours

- [ ] **Create clear help text and tooltips**
  - Rewrite help text in plain language
  - Provide context-specific assistance
  - Use simple explanations for complex features
  - Create consistent help text patterns
  - Priority: Medium | Estimated: 8 hours

### 6. Content-Specific Text Updates
- [ ] **Update authentication and onboarding text**
  - Simplify login and signup instructions
  - Use clear language for password requirements
  - Provide simple onboarding guidance
  - Replace technical terms with user-friendly language
  - Location: `lib/features/login/`, `lib/features/signup/`, `lib/features/onboarding/`
  - Priority: High | Estimated: 8 hours

- [ ] **Simplify chat and messaging text**
  - Use clear language for chat instructions
  - Simplify messaging interface labels
  - Provide simple guidance for chat features
  - Ensure consistent messaging terminology
  - Location: `lib/features/chat_page/`
  - Priority: Medium | Estimated: 6 hours

- [ ] **Update dashboard and analytics text**
  - Simplify dashboard labels and descriptions
  - Use clear language for statistics and metrics
  - Provide simple explanations for data
  - Replace technical terms with everyday language
  - Location: `lib/features/dashboard/`
  - Priority: Medium | Estimated: 8 hours

### 7. Settings and Configuration Text
- [ ] **Simplify settings page text**
  - Use clear, descriptive setting labels
  - Provide simple explanations for options
  - Replace technical terms with user-friendly language
  - Add helpful context for complex settings
  - Location: `lib/features/settings/`
  - Priority: High | Estimated: 6 hours

- [ ] **Update accessibility settings text**
  - Use clear language for accessibility options
  - Provide simple explanations for features
  - Use inclusive and respectful language
  - Ensure accessibility settings are self-explanatory
  - Priority: High | Estimated: 4 hours

### 8. Localization and Translation Updates
- [ ] **Update English localization files**
  - Rewrite all text strings in plain language
  - Ensure consistent terminology across the app
  - Update button labels and interface text
  - Simplify error messages and system feedback
  - Location: `assets/lang/en_US.json`, `lib/l10n/arb/app_en.arb`
  - Priority: High | Estimated: 15 hours

- [ ] **Update Spanish localization with simplified text**
  - Translate simplified English text to Spanish
  - Ensure plain language principles in Spanish
  - Maintain cultural appropriateness
  - Test readability with Spanish-speaking users
  - Location: `lib/l10n/arb/app_es.arb`
  - Priority: Medium | Estimated: 12 hours

### 9. Content Review and Quality Assurance
- [ ] **Implement content review process**
  - Create content review checklist
  - Establish content approval workflow
  - Add readability validation to development process
  - Create content style guide
  - Priority: Medium | Estimated: 6 hours

- [ ] **Test content with target users**
  - Conduct usability testing with diverse user groups
  - Test comprehension with non-native speakers
  - Validate content with users with cognitive disabilities
  - Gather feedback on clarity and understanding
  - Priority: Medium | Estimated: 12 hours

### 10. Documentation and Guidelines
- [ ] **Create comprehensive content guidelines**
  - Document plain language writing standards
  - Create content creation templates
  - Establish content review procedures
  - Include accessibility content requirements
  - Location: `ai-context/CONTENT-GUIDELINES.md`
  - Priority: Low | Estimated: 5 hours

- [ ] **Update developer documentation**
  - Add content guidelines to coding standards
  - Create content implementation examples
  - Document localization best practices
  - Include content accessibility requirements
  - Priority: Low | Estimated: 3 hours

## Technical Implementation Details

### Readability Scoring Implementation
```dart
class ReadabilityUtils {
  /// Calculate Flesch-Kincaid Grade Level
  static double calculateFleschKincaidGrade(String text) {
    final sentences = _countSentences(text);
    final words = _countWords(text);
    final syllables = _countSyllables(text);
    
    if (sentences == 0 || words == 0) return 0;
    
    return 0.39 * (words / sentences) + 11.8 * (syllables / words) - 15.59;
  }
  
  /// Validate text meets Grade 8 reading level
  static bool validateReadabilityLevel(String text, {double maxGrade = 8.0}) {
    final grade = calculateFleschKincaidGrade(text);
    return grade <= maxGrade;
  }
  
  /// Suggest simpler alternatives for complex words
  static List<String> suggestSimplifications(String text) {
    // Implementation for vocabulary simplification suggestions
    return [];
  }
}
```

### Plain Language Guidelines
- **Sentence length**: Maximum 20 words per sentence
- **Paragraph length**: Maximum 5 sentences per paragraph
- **Vocabulary**: Use common words (avoid jargon and technical terms)
- **Active voice**: Use active voice instead of passive voice
- **Direct language**: Use "you" and "your" to address users directly
- **Concrete language**: Use specific, concrete words instead of abstract concepts

### Text Simplification Examples
#### Before (Complex)
- "Authentication credentials are invalid"
- "An error occurred while processing your request"
- "Your subscription has been successfully activated"

#### After (Simple)
- "Your username or password is wrong"
- "Something went wrong. Please try again"
- "Your plan is now active"

## Files Requiring Updates

### Localization Files
- `assets/lang/en_US.json` - Main English text content
- `lib/l10n/arb/app_en.arb` - English localization strings
- `lib/l10n/arb/app_es.arb` - Spanish localization strings

### Core Components
- `lib/components/common_button.dart` - Button text simplification
- `lib/components/app_bar.dart` - Navigation text updates
- `lib/components/error_dialog.dart` - Error message simplification

### Feature Pages (Critical Priority)
- `lib/features/login/login_page.dart` - Login interface text
- `lib/features/signup/signup_page.dart` - Signup interface text
- `lib/features/onboarding/onboarding_page.dart` - Onboarding instructions
- `lib/features/dashboard/dashboard_page.dart` - Dashboard labels
- `lib/features/settings/settings_page.dart` - Settings descriptions

### Form Components
- `lib/features/account_edit_page/account_edit_page.dart` - Form labels
- `lib/features/add_credits/add_credits_page.dart` - Payment text
- `lib/features/upload_profile_image/upload_profile_image_page.dart` - Upload instructions
- `lib/features/create_my_avatar_pages/create_my_avatar_pages.dart` - Avatar creation text

### System Messages
- `lib/features/chat_page/chat_page.dart` - Chat interface text
- `lib/features/otp/otp_page.dart` - OTP verification text
- `lib/features/terms/terms_page.dart` - Terms and conditions text
- `lib/features/mfa_select/mfaselect_page.dart` - MFA selection text

### New Utility Files
- `lib/utils/readability_utils.dart` - Readability testing utilities
- `lib/utils/content_validator.dart` - Content validation tools
- `ai-context/PLAIN-LANGUAGE-GUIDELINES.md` - Plain language guidelines
- `ai-context/CONTENT-GUIDELINES.md` - Content creation guidelines

## Content Guidelines Summary

### Writing Principles
1. **Use simple words**: Choose common words over complex ones
2. **Keep sentences short**: Maximum 20 words per sentence
3. **Use active voice**: "Click the button" not "The button should be clicked"
4. **Be direct**: Use "you" and "your" to address users
5. **Be specific**: Use concrete, specific language
6. **Test readability**: Aim for Grade 8 reading level or lower

### Button Label Guidelines
- Use action verbs (Go, Save, Delete, Send)
- Keep labels under 3 words when possible
- Be specific about the action (Save Profile, not just Save)
- Use familiar language (Sign In, not Authenticate)

### Error Message Guidelines
- Explain what went wrong in simple terms
- Tell users how to fix the problem
- Use a helpful, not blaming tone
- Provide specific steps when possible

## Success Metrics
- [ ] 100% of UI text meets Grade 8 reading level or lower
- [ ] All button labels use simple, action-oriented language
- [ ] Error messages provide clear, actionable guidance
- [ ] User comprehension testing shows 95%+ understanding
- [ ] Content review process implemented and followed
- [ ] Localization files updated with simplified text
- [ ] Readability validation integrated into development workflow
- [ ] Positive user feedback on content clarity

## Accessibility Standards Compliance
- **WCAG 2.1 AA 3.1.5 Reading Level** - Content readable by those with lower secondary education
- **Plain Language Action and Information Act** - Use plain language in government communications
- **ISO 24495-1** - Plain language standards for written communication
- **WCAG 2.1 AA 1.4.12 Text Spacing** - Adequate spacing for readability

## Testing Strategy
1. **Automated Testing** - Readability scoring and validation
2. **Expert Review** - Content review by plain language experts
3. **User Testing** - Comprehension testing with diverse user groups
4. **Accessibility Testing** - Testing with users with cognitive disabilities
5. **Multilingual Testing** - Testing with non-native speakers

## Content Review Process
1. **Content Creation** - Follow plain language guidelines
2. **Readability Testing** - Validate Grade 8 reading level
3. **Peer Review** - Review by team members
4. **Expert Review** - Review by content or accessibility expert
5. **User Testing** - Test with target users
6. **Final Approval** - Approve content for implementation

## Dependencies
- Current localization system
- Content management workflow
- Translation and localization process
- User research and testing capabilities

## Risk Assessment
- **Low Risk** - Content improvements enhance user experience
- **Medium Risk** - Translation complexity for simplified content
- **Mitigation** - Work with experienced translators and conduct user testing

## Timeline Estimate
- **Total**: 146 hours over 4-5 sprints
- **Sprint 1**: Audit and guidelines (26 hours)
- **Sprint 2**: Button labels and basic text (30 hours)
- **Sprint 3**: Error messages and system feedback (36 hours)
- **Sprint 4**: Form text and localization updates (39 hours)
- **Sprint 5**: Testing and documentation (15 hours)

## Implementation Priority
1. **Phase 1** - Error messages and critical user flows
2. **Phase 2** - Button labels and navigation text
3. **Phase 3** - Form instructions and help text
4. **Phase 4** - System messages and notifications
5. **Phase 5** - Testing and validation

## Quality Assurance
- Readability scoring validation
- Content review by plain language experts
- User comprehension testing
- Accessibility compliance verification
- Multilingual content validation
- Content consistency checking across the application

## Test-Driven Development (TDD) Approach

### 1. Unit Tests to Write First

#### ReadabilityUtils Tests
```dart
// test/utils/readability_utils_test.dart
- Test: Flesch-Kincaid calculation accuracy
- Test: Grade level 8 validation works
- Test: Sentence counting correct
- Test: Word counting accurate
- Test: Syllable counting algorithm
- Test: Edge cases (empty text, single word)
```

#### ContentValidator Tests
```dart
// test/utils/content_validator_test.dart
- Test: Sentence length validation (max 20 words)
- Test: Jargon detection works
- Test: Active vs passive voice detection
- Test: Complex word identification
- Test: Readability suggestions generated
```

#### Localization Content Tests
```dart
// test/localization/content_simplicity_test.dart
- Test: All error messages under Grade 8
- Test: Button labels are action-oriented
- Test: Form instructions clear and simple
- Test: No technical jargon in UI text
- Test: Consistent terminology used
```

#### Plain Language Widget Tests
```dart
// test/widgets/plain_language_text_test.dart
- Test: Text displays with proper styling
- Test: Long text wraps correctly
- Test: Accessibility semantics maintained
- Test: Localization switching works
- Test: Text scaling for accessibility
```

### 2. Integration Tests

```dart
// integration_test/content_readability_test.dart
- Test: All screens meet readability standards
- Test: Error messages are understandable
- Test: Form completion with simple instructions
- Test: Navigation labels are clear
- Test: Help text is actually helpful
- Test: Consistent language throughout app
```

### 3. Mobile MCP (Model Context Protocol) Test Plan

#### Test Setup
```yaml
devices:
  - iOS and Android devices
  - Various screen sizes
  - Different language settings
  
test_users:
  - Native English speakers
  - Non-native English speakers
  - Spanish speakers
  - Users with cognitive disabilities
  - Low literacy users
```

#### MCP Test Scenarios

##### Scenario 1: Content Complexity Audit
```
1. Launch app with content analyzer
2. Navigate through all major screens
3. For each screen:
   - Extract all text content
   - Run readability analysis
   - Log: "[MCP DEBUG] Screen: {name}, Grade level: {level}"
   - Take screenshot with overlay
4. Generate readability report:
   - Average grade level
   - Complex sentences found
   - Technical terms identified
5. Export to CSV for review
```

##### Scenario 2: Error Message Testing
```
1. Trigger various error conditions:
   - Invalid login
   - Network error
   - Form validation errors
   - Permission denied
2. For each error:
   - Take screenshot: "error_{type}.png"
   - Log: "[MCP DEBUG] Error text: {message}"
   - Run readability check
   - Log: "[MCP DEBUG] Grade level: {level}"
3. Test error recovery:
   - Follow error instructions
   - Verify clarity of guidance
   - Log success/confusion
```

##### Scenario 3: Form Instruction Clarity
```
1. Navigate to signup form
2. For each field:
   - Read label and instructions
   - Log: "[MCP DEBUG] Field: {name}, Instructions: {text}"
   - Attempt to complete without prior knowledge
   - Note any confusion points
3. Test validation messages:
   - Enter invalid data
   - Read error messages
   - Follow correction guidance
   - Log: "[MCP DEBUG] Validation clear: {bool}"
4. Take screenshot: "form_instructions.png"
```

##### Scenario 4: Button Label Testing
```
1. Audit all button labels
2. For each button:
   - Log: "[MCP DEBUG] Button: {label}"
   - Verify action-oriented text
   - Check word count (≤3 preferred)
   - Verify no ambiguity
3. Test button context:
   - Does label explain action?
   - Is outcome clear?
   - Any technical terms?
4. Generate button audit report
```

##### Scenario 5: User Comprehension Testing
```
1. Present app to test user
2. Ask them to complete tasks:
   - Create account
   - Navigate to settings
   - Complete a purchase
   - Find help
3. For each task:
   - Log: "[MCP DEBUG] Task: {name}, Time: {seconds}"
   - Note confusion points
   - Record questions asked
   - Document text that caused issues
4. Post-task interview:
   - Which text was confusing?
   - What would be clearer?
   - Rate text clarity 1-10
```

##### Scenario 6: Localization Comparison
```
1. Switch to Spanish language
2. Compare text complexity:
   - Same screens as English
   - Run readability analysis
   - Log: "[MCP DEBUG] Spanish grade level: {level}"
3. Test with Spanish speakers:
   - Same tasks as English
   - Note any confusion
   - Compare completion times
4. Document translation issues:
   - Overly literal translations
   - Cultural mismatches
   - Technical terms not translated
```

#### Debug Logging Points
```dart
// Add these debug logs in implementation:
debugPrint('[CONTENT] Text analyzed: "${text.substring(0, 50)}..."');
debugPrint('[CONTENT] Grade level: ${gradeLevel.toStringAsFixed(1)}');
debugPrint('[CONTENT] Sentence length: $wordCount words');
debugPrint('[CONTENT] Complex words found: $complexWords');
debugPrint('[CONTENT] Jargon detected: $jargonTerms');
debugPrint('[CONTENT] Suggestion: $simplifiedText');
```

### 4. Expected Test Results

#### Unit Test Coverage Target: 90%+
- Readability calculations accurate
- Content validation working
- Localization content tested
- Widget rendering correct
- Edge cases handled

#### Integration Test Success Criteria
- Average grade level ≤8 across app
- All error messages actionable
- Form instructions clear
- No technical jargon in UI
- Consistent terminology
- Task completion improved

#### MCP Test Success Metrics
- Content grade level: 100% ≤ Grade 8
- Error message clarity: 95%+ understood
- Button labels: 100% action-oriented
- Form completion: 90%+ first try
- User comprehension: 8+/10 rating
- Task time: 30% faster with simple text
- Spanish content: Same clarity as English

## Implementation Review Status

### Review Date: 2025-07-20

### Implementation Readiness: ✅ READY FOR IMPLEMENTATION

### Overall Assessment:
This todo document is **fully ready for implementation**. It provides thorough guidance for implementing simple and readable language throughout the UI, with concrete examples and clear standards.

### Strengths:
1. **Readability Standards**: Clear Grade 8 reading level target with validation methods
2. **Implementation Examples**: Before/after text simplification examples provided
3. **Comprehensive Audit**: Detailed plan to review all UI text content
4. **Localization Integration**: Addresses both English and Spanish content
5. **Automated Validation**: Includes readability scoring utilities (Flesch-Kincaid)

### What's Ready:
- ✅ Plain language guidelines and principles
- ✅ ReadabilityUtils implementation with scoring algorithms
- ✅ Content audit and analysis procedures
- ✅ Text simplification examples
- ✅ Localization file update strategy
- ✅ Content review process workflow

### Additional Recommendations:
1. **User Testing Groups**: Include non-native speakers and users with cognitive disabilities
2. **Style Guide**: Create comprehensive content style guide for consistency
3. **Translation Quality**: Ensure Spanish translations also meet readability standards
4. **Training**: Provide plain language training to content creators
5. **Ongoing Review**: Establish regular content audits for new features

### Dependencies to Verify:
- Current localization file structure
- Content management workflow
- Translation service capabilities
- User research resources for testing

### Implementation Approach:
1. Audit existing content for complexity
2. Create plain language guidelines
3. Simplify high-priority content first (errors, auth)
4. Update localization files systematically
5. Test with diverse user groups

### Priority Content Areas:
- Error messages (highest impact)
- Authentication flows (login/signup)
- System notifications
- Form instructions
- Settings descriptions

### Content Principles:
- Maximum 20 words per sentence
- Use common vocabulary
- Active voice preferred
- Direct "you" language
- Concrete over abstract

### Next Steps:
1. Run readability analysis on current content
2. Create content simplification templates
3. Start with error message rewrites
4. Set up content review workflow
5. Plan user comprehension testing