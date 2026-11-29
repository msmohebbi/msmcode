// Conditional import: real DOM access on web, no-op elsewhere.
export 'seo_stub.dart' if (dart.library.js_interop) 'seo_web.dart';
