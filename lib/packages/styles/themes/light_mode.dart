part of '../theme_provider.dart';

ThemeData get lightTheme => _LightThemeHelper.theme;

class _LightThemeHelper {
  static ThemeData theme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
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
    brightness: Brightness.light,
    primary: LfColorsLightMode.primaryColor,
    onPrimary: LfColorsLightMode.onPrimaryColor,
    primaryContainer: LfColorsLightMode.primaryContainerColor,
    onPrimaryContainer: LfColorsLightMode.onPrimaryContainerColor,
    primaryFixed: LfColorsLightMode.primaryFixedColor,
    primaryFixedDim: LfColorsLightMode.primaryFixedDimColor,
    onPrimaryFixed: LfColorsLightMode.onPrimaryFixedColor,
    onPrimaryFixedVariant: LfColorsLightMode.onPrimaryFixedVariantColor,
    secondary: LfColorsLightMode.secondaryColor,
    onSecondary: LfColorsLightMode.onSecondaryColor,
    secondaryContainer: LfColorsLightMode.secondaryContainerColor,
    onSecondaryContainer: LfColorsLightMode.onSecondaryContainerColor,
    secondaryFixed: LfColorsLightMode.secondaryFixedColor,
    secondaryFixedDim: LfColorsLightMode.secondaryFixedDimColor,
    onSecondaryFixed: LfColorsLightMode.onSecondaryFixedColor,
    onSecondaryFixedVariant: LfColorsLightMode.onSecondaryFixedVariantColor,
    tertiary: LfColorsLightMode.tertiaryColor,
    onTertiary: LfColorsLightMode.onTertiaryColor,
    tertiaryContainer: LfColorsLightMode.tertiaryContainerColor,
    onTertiaryContainer: LfColorsLightMode.onTertiaryContainerColor,
    tertiaryFixed: LfColorsLightMode.tertiaryFixedColor,
    tertiaryFixedDim: LfColorsLightMode.tertiaryFixedDimColor,
    onTertiaryFixed: LfColorsLightMode.onTertiaryFixedColor,
    onTertiaryFixedVariant: LfColorsLightMode.onTertiaryFixedVariantColor,
    error: LfColorsLightMode.errorColor,
    onError: LfColorsLightMode.onErrorColor,
    errorContainer: LfColorsLightMode.errorContainerColor,
    onErrorContainer: LfColorsLightMode.onErrorContainerColor,
    surfaceDim: LfColorsLightMode.surfaceDimColor,
    surface: LfColorsLightMode.surfaceColor,
    surfaceBright: LfColorsLightMode.surfaceBrightColor,
    surfaceContainerLowest: LfColorsLightMode.surfaceContainerLowestColor,
    surfaceContainerLow: LfColorsLightMode.surfaceContainerLowColor,
    surfaceContainer: LfColorsLightMode.surfaceContainerColor,
    surfaceContainerHigh: LfColorsLightMode.surfaceContainerHighColor,
    surfaceContainerHighest: LfColorsLightMode.surfaceContainerHighestColor,
    surfaceTint: LfColorsLightMode.surfaceTint,
    onSurface: LfColorsLightMode.onSurfaceColor,
    onSurfaceVariant: LfColorsLightMode.onSurfaceVariantColor,
    outline: LfColorsLightMode.outlineColor,
    outlineVariant: LfColorsLightMode.outlineVariantColor,
    inverseSurface: LfColorsLightMode.inverseSurfaceColor,
    onInverseSurface: LfColorsLightMode.inverseOnSurfaceColor,
    inversePrimary: LfColorsLightMode.inversePrimaryColor,
    shadow: LfColorsLightMode.shadowColor,
    scrim: LfColorsLightMode.scrimColor,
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
    systemOverlayStyle: SystemUiOverlayStyle.dark,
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
