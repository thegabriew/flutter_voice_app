import 'dart:io';

class AudioFeatureExtractor {
  static Future<List<double>> extract(String path) async {
    import 'dart:math';
    final rnd = Random();
    return List.generate(40, (_) => rnd.nextDouble());
  }
}
