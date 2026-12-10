// The app's theme. Pages and components use these names:
// `color: primary`, `style: bodyMedium`. Edit a value, add a
// custom color, text style or token, or delete a custom one,
// then push. Colors are 0xAARRGGBB; `dark:` is the dark-mode
// value.
// `darkMode = true` adds a dark mode; the editor canvas, `./fft preview`
// and light-mode phones show the light (first) values.

final darkMode = false;

// Colors
final primary = Color(0xFF15464D, dark: 0xFF15464D);
final secondary = Color(0xFFB4D6C5, dark: 0xFFB4D6C5);
final tertiary = Color(0xFFF5EFE6, dark: 0xFFF5EFE6);
final alternate = Color(0xFF637A73, dark: 0xFF637A73);
final primaryBackground = Color(0xFFF5EFE6, dark: 0xFFF5EFE6);
final secondaryBackground = Color(0xFFFFFFFF, dark: 0xFFFFFFFF);
final primaryText = Color(0xFF15464D, dark: 0xFF15464D);
final secondaryText = Color(0xFF4D605B, dark: 0xFF4D605B);
final accent1 = Color(0xFFDCE6DA, dark: 0xFFDCE6DA);
final accent2 = Color(0xFFB4D6C5, dark: 0xFFB4D6C5);
final accent3 = Color(0xFFF5EFE6, dark: 0xFFF5EFE6);
final accent4 = Color(0xFFFFFFFF, dark: 0xFFFFFFFF);
final success = Color(0xFF216B57, dark: 0xFF216B57);
final warning = Color(0xFF805800, dark: 0xFF805800);
final error = Color(0xFFB42335, dark: 0xFFB42335);
final info = Color(0xFFFFFFFF, dark: 0xFFFFFFFF);

// Fonts: a Google Font FlutterFlow has (it lacks some newer ones).
final primaryFont = 'Inter Tight';
final secondaryFont = 'Inter';

// Text styles
final displayLarge = TextStyle(font: primaryFont, size: 64, weight: 600, color: primaryText);
final displayMedium = TextStyle(font: primaryFont, size: 44, weight: 600, color: primaryText);
final displaySmall = TextStyle(font: primaryFont, size: 36, weight: 600, color: primaryText);
final headlineLarge = TextStyle(font: primaryFont, size: 32, weight: 600, color: primaryText);
final headlineMedium = TextStyle(font: primaryFont, size: 28, weight: 600, color: primaryText);
final headlineSmall = TextStyle(font: primaryFont, size: 24, weight: 600, color: primaryText);
final titleLarge = TextStyle(font: primaryFont, size: 20, weight: 600, color: primaryText);
final titleMedium = TextStyle(font: primaryFont, size: 18, weight: 600, color: primaryText);
final titleSmall = TextStyle(font: primaryFont, size: 16, weight: 600, color: primaryText);
final labelLarge = TextStyle(font: secondaryFont, size: 16, weight: 400, color: secondaryText);
final labelMedium = TextStyle(font: secondaryFont, size: 14, weight: 400, color: secondaryText);
final labelSmall = TextStyle(font: secondaryFont, size: 12, weight: 400, color: secondaryText);
final bodyLarge = TextStyle(font: secondaryFont, size: 16, weight: 400, color: primaryText);
final bodyMedium = TextStyle(font: secondaryFont, size: 14, weight: 400, color: primaryText);
final bodySmall = TextStyle(font: secondaryFont, size: 12, weight: 400, color: primaryText);

// Custom text styles
final soccerBrand = TextStyle(font: primaryFont, size: 72, weight: 400, color: info);
final soccerFlow = TextStyle(font: 'Roboto Mono', size: 76, weight: 400, color: secondary);
final compactBrand = TextStyle(font: primaryFont, size: 52, weight: 400, color: info);
final compactFlow = TextStyle(font: 'Roboto Mono', size: 56, weight: 400, color: secondary);
final appBarTitle = TextStyle(font: primaryFont, size: 22, weight: 600, color: primaryText);
final menuButton = TextStyle(font: primaryFont, size: 20, weight: 600, color: primaryText);
final teamCardTitle = TextStyle(font: secondaryFont, size: 16, weight: 700, color: primaryText);

// Design tokens
final spacing = Spacing(xs: 4, sm: 8, md: 16, lg: 24, xl: 32);
final radius = Radius(sm: 8, md: 16, lg: 24, full: 9999);
final shadows = Shadows(
  sm: Shadow(blur: 3, dy: 1, color: Color(0x1A000000)),
  md: Shadow(blur: 6, dy: 3, color: Color(0x1A000000)),
  lg: Shadow(blur: 15, dy: 8, color: Color(0x1A000000)),
  xl: Shadow(blur: 25, dy: 16, color: Color(0x1A000000)),
);

// Screen widths where layouts switch (phone, tablet, desktop)
final breakpoints = Breakpoints(small: 479, medium: 767, large: 991);
