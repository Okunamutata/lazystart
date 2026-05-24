part of '../theme_provider.dart';

ThemeData get darkTheme => _DarkThemeHelper.theme;

class _DarkThemeHelper {
  static ThemeData theme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: _colorScheme,
    splashColor: _colorScheme.primary,
    scaffoldBackgroundColor: _colorScheme.surface,
    dividerTheme: _dividerTheme,
    bottomNavigationBarTheme: _bottomNavTheme,
    progressIndicatorTheme: _progressIndicatorTheme,
    inputDecorationTheme: _inputDecorationTheme,
    switchTheme: _switchTheme,
    splashFactory: NoSplash.splashFactory,
    appBarTheme: _appBarTheme,
    outlinedButtonTheme: _outlinedButtonTheme,
    filledButtonTheme: _filledButtonTheme,
    textButtonTheme: _textButtonTheme,
    textTheme: _textTheme,
    snackBarTheme: _snackBarTheme,
    listTileTheme: _listTileTheme,
    actionIconTheme: _actionIconTheme,
    segmentedButtonTheme: _segmentedButtonTheme,
  );

  static const ColorScheme _colorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: LfColorsDarkMode.primaryColor,
    onPrimary: LfColorsDarkMode.onPrimaryColor,
    primaryContainer: LfColorsDarkMode.primaryContainerColor,
    onPrimaryContainer: LfColorsDarkMode.onPrimaryContainerColor,
    primaryFixed: LfColorsDarkMode.primaryFixedColor,
    primaryFixedDim: LfColorsDarkMode.primaryFixedDimColor,
    onPrimaryFixed: LfColorsDarkMode.onPrimaryFixedColor,
    onPrimaryFixedVariant: LfColorsDarkMode.onPrimaryFixedVariantColor,
    secondary: LfColorsDarkMode.secondaryColor,
    onSecondary: LfColorsDarkMode.onSecondaryColor,
    secondaryContainer: LfColorsDarkMode.secondaryContainerColor,
    onSecondaryContainer: LfColorsDarkMode.onSecondaryContainerColor,
    secondaryFixed: LfColorsDarkMode.secondaryFixedColor,
    secondaryFixedDim: LfColorsDarkMode.secondaryFixedDimColor,
    onSecondaryFixed: LfColorsDarkMode.onSecondaryFixedColor,
    onSecondaryFixedVariant: LfColorsDarkMode.onSecondaryFixedVariantColor,
    tertiary: LfColorsDarkMode.tertiaryColor,
    onTertiary: LfColorsDarkMode.onTertiaryColor,
    tertiaryContainer: LfColorsDarkMode.tertiaryContainerColor,
    onTertiaryContainer: LfColorsDarkMode.onTertiaryContainerColor,
    tertiaryFixed: LfColorsDarkMode.tertiaryFixedColor,
    tertiaryFixedDim: LfColorsDarkMode.tertiaryFixedDimColor,
    onTertiaryFixed: LfColorsDarkMode.onTertiaryFixedColor,
    onTertiaryFixedVariant: LfColorsDarkMode.onTertiaryFixedVariantColor,
    error: LfColorsDarkMode.errorColor,
    onError: LfColorsDarkMode.onErrorColor,
    errorContainer: LfColorsDarkMode.errorContainerColor,
    onErrorContainer: LfColorsDarkMode.onErrorContainerColor,
    surfaceDim: LfColorsDarkMode.surfaceDimColor,
    surface: LfColorsDarkMode.surfaceColor,
    surfaceBright: LfColorsDarkMode.surfaceBrightColor,
    surfaceContainerLowest: LfColorsDarkMode.surfaceContainerLowestColor,
    surfaceContainerLow: LfColorsDarkMode.surfaceContainerLowColor,
    surfaceContainer: LfColorsDarkMode.surfaceContainerColor,
    surfaceContainerHigh: LfColorsDarkMode.surfaceContainerHighColor,
    surfaceContainerHighest: LfColorsDarkMode.surfaceContainerHighestColor,
    surfaceTint: LfColorsDarkMode.surfaceTint,
    onSurface: LfColorsDarkMode.onSurfaceColor,
    onSurfaceVariant: LfColorsDarkMode.onSurfaceVariantColor,
    outline: LfColorsDarkMode.outlineColor,
    outlineVariant: LfColorsDarkMode.outlineVariantColor,
    inverseSurface: LfColorsDarkMode.inverseSurfaceColor,
    onInverseSurface: LfColorsDarkMode.inverseOnSurfaceColor,
    inversePrimary: LfColorsDarkMode.inversePrimaryColor,
    shadow: LfColorsDarkMode.shadowColor,
    scrim: LfColorsDarkMode.scrimColor,
  );

  static final TextTheme _textTheme = TextTheme(
    displayLarge: TextStyle(
      fontFamily: 'SpaceMono',
      fontWeight: FontWeight.w700,
      fontSize: 57,
      letterSpacing: -0.25,
      color: _colorScheme.onSurface,
    ),
    displayMedium: TextStyle(
      fontFamily: 'SpaceMono',
      fontWeight: FontWeight.w700,
      fontSize: 45,
      color: _colorScheme.onSurface,
    ),
    headlineLarge: TextStyle(
      fontFamily: 'SpaceMono',
      fontWeight: FontWeight.w700,
      fontSize: 32,
      color: _colorScheme.onSurface,
    ),
    headlineMedium: TextStyle(
      fontFamily: 'SpaceMono',
      fontWeight: FontWeight.w700,
      fontSize: 28,
      color: _colorScheme.onSurface,
    ),
    headlineSmall: TextStyle(
      fontFamily: 'SpaceMono',
      fontWeight: FontWeight.w700,
      fontSize: 24,
      color: _colorScheme.onSurface,
    ),
    titleLarge: TextStyle(
      fontFamily: 'SpaceMono',
      fontWeight: FontWeight.w700,
      fontSize: 18,
      color: _colorScheme.onSurface,
    ),
    titleMedium: TextStyle(
      fontFamily: 'SpaceMono',
      fontWeight: FontWeight.w700,
      fontSize: 16,
      letterSpacing: 0.15,
      color: _colorScheme.onSurface,
    ),
    titleSmall: TextStyle(
      fontFamily: 'SpaceMono',
      fontWeight: FontWeight.w700,
      fontSize: 14,
      letterSpacing: 0.1,
      color: _colorScheme.onSurface,
    ),
    labelLarge: TextStyle(
      fontFamily: 'SpaceMono',
      fontWeight: FontWeight.w700,
      fontSize: 14,
      letterSpacing: 0.1,
      color: _colorScheme.onSurface,
    ),
    labelMedium: TextStyle(
      fontFamily: 'SpaceMono',
      fontWeight: FontWeight.w700,
      fontSize: 12,
      letterSpacing: 0.5,
      color: _colorScheme.onSurface,
    ),
    labelSmall: TextStyle(
      fontFamily: 'SpaceMono',
      fontWeight: FontWeight.w700,
      fontSize: 11,
      letterSpacing: 0.5,
      color: _colorScheme.onSurface,
    ),
    bodyLarge: TextStyle(
      fontFamily: 'SpaceMono',
      fontWeight: FontWeight.w500,
      fontSize: 16,
      letterSpacing: 0.5,
      color: _colorScheme.onSurface,
    ),
    bodyMedium: TextStyle(
      fontFamily: 'SpaceMono',
      fontWeight: FontWeight.w500,
      fontSize: 14,
      letterSpacing: 0.25,
      color: _colorScheme.onSurface,
    ),
    bodySmall: TextStyle(
      fontFamily: 'SpaceMono',
      fontWeight: FontWeight.w500,
      fontSize: 12,
      letterSpacing: 0.4,
      color: _colorScheme.onSurface,
    ),
  );

  static final ListTileThemeData _listTileTheme = ListTileThemeData(
    titleTextStyle: _textTheme.titleMedium!.copyWith(color: _colorScheme.onSurface),
    subtitleTextStyle: _textTheme.bodyMedium!.copyWith(color: _colorScheme.onSurfaceVariant),
    contentPadding: const EdgeInsets.only(left: 16, right: 24),
    titleAlignment: ListTileTitleAlignment.center,
  );

  static final DividerThemeData _dividerTheme = DividerThemeData(
    color: _colorScheme.outlineVariant,
    space: 1,
    thickness: 1,
    indent: 16,
    endIndent: 16,
  );

  static final BottomNavigationBarThemeData _bottomNavTheme = BottomNavigationBarThemeData(
    selectedItemColor: _colorScheme.primary,
    unselectedItemColor: _colorScheme.onSurfaceVariant,
    backgroundColor: _colorScheme.surface,
    elevation: 0,
  );

  static final ProgressIndicatorThemeData _progressIndicatorTheme = ProgressIndicatorThemeData(
    color: _colorScheme.primary,
    linearMinHeight: 12,
    linearTrackColor: _colorScheme.onSurfaceVariant,
    circularTrackColor: _colorScheme.onSurfaceVariant,
  );

  static final InputDecorationTheme _inputDecorationTheme = InputDecorationTheme(
    focusedBorder: OutlineInputBorder(
      borderRadius: const BorderRadius.all(Radius.circular(12.0)),
      borderSide: BorderSide(color: _colorScheme.primary),
    ),
    border: OutlineInputBorder(
      borderRadius: const BorderRadius.all(Radius.circular(12.0)),
      borderSide: BorderSide(color: _colorScheme.outline),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: const BorderRadius.all(Radius.circular(12.0)),
      borderSide: BorderSide(color: _colorScheme.error),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: const BorderRadius.all(Radius.circular(12.0)),
      borderSide: BorderSide(color: _colorScheme.error),
    ),
  );

  static final SwitchThemeData _switchTheme = SwitchThemeData(
    thumbColor: WidgetStateProperty.resolveWith((Set<WidgetState> states) {
      if (states.contains(WidgetState.selected)) return _colorScheme.onPrimary;
      if (states.contains(WidgetState.disabled)) return _colorScheme.outline;
      return null;
    }),
  );

  static final AppBarTheme _appBarTheme = AppBarTheme(
    elevation: 0.0,
    titleSpacing: 24,
    toolbarHeight: 64.0,
    centerTitle: true,
    surfaceTintColor: Colors.transparent,
    systemOverlayStyle: SystemUiOverlayStyle.light,
    backgroundColor: _colorScheme.surface,
    titleTextStyle: _textTheme.titleSmall,
  );

  static final OutlinedButtonThemeData _outlinedButtonTheme = OutlinedButtonThemeData(
    style: ButtonStyle(
      padding: WidgetStateProperty.all(const EdgeInsets.symmetric(vertical: 10, horizontal: 24)),
      side: WidgetStateProperty.all(BorderSide(width: 1, color: _colorScheme.outline)),
      shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0))),
      foregroundColor: WidgetStateProperty.resolveWith((Set<WidgetState> states) {
        if (states.contains(WidgetState.disabled)) return _colorScheme.outline;
        return _colorScheme.primary;
      }),
      textStyle: WidgetStateProperty.all(_textTheme.titleSmall),
      maximumSize: WidgetStateProperty.all(const Size.fromHeight(40.0)),
      minimumSize: WidgetStateProperty.all(const Size.fromHeight(40.0)),
      elevation: WidgetStateProperty.all(0),
      backgroundColor: WidgetStateProperty.all(Colors.transparent),
    ),
  );

  static final FilledButtonThemeData _filledButtonTheme = FilledButtonThemeData(
    style: ButtonStyle(
      padding: WidgetStateProperty.all(const EdgeInsets.symmetric(vertical: 10, horizontal: 24)),
      shape: WidgetStateProperty.all(RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0))),
      foregroundColor: WidgetStateProperty.resolveWith((Set<WidgetState> states) {
        if (states.contains(WidgetState.disabled)) return _colorScheme.onSurface.withValues(alpha: 0.38);
        return _colorScheme.onPrimary;
      }),
      backgroundColor: WidgetStateProperty.resolveWith((Set<WidgetState> states) {
        if (states.contains(WidgetState.disabled)) return _colorScheme.onSurface.withValues(alpha: 0.12);
        return _colorScheme.primary;
      }),
      textStyle: WidgetStateProperty.all(_textTheme.labelLarge),
      maximumSize: WidgetStateProperty.all(const Size.fromHeight(40.0)),
      minimumSize: WidgetStateProperty.all(const Size.fromHeight(40.0)),
    ),
  );

  static final TextButtonThemeData _textButtonTheme = TextButtonThemeData(
    style: ButtonStyle(
      padding: WidgetStateProperty.all(const EdgeInsets.symmetric(vertical: 10, horizontal: 24)),
      maximumSize: WidgetStateProperty.all(const Size.fromHeight(40.0)),
      minimumSize: WidgetStateProperty.all(const Size.fromHeight(40.0)),
    ),
  );

  static final SnackBarThemeData _snackBarTheme = SnackBarThemeData(
    backgroundColor: _colorScheme.inverseSurface,
    contentTextStyle: _textTheme.bodyMedium?.copyWith(color: _colorScheme.onInverseSurface),
    actionTextColor: _colorScheme.onInverseSurface,
    closeIconColor: _colorScheme.onInverseSurface,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(4))),
  );

  static final ActionIconThemeData _actionIconTheme = ActionIconThemeData(
    backButtonIconBuilder: (_) => const Icon(Icons.arrow_back_rounded),
    closeButtonIconBuilder: (_) => const Icon(Icons.close_rounded),
  );

  static final SegmentedButtonThemeData _segmentedButtonTheme = SegmentedButtonThemeData(
    style: ButtonStyle(
      padding: WidgetStateProperty.all(const EdgeInsets.symmetric(vertical: 6, horizontal: 20)),
      foregroundColor: WidgetStateProperty.resolveWith((Set<WidgetState> states) {
        if (states.contains(WidgetState.selected)) return _colorScheme.onPrimaryContainer;
        return _colorScheme.onSurface;
      }),
      backgroundColor: WidgetStateProperty.resolveWith((Set<WidgetState> states) {
        if (states.contains(WidgetState.selected)) return _colorScheme.primaryContainer;
        return _colorScheme.surfaceContainer;
      }),
      textStyle: WidgetStateProperty.all(_textTheme.labelLarge),
      elevation: WidgetStateProperty.all(0),
    ),
    selectedIcon: null,
  );
}
