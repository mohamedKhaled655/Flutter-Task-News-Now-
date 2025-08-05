

class AppConstants {
  static const String baseUrl = "https://newsapi.org/v2/";
  static const String apikey = "8d93596ade814720822aee95b3071743"; 


  static String formatDate(String dateTime) {
    try {
      final date = DateTime.parse(dateTime);
      return "${date.month}/${date.day}/${date.year}";
    } catch (_) {
      return dateTime;
    }
  }
}