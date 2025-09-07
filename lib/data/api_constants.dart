class ApiConstants {
  static const String baseURL = 'http://40.113.171.107:57001';
  static const String clientApi = 'http://88.208.197.30:65002';
  static const String dailyMatchPickUrl = 'http://40.113.171.107:55016';
  static const String authenticationUrl = 'http://40.113.171.107:55004';
  static const String onBoardingUrl = 'http://40.113.171.107:55002';
  static const String userProfileUrl = 'http://40.113.171.107:56115';

  // Subscription Keys
  static const String subscriptionkey = 'f175b60f0df541faaddd9371997cf5d8';
  static const String cricketSubscriptionKeyUs =
      '2e594f9c3a674715b27af86607ab22bb';
  static const String basketballSubscriptionKeyUs =
      '21079e4a61554166a7066dac82b83165';
  static const String americanFootballSubscriptionKeyUs =
      'b1e29f2df9dc4f1a81b4653bcc54cef2';
  static const String footballSubscriptionKeyUs =
      'f175b60f0df541faaddd9371997cf5d8';
  static const String iceHockeySubscriptionKeyUs =
      'a37a2a45c06d49498957fe35d66e6ca5';
  static const String baseballSubscriptionKeyUs =
      '30f95f82e4b54979a60d73afe13e0532';
  static const String dailyMatchPickKey = 'f175b60f0df541faaddd9371997cf5d8';

  // Sport-specific configurations
  static const Map<String, SportConfig> sportConfigs = {
    'CR': SportConfig(
      baseUrl: dailyMatchPickUrl,
      subscriptionKey: cricketSubscriptionKeyUs,
    ),
    'BB': SportConfig(
      baseUrl: dailyMatchPickUrl,
      subscriptionKey: basketballSubscriptionKeyUs,
    ),
    'AF': SportConfig(
      baseUrl: dailyMatchPickUrl,
      subscriptionKey: americanFootballSubscriptionKeyUs,
    ),
    'FB': SportConfig(
      baseUrl: dailyMatchPickUrl,
      subscriptionKey: footballSubscriptionKeyUs,
    ),
    'HK': SportConfig(
      baseUrl: dailyMatchPickUrl,
      subscriptionKey: iceHockeySubscriptionKeyUs,
    ),
    'BL': SportConfig(
      baseUrl: dailyMatchPickUrl,
      subscriptionKey: baseballSubscriptionKeyUs,
    ),
  };
}

class SportConfig {
  final String baseUrl;
  final String subscriptionKey;

  const SportConfig({
    required this.baseUrl,
    required this.subscriptionKey,
  });
}
