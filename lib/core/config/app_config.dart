import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  final String appName;
  final String baseUrl;
  final String? webClientId;
  final String facebookUrl;
  final String instagramUrl;
  final String linkedinUrl;
  final String eventsTicketUrl;
  final String webGgdIcaUrl;
  final String joinComunityUrl;
  final String joinPatrocinadorUrl;

  AppConfig({
    required this.appName,
    required this.baseUrl,
    this.webClientId,
    required this.facebookUrl,
    required this.instagramUrl,
    required this.linkedinUrl,
    required this.eventsTicketUrl,
    required this.webGgdIcaUrl,
    required this.joinComunityUrl,
    required this.joinPatrocinadorUrl,
  });

  static late AppConfig instance;

  static void initialize() {
    instance = AppConfig(
      appName: dotenv.env['APP_NAME'] ?? 'GDG ICA',
      baseUrl: dotenv.env['API_URL_BACKEND'] ?? '',
      webClientId: dotenv.env['GCP_API_KEY'],
      facebookUrl: 'https://www.facebook.com/gdgica',
      instagramUrl: 'https://www.instagram.com/gdgica/',
      linkedinUrl: 'https://www.linkedin.com/company/gdg-ica/',
      eventsTicketUrl:
          'https://gdg.community.dev/events/details/google-gdg-ica-presents-devfest-ica-2025/',
      webGgdIcaUrl: 'https://gdgxica.github.io/',
      joinComunityUrl: '',
      joinPatrocinadorUrl: ''
    );
  }
}
