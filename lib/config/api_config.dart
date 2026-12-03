class ApiConfig {
  static const String baseUrl = 'http://127.0.0.1:8000/api';

  // Otomatis mengambil base domain tanpa '/api' untuk folder storage
  static String get storageUrl => baseUrl.replaceAll('/api', '/storage');
}
