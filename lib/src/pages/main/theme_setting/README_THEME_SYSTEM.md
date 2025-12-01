# Theme System Documentation

## Overview
The theme system allows each chat to have its own independent theme (Light, Dark, or Letshare). Themes are persisted per chat and automatically applied when entering a chat.

## Architecture

### Core Components

1. **ThemeConfig** (`theme_config.dart`)
   - Centralized configuration for all theme colors
   - Each theme type has a single `ThemeConfig` instance
   - Contains all UI colors: backgrounds, text, buttons, bubbles, borders, dividers

2. **ThemeService** (`services/theme_service.dart`)
   - Singleton service that manages per-chat themes
   - Extends `ChangeNotifier` for reactive UI updates
   - Stores themes as `Map<String, ThemeType>` (chatId → theme)
   - Persists themes to SharedPreferences as JSON

3. **ThemeType Enum** (`theme_config.dart`)
   ```dart
   enum ThemeType { light, dark, letshare }
   ```

### File Structure
```
lib/src/
├── pages/main/theme_setting/
│   ├── choose_theme/
│   │   ├── theme_page.dart          # Theme selection screen
│   │   ├── theme_vm.dart            # Theme selection logic
│   │   └── widgets/
│   │       ├── theme_card.dart      # Individual theme card UI
│   │       └── theme_config.dart    # ⭐ Theme configuration model
│   └── review_theme/
│       ├── review_theme_page.dart   # Theme preview screen
│       └── review_theme_vm.dart     # Theme preview logic
├── services/
│   └── theme_service.dart           # ⭐ Central theme management service
└── pages/main/chat/page/chats_list/
    ├── chats_list_page.dart         # Chat screen (applies theme)
    └── widgets/
        └── chat_bubble.dart         # Themed message bubbles
```

## How It Works

### 1. Theme Selection Flow
```
ChatPage → ChatsListPage → ChatSettingPage → ThemePage → ReviewThemePage
                                                              ↓ [Select]
                                                         Save & Navigate Back
```

### 2. Theme Application
```dart
// When entering a chat
ThemeService.setActiveChatId(chatId)
  → Loads theme for this chat
  → Updates active theme config
  → Notifies listeners (UI rebuilds)

// In UI components
final themeService = locator<ThemeService>();
backgroundColor: themeService.getBackgroundColor()
textColor: themeService.getHeaderTextColor()
buttonColor: themeService.getSendButtonColor()
```

### 3. Theme Persistence
```dart
// Save theme
await ThemeService.saveThemeForChat(chatId, ThemeType.dark)
  → Updates in-memory map
  → Converts map to JSON
  → Saves to SharedPreferences

// Load themes on app start
ThemeService.initialize()
  → Reads JSON from SharedPreferences
  → Parses to Map<String, ThemeType>
```

## Adding a New Theme

### Step 1: Add Theme to Enum
```dart
// In theme_config.dart
enum ThemeType { light, dark, letshare, sunset } // ← Add new theme
```

### Step 2: Create ThemeConfig Instance
```dart
// In theme_config.dart
class ThemeConfig {
  // ... existing configs ...
  
  /// Sunset Theme Configuration (New!)
  static const ThemeConfig sunset = ThemeConfig(
    // Message colors
    primaryMessageColor: Color(0xFFFF6B6B),    // Warm red for sender
    secondaryMessageColor: Color(0xFFFFE66D),  // Warm yellow for receiver
    
    // Text colors
    primaryTextColor: Colors.white,
    secondaryTextColor: Color(0xFF2C3E50),
    headerTextColor: Colors.white,
    hintTextColor: Color(0xFFFFE66D).withOpacity(0.6),
    timeTextColor: Color(0xFFFFE66D).withOpacity(0.8),
    
    // Background colors
    backgroundColor: Color(0xFF1A1A2E),         // Dark blue background
    headerBackgroundColor: Color(0xFF1A1A2E),
    inputBackgroundColor: Color(0xFF0F0F1E),   // Darker input
    
    // Button colors
    sendButtonColor: Color(0xFFFF6B6B),        // Red send button
    closeButtonBackgroundColor: Color(0xFFFF6B6B).withOpacity(0.2),
    closeButtonIconColor: Colors.white,
    
    // Border and divider
    borderColor: Color(0xFFFF6B6B).withOpacity(0.3),
    dividerBackgroundColor: Color(0xFFFF6B6B).withOpacity(0.2),
    dividerTextColor: Color(0xFFFFE66D),
  );
}
```

### Step 3: Update getConfig Method
```dart
// In theme_config.dart
static ThemeConfig getConfig(ThemeType type) {
  switch (type) {
    case ThemeType.light:
      return ThemeConfig.light;
    case ThemeType.dark:
      return ThemeConfig.dark;
    case ThemeType.letshare:
      return ThemeConfig.letshare;
    case ThemeType.sunset: // ← Add case
      return ThemeConfig.sunset;
  }
}
```

### Step 4: Update getThemeName Method
```dart
// In theme_config.dart
static String getThemeName(ThemeType type) {
  switch (type) {
    case ThemeType.light:
      return 'Light';
    case ThemeType.dark:
      return 'Dark';
    case ThemeType.letshare:
      return 'Letshare';
    case ThemeType.sunset: // ← Add case
      return 'Sunset';
  }
}
```

### Step 5: Add ThemeCard UI
```dart
// In theme_card.dart - Update color methods
Color _getBackgroundColor() {
  switch (themeType) {
    case ThemeType.light:
      return AppColor.hF3F4F6;
    case ThemeType.dark:
      return AppColor.h111927;
    case ThemeType.letshare:
      return AppColor.h084C2E;
    case ThemeType.sunset: // ← Add case
      return Color(0xFF1A1A2E);
  }
}

Color _getPrimaryMessageColor() {
  switch (themeType) {
    case ThemeType.light:
      return AppColor.hCBD5E1;
    case ThemeType.dark:
      return AppColor.h334155;
    case ThemeType.letshare:
      return AppColor.h45B931;
    case ThemeType.sunset: // ← Add case
      return Color(0xFFFF6B6B);
  }
}

// ... update other color methods similarly
```

### Step 6: Add ThemeCard to UI
```dart
// In theme_page.dart - _buildThemeCards()
Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: [
    ThemeCard(
      themeType: ThemeType.light,
      isSelected: provider.selectedTheme == ThemeType.light,
      onTap: () => provider.selectTheme(ThemeType.light),
    ),
    ThemeCard(
      themeType: ThemeType.dark,
      isSelected: provider.selectedTheme == ThemeType.dark,
      onTap: () => provider.selectTheme(ThemeType.dark),
    ),
    ThemeCard(
      themeType: ThemeType.letshare,
      isSelected: provider.selectedTheme == ThemeType.letshare,
      onTap: () => provider.selectTheme(ThemeType.letshare),
    ),
    // ← Add new theme card
    ThemeCard(
      themeType: ThemeType.sunset,
      isSelected: provider.selectedTheme == ThemeType.sunset,
      onTap: () => provider.selectTheme(ThemeType.sunset),
    ),
  ],
)
```

### Step 7: Add Preview Messages (Optional)
```dart
// In review_theme_page.dart - _getWelcomeMessage()
String _getWelcomeMessage() {
  switch (_themeTypeEnum) {
    case ThemeType.light:
      return '☀️ Welcome to Light Theme! ...';
    case ThemeType.dark:
      return '🌙 Welcome to Dark Theme! ...';
    case ThemeType.letshare:
      return '🌱 Welcome to Letshare Theme! ...';
    case ThemeType.sunset: // ← Add case
      return '🌅 Welcome to Sunset Theme! Warm colors for cozy evenings.';
  }
}
```

### Step 8: Test!
```bash
flutter pub run build_runner build --delete-conflicting-outputs
flutter run
```

## Color Properties Reference

Each `ThemeConfig` must define these 16 color properties:

### Message Bubbles
- `primaryMessageColor` - Sender message bubble background
- `secondaryMessageColor` - Receiver message bubble background

### Text Colors
- `primaryTextColor` - Sender message text
- `secondaryTextColor` - Receiver message text
- `headerTextColor` - Page header/title text
- `hintTextColor` - Input field hint text
- `timeTextColor` - Message timestamp text

### Backgrounds
- `backgroundColor` - Main page background
- `headerBackgroundColor` - Header area background
- `inputBackgroundColor` - Text input field background

### Buttons
- `sendButtonColor` - Send message button
- `closeButtonBackgroundColor` - Close/back button background
- `closeButtonIconColor` - Close/back button icon

### Borders & Dividers
- `borderColor` - Dividers, input borders
- `dividerBackgroundColor` - Date divider background
- `dividerTextColor` - Date divider text

## Best Practices

### ✅ DO
- Define all 16 colors for each theme
- Use consistent color naming (e.g., `h45B931` for hex colors)
- Test theme on both light and dark system themes
- Consider accessibility (contrast ratios)
- Use `.withOpacity()` for subtle effects

### ❌ DON'T
- Hardcode colors in UI components (use ThemeService)
- Modify ThemeService directly in pages (use through locator)
- Forget to update `getConfig` and `getThemeName` switches
- Skip testing theme persistence after app restart

## Troubleshooting

### Theme not updating after selection
- Check if `ThemeService.setActiveChatId()` is called in `ChatsListPage.initChat()`
- Ensure `AnimatedBuilder` wraps Scaffold with `themeService` as animation
- Verify `notifyListeners()` is called in ThemeService methods

### Colors not matching ThemeCard preview
- ThemeCard uses its own color methods (for preview)
- ReviewThemePage uses `ThemeConfig.getConfig()` (for preview)
- ChatsListPage uses `ThemeService` getters (for actual theme)
- Ensure all three sources use the same color values

### Theme not persisted across app restarts
- Check `ThemeService.initialize()` is called in `main_dev.dart` and `main_prod.dart`
- Verify `SharedPrefs.chatThemes` getter/setter in `share_prefs.dart`
- Confirm JSON encoding/decoding works: `jsonEncode(themesMap)` → `jsonDecode(savedThemesJson)`

## API Reference

### ThemeService Methods

```dart
// Initialize (call on app start)
void initialize()

// Set active chat (call when entering chat)
void setActiveChatId(String chatId)

// Get theme for specific chat
ThemeType getThemeForChat(String chatId)

// Save theme for chat
Future<void> saveThemeForChat(String chatId, ThemeType theme)

// Reload active theme (call after modal closes)
void reloadActiveTheme()

// Color getters (use in UI)
Color getSenderBubbleColor()
Color getReceiverBubbleColor()
Color getSenderTextColor()
Color getReceiverTextColor()
Color getHeaderTextColor()
Color getHintTextColor()
Color getTimeTextColor()
Color getBackgroundColor()
Color getHeaderBackgroundColor()
Color getInputBackgroundColor()
Color getSendButtonColor()
Color getCloseButtonBackgroundColor()
Color getCloseButtonIconColor()
Color getBorderColor()
Color getDividerBackgroundColor()
Color getDividerTextColor()

// Properties
ThemeType get currentTheme
String? get activeChatId
ThemeConfig get config
```

### ThemeConfig Methods

```dart
// Get config for theme type
static ThemeConfig getConfig(ThemeType type)

// Get display name for theme type
static String getThemeName(ThemeType type)

// Predefined configs
static const ThemeConfig light
static const ThemeConfig dark
static const ThemeConfig letshare
```

## Examples

### Example 1: Using Theme in a Page
```dart
class MyCustomPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final themeService = locator<ThemeService>();
    
    return AnimatedBuilder(
      animation: themeService,
      builder: (context, child) {
        return Scaffold(
          backgroundColor: themeService.getBackgroundColor(),
          appBar: AppBar(
            backgroundColor: themeService.getHeaderBackgroundColor(),
            title: Text(
              'My Page',
              style: TextStyle(color: themeService.getHeaderTextColor()),
            ),
          ),
          body: Column(
            children: [
              Text(
                'Hello',
                style: TextStyle(color: themeService.getHeaderTextColor()),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: themeService.getSendButtonColor(),
                ),
                onPressed: () {},
                child: Text('Button'),
              ),
            ],
          ),
        );
      },
    );
  }
}
```

### Example 2: Preview Mode in Custom Widget
```dart
class MyCustomBubble extends StatelessWidget {
  final ThemeType? previewTheme;
  
  Color _getColor() {
    if (previewTheme != null) {
      // Preview mode
      return ThemeConfig.getConfig(previewTheme!).primaryMessageColor;
    }
    // Normal mode
    return locator<ThemeService>().getSenderBubbleColor();
  }
  
  @override
  Widget build(BuildContext context) {
    return Container(
      color: _getColor(),
      child: Text('Message'),
    );
  }
}
```

## Migration Guide

If you have existing hardcoded colors, migrate them to use ThemeService:

### Before
```dart
Container(
  color: AppColor.white,
  child: Text(
    'Title',
    style: TextStyle(color: AppColor.black),
  ),
)
```

### After
```dart
final themeService = locator<ThemeService>();
Container(
  color: themeService.getBackgroundColor(),
  child: Text(
    'Title',
    style: TextStyle(color: themeService.getHeaderTextColor()),
  ),
)
```

## Performance Considerations

- ThemeService extends `ChangeNotifier` - minimal overhead
- `AnimatedBuilder` efficiently rebuilds only when theme changes
- JSON encoding/decoding happens only on save/load (not per frame)
- Theme config instances are `const` - no memory allocation

## Future Enhancements

Potential features to consider:

1. **Custom Theme Creation**
   - Allow users to create custom themes
   - Color picker UI
   - Save custom themes to cloud

2. **Theme Import/Export**
   - Share themes between users
   - Import themes from JSON files
   - Community theme marketplace

3. **Scheduled Themes**
   - Auto-switch to dark theme at night
   - Follow system theme settings
   - Per-chat schedule customization

4. **Theme Animations**
   - Smooth color transitions when switching
   - Animated theme preview
   - Theme change celebrations

---

**Last Updated:** November 7, 2025
**Version:** 1.0
**Maintainer:** Development Team
