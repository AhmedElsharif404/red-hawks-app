/// Accepts only in-app return locations without credentials or identity data.
abstract final class ReturnPath {
  static const maxLength = 512;

  static const appRoots = <String>{
    'home',
    'courses',
    'calendar',
    'connect',
    'more',
    'ask',
    'settings',
    'assignments',
    'notifications',
    'syllabus-imports',
  };

  static const onboardingRoots = <String>{
    'welcome',
    'sign-in',
    'create-account',
    'verify-email',
    'reset-password',
    'language',
    'onboarding',
  };

  static const _sensitiveKeys = <String>{
    'code',
    'state',
    'token',
    'access_token',
    'id_token',
    'refresh_token',
    'session_state',
    'client_secret',
    'password',
    'login_hint',
    'email',
  };

  /// Returns a path such as `/courses/42?tab=tasks`, or null when unsafe.
  static String? sanitize(String? raw, {bool allowOnboarding = false}) {
    if (raw == null) return null;
    if (raw.codeUnits.any((unit) => unit < 0x20 || unit == 0x7f)) return null;
    final value = raw.trim();
    if (value.isEmpty || value.length > maxLength) return null;
    if (!value.startsWith('/') || value.startsWith('//')) return null;
    if (value.contains(r'\') || value.contains('#')) return null;

    // Uri.parse resolves dot segments, so inspect the raw, decoded path first.
    for (final segment in value.split('?').first.substring(1).split('/')) {
      final String decoded;
      try {
        decoded = Uri.decodeComponent(segment);
      } on Object {
        return null;
      }
      if (decoded.isEmpty ||
          decoded == '.' ||
          decoded == '..' ||
          decoded.contains('/') ||
          decoded.contains(r'\')) {
        return null;
      }
    }

    final Uri uri;
    try {
      uri = Uri.parse(value);
    } on FormatException {
      return null;
    }
    if (uri.hasScheme || uri.hasAuthority || uri.hasFragment) return null;

    final segments = uri.pathSegments;
    if (segments.isEmpty) return null;
    if (segments.any((s) => s.isEmpty || s == '.' || s == '..')) return null;
    final root = segments.first;
    final allowed =
        appRoots.contains(root) ||
        (allowOnboarding && onboardingRoots.contains(root));
    if (!allowed) return null;

    final keys = uri.queryParametersAll.keys.map((key) => key.toLowerCase());
    if (keys.any(_sensitiveKeys.contains)) return null;

    return uri.hasQuery ? '${uri.path}?${uri.query}' : uri.path;
  }
}
