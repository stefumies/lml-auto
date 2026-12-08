import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AnalyticsService {
  static FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  static FirebaseAnalyticsObserver observer = FirebaseAnalyticsObserver(analytics: analytics);
  static AnalyticsService shared = AnalyticsService();

  track(String event, Map<String, Object?>? properties) {
    final cleanProperties = <String, Object>{};
    if (properties != null) {
      for (final entry in properties.entries) {
        if (entry.value != null) {
          cleanProperties[entry.key] = entry.value!;
        }
      }
    }
    analytics.logEvent(name: event, parameters: cleanProperties);  
  }
  

  setUserId() {
    analytics.setUserId(id: FirebaseAuth.instance.currentUser?.uid);
  }
}
