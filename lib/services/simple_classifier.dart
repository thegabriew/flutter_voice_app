import 'dart:math';
import '../models/training_sample.dart';
import '../models/classification_result.dart';
import '../models/command_label.dart';

class SimpleClassifier {
  static ClassificationResult? classify(
    List<double> feats,
    List<TrainingSample> samples,
    double threshold,
  ) {
    if (samples.isEmpty) return null;
    
    final Map<CommandLabel, List<List<double>>> grouped = {};
    for (final s in samples) {
      grouped.putIfAbsent(s.label, () => []).add(s.features);
    }
    
    CommandLabel? bestLabel;
    double bestScore = -1;
    
    grouped.forEach((label, vecs) {
      final mean = _meanVector(vecs);
      final score = _cosine(feats, mean);
      if (score > bestScore) {
        bestScore = score;
        bestLabel = label;
      }
    });
    
    if (bestLabel != null && bestScore >= threshold) {
      return ClassificationResult(bestLabel!, bestScore);
    }
    return null;
  }

  static List<double> _meanVector(List<List<double>> vecs) {
    final len = vecs.first.length;
    final acc = List<double>.filled(len, 0);
    for (final v in vecs) {
      for (int i = 0; i < len; i++) {
        acc[i] += v[i];
      }
    }
    return acc.map((e) => e / vecs.length).toList();
  }

  static double _cosine(List<double> a, List<double> b) {
    double dot = 0, na = 0, nb = 0;
    for (int i = 0; i < a.length && i < b.length; i++) {
      dot += a[i] * b[i];
      na += a[i] * a[i];
      nb += b[i] * b[i];
    }
    final denom = (na == 0 || nb == 0) ? 1e-6 : (sqrt(na) * sqrt(nb));
    return dot / denom;
  }
}
