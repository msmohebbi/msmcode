/// Single place to edit your personal data. Everything else reads from here.
class Site {
  Site._();

  /// Also replace it in web/index.html, web/robots.txt and web/sitemap.xml.
  static const url = 'https://msmcode.ir';

  static const name = 'Mohammad Saeid Mohebbi';
  static const initials = 'M';
  static const email = 'msmohebbi76@gmail.com';
  static const phone = '+98 913 503 4803';
  static const phoneUri = 'tel:+989135034803';
  static const linkedin = 'https://www.linkedin.com/in/msmohebbi';
  static const github = 'https://github.com/msmohebbi';

  /// Put the PDF in web/cv/ so it is served at /cv/... and can be indexed.
  static const cvPath = '/cv/Mohammad_Saeid_Mohebbi_CV.pdf';

  /// Portrait shown in the hero (declared in pubspec.yaml).
  static const portraitAsset = 'assets/images/msmicon.jpg';

  /// Add REAL recommendations here and a testimonials block appears
  /// automatically. Leave empty to hide it (never fake these).
  static const testimonials = <Testimonial>[];
}

class Testimonial {
  const Testimonial(
      {required this.quote, required this.author, required this.role});
  final String quote;
  final String author;
  final String role;
}
