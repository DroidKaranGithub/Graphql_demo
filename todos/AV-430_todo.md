# AV-430: Provide Text Alternatives for Non-Text Content (Icons and Buttons)

## Issue Information
- **Ticket**: AV-430
- **Priority**: High
- **Type**: Accessibility Enhancement
- **Status**: To Do

## Description

**User Experience**: Users relying on assistive technology should receive textual explanations for non-text elements like icons and buttons.

**System Process**: The system should ensure that each non-text element has an associated ARIA label or alternative description.

**Benefits**: Improves accessibility for users who depend on screen readers and other assistive technologies.

## Acceptance Criteria

### 1. Screen Reader Announcement for Icon Navigation
- **Given**: An icon is used for navigation
- **When**: A screen reader user focuses on it
- **Then**: It should announce its function accurately

### 2. Tooltip for Icon-Only Button
- **Given**: A button only has an icon
- **When**: A user hovers over it
- **Then**: A tooltip with a textual label should appear

### 3. Scenario: ARIA Labels for Icon-Only Buttons
- **Given**: An icon-only button
- **When**: A screen reader user focuses on it
- **Then**: The button should have an appropriate ARIA label (e.g., aria-label="Submit") that clearly describes its function

### 4. Scenario: Screen Reader Announcement for Interactive Icons
- **Given**: An interactive icon (e.g., play, pause, close) is focused
- **When**: A screen reader user navigates to it
- **Then**: It should announce the icon's action or state (e.g., "Play video", "Pause music", "Close modal")

## Technical Implementation Plan

### Phase 1: Icon and Button Audit
- [ ] Audit all existing icon-only buttons in the app
- [ ] Identify navigation icons that lack text alternatives
- [ ] Catalog interactive icons and their current accessibility state
- [ ] Review existing semantic labels and tooltips

### Phase 2: Semantic Label Implementation
- [ ] Add semantic labels to all icon-only buttons
- [ ] Implement proper Flutter `Semantics` widgets
- [ ] Add tooltips for icon-only interactive elements
- [ ] Ensure state changes are announced correctly

### Phase 3: Testing and Validation
- [ ] Test with TalkBack (Android) and VoiceOver (iOS)
- [ ] Validate all icons announce their purpose correctly
- [ ] Test tooltip functionality across platforms
- [ ] Verify navigation accessibility

## Files to Modify

### Core Components
- `lib/components/app_bar.dart`
- `lib/components/navigation_buttons.dart`
- `lib/components/common_button.dart`
- `lib/components/custom_button_with_gradient.dart`

### Icon-Heavy Features
- `lib/features/dashboard/dashboard_page.dart`
- `lib/features/chat_page/chat_page.dart`
- `lib/features/video_audio_call_page/video_call_page.dart`
- `lib/features/search_page/search_page.dart`
- `lib/features/setttings_page/settings_page.dart`

### Navigation and Bottom Bar
- `lib/router/app_router.dart` (navigation elements)
- Any bottom navigation bar implementations
- Tab bar implementations

### Icon Assets
- Review all SVG icons in `assets/images/icons/`
- Ensure icon names are descriptive for semantic purposes

## Implementation Details

### 1. Accessible Icon Button Widget
```dart
class AccessibleIconButton extends StatelessWidget {
  const AccessibleIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.semanticLabel,
    this.tooltip,
    this.size = 24.0,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String semanticLabel;
  final String? tooltip;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      enabled: onPressed != null,
      child: Tooltip(
        message: tooltip ?? semanticLabel,
        child: IconButton(
          icon: Icon(icon, size: size),
          onPressed: onPressed,
        ),
      ),
    );
  }
}
```

### 2. Accessible SVG Icon Widget
```dart
class AccessibleSvgIcon extends StatelessWidget {
  const AccessibleSvgIcon({
    super.key,
    required this.assetPath,
    required this.semanticLabel,
    this.width,
    this.height,
    this.color,
  });

  final String assetPath;
  final String semanticLabel;
  final double? width;
  final double? height;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      image: true,
      label: semanticLabel,
      child: SvgPicture.asset(
        assetPath,
        width: width,
        height: height,
        color: color,
        semanticsLabel: semanticLabel,
      ),
    );
  }
}
```

### 3. Navigation Icon Button
```dart
class NavigationIconButton extends StatelessWidget {
  const NavigationIconButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.isSelected = false,
  });

  final String icon;
  final String label;
  final VoidCallback onTap;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      selected: isSelected,
      child: Tooltip(
        message: label,
        child: InkWell(
          onTap: onTap,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                icon,
                semanticsLabel: label,
              ),
              Text(
                label,
                style: Theme.of(context).textTheme.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```

### 4. Contextual Icon Button with State
```dart
class ContextualIconButton extends StatelessWidget {
  const ContextualIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.baseLabel,
    this.isActive = false,
    this.activeLabel,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String baseLabel;
  final bool isActive;
  final String? activeLabel;

  @override
  Widget build(BuildContext context) {
    final currentLabel = isActive && activeLabel != null 
        ? activeLabel! 
        : baseLabel;
    
    return Semantics(
      button: true,
      label: currentLabel,
      enabled: onPressed != null,
      child: Tooltip(
        message: currentLabel,
        child: IconButton(
          icon: Icon(icon),
          onPressed: onPressed,
        ),
      ),
    );
  }
}
```

### 5. Semantic Label Constants
```dart
class SemanticLabels {
  // Navigation
  static const String home = 'Navigate to home';
  static const String search = 'Search content';
  static const String profile = 'View profile';
  static const String settings = 'Open settings';
  static const String back = 'Go back';
  
  // Actions
  static const String play = 'Play video';
  static const String pause = 'Pause video';
  static const String stop = 'Stop playback';
  static const String close = 'Close dialog';
  static const String menu = 'Open menu';
  static const String more = 'More options';
  
  // Communication
  static const String send = 'Send message';
  static const String call = 'Start call';
  static const String endCall = 'End call';
  static const String mute = 'Mute microphone';
  static const String unmute = 'Unmute microphone';
  
  // Content
  static const String favorite = 'Add to favorites';
  static const String unfavorite = 'Remove from favorites';
  static const String share = 'Share content';
  static const String delete = 'Delete item';
  static const String edit = 'Edit item';
  
  // Media
  static const String camera = 'Take photo';
  static const String gallery = 'Open gallery';
  static const String upload = 'Upload file';
  static const String download = 'Download file';
}
```

### 6. Tooltip Configuration
```dart
class TooltipConfig {
  static const Duration showDelay = Duration(milliseconds: 500);
  static const Duration hideDelay = Duration(milliseconds: 1500);
  
  static TooltipThemeData theme(BuildContext context) {
    return TooltipThemeData(
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(4),
      ),
      textStyle: const TextStyle(
        color: Colors.white,
        fontSize: 12,
      ),
      waitDuration: showDelay,
      showDuration: hideDelay,
    );
  }
}
```

## Current Icon Audit Results

### Navigation Icons (Based on existing assets)
- `home_selected.svg` / `home_unselected.svg` → "Navigate to home"
- `search_selected.svg` / `search_unselected.svg` → "Search content"
- `chat_bubble_selected.svg` / `chat_bubble_unselected.svg` → "View messages"
- `account.svg` / `account_circle.svg` → "View profile"
- `settings.svg` / `settings_white.svg` → "Open settings"

### Action Icons
- `arrow_back.svg` → "Go back"
- `close_round.svg` → "Close"
- `send.svg` → "Send message"
- `camera.svg` → "Take photo"
- `videocam.svg` → "Start video call"
- `videocam_off.svg` → "End video call"
- `mic_icon.svg` → "Microphone"
- `more_horiz.svg` → "More options"

### Content Icons
- `favorite.svg` / `favorite_white.svg` → "Add to favorites" / "Remove from favorites"
- `delete.svg` / `delete_color.svg` → "Delete item"
- `stars.svg` / `stars_color.svg` / `stars_white.svg` → "Rate content"
- `share.svg` → "Share content"
- `link.svg` → "Copy link"

## Testing Requirements

### Manual Testing
- [ ] Navigate through app using only keyboard/screen reader
- [ ] Verify all icon buttons announce their purpose
- [ ] Test tooltip functionality on hover/long press
- [ ] Confirm state changes are announced (e.g., mute/unmute)
- [ ] Validate navigation flow with assistive technology

### Accessibility Testing
- [ ] TalkBack testing on Android devices
- [ ] VoiceOver testing on iOS devices
- [ ] Test with other screen readers (NVDA, JAWS if applicable)
- [ ] Verify semantic focus order
- [ ] Test with high contrast modes

### Automated Testing
- [ ] Unit tests for semantic label constants
- [ ] Widget tests for accessible components
- [ ] Semantic testing with Flutter's accessibility tools
- [ ] Integration tests for navigation flows

## Implementation Priority

### High Priority (Must Fix)
1. Navigation buttons and bottom navigation
2. Primary action buttons (send, call, close)
3. Media controls (play, pause, mute)
4. Back/close buttons in dialogs and modals

### Medium Priority
1. Secondary action buttons (favorite, share)
2. Settings and configuration icons
3. Search and filter icons
4. Status indicators with icons

### Low Priority
1. Decorative icons (if any)
2. Brand/logo icons
3. Category/topic icons with text labels

## User Stories

### As a blind user using a screen reader
- I want to know what each button does before activating it
- I need clear, descriptive labels for all interactive elements
- I want to understand the current state of toggleable buttons

### As a user with motor disabilities
- I want tooltips to help me understand icon functions
- I need sufficient time to read tooltips before they disappear
- I want consistent labeling across the app

### As a user with cognitive disabilities
- I want clear, simple language in button labels
- I need tooltips to remind me of button functions
- I want consistent icon meanings throughout the app

## Definition of Done

- [ ] All icon-only buttons have semantic labels
- [ ] All interactive icons have tooltips
- [ ] Navigation icons announce their function correctly
- [ ] State changes are announced by screen readers
- [ ] Tooltips appear on hover/long press
- [ ] All accessibility tests pass
- [ ] Screen reader testing completed on both platforms
- [ ] Code review completed with accessibility focus
- [ ] Documentation updated with semantic label guidelines
- [ ] QA testing completed with assistive technology

## Best Practices

### Semantic Label Guidelines
- Use action-oriented language ("Send message" not "Send button")
- Be specific about the action ("Start video call" not "Video")
- Include state information for toggles ("Mute microphone" / "Unmute microphone")
- Keep labels concise but descriptive
- Use consistent terminology across the app

### Tooltip Best Practices
- Provide context beyond just the icon name
- Use sentence case for tooltip text
- Keep tooltips brief (under 50 characters)
- Ensure tooltips don't obstruct content
- Test tooltip timing for accessibility

### State Management
- Update semantic labels when button state changes
- Announce state changes to screen readers
- Provide visual and auditory feedback for state changes
- Ensure state is communicated clearly in labels

## Resources

- [Flutter Accessibility Guide](https://docs.flutter.dev/development/accessibility-and-localization/accessibility)
- [WCAG 2.1 Guidelines - Non-text Content](https://www.w3.org/WAI/WCAG21/Understanding/non-text-content.html)
- [Android Accessibility Guidelines](https://developer.android.com/guide/topics/ui/accessibility)
- [iOS Accessibility Guidelines](https://developer.apple.com/accessibility/ios/)
- [Material Design Accessibility](https://material.io/design/usability/accessibility.html)
- [Semantic Labels Best Practices](https://www.w3.org/WAI/ARIA/apg/practices/names-and-descriptions/)

## Related Issues
- AV-429: Alt text for images (should be implemented together)
- Any future keyboard navigation improvements
- Focus management enhancements

## Implementation Review Status

### Review Date: 2025-07-20

### Implementation Readiness: ✅ READY FOR IMPLEMENTATION

### Overall Assessment:
This todo document is **fully ready for implementation**. It provides comprehensive guidance for adding text alternatives to all non-text content, particularly icons and buttons.

### Strengths:
1. **Detailed Code Examples**: Includes complete implementations for `AccessibleIconButton`, `AccessibleSvgIcon`, and `NavigationIconButton`
2. **Icon Inventory**: Complete audit of existing icon assets with semantic label mappings
3. **Semantic Label Constants**: Pre-defined semantic labels for consistent implementation
4. **Testing Guidelines**: Clear testing procedures for screen readers and tooltips
5. **Platform Compliance**: Addresses both iOS and Android accessibility requirements

### What's Ready:
- ✅ Reusable accessible component implementations
- ✅ Complete icon asset mapping with semantic labels
- ✅ Tooltip configuration and styling
- ✅ Testing procedures for accessibility validation
- ✅ Implementation priority levels (High/Medium/Low)
- ✅ File modification paths clearly identified

### Additional Recommendations:
1. **Icon Audit Verification**: Verify the icon inventory is still current with latest app version
2. **Translation Needs**: Prepare semantic labels for Spanish localization early
3. **Design System Integration**: Coordinate with design team on tooltip styling standards
4. **Performance Testing**: Test tooltip rendering performance with many icons on screen

### Dependencies to Verify:
- Current SVG icon implementation patterns
- Existing tooltip usage in the app
- Material Design compliance requirements
- Localization framework for semantic labels

### Next Steps:
1. Start with High Priority items (navigation and primary actions)
2. Create reusable components first (`AccessibleIconButton`, etc.)
3. Implement semantic label constants
4. Update navigation components systematically
5. Test with screen readers after each component update