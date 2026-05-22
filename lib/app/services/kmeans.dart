import 'dart:math';

class KMeans {
  final int k;
  final int maxIter;
  final double tol; // tolerance for centroid movement
  KMeans({required this.k, this.maxIter = 100, this.tol = 1e-4});

  // expects data: list of feature vectors (list<double>)
  List<int> fit(List<List<double>> data) {
    if (data.isEmpty) return [];
    final rnd = Random();
    final dim = data[0].length;
    // initialize centroids randomly from data
    List<List<double>> centroids = List.generate(k, (_) => List.filled(dim, 0));
    final perm = List<int>.generate(data.length, (i) => i)..shuffle(rnd);
    for (var i = 0; i < k; i++) centroids[i] = List.from(data[perm[i % data.length]]);

    List<int> labels = List.filled(data.length, 0);
    for (int iter = 0; iter < maxIter; iter++) {
      bool changed = false;
      // assign
      for (int i = 0; i < data.length; i++) {
        final distances = centroids.map((c) => _euclidean(c, data[i])).toList();
        final minIdx = distances.indexOf(distances.reduce(min));
        if (labels[i] != minIdx) {
          labels[i] = minIdx;
          changed = true;
        }
      }
      // update centroids
      List<List<double>> newCentroids = List.generate(k, (_) => List.filled(dim, 0));
      List<int> counts = List.filled(k, 0);
      for (int i = 0; i < data.length; i++) {
        final lab = labels[i];
        counts[lab]++;
        for (int d = 0; d < dim; d++) newCentroids[lab][d] += data[i][d];
      }
      for (int c = 0; c < k; c++) {
        if (counts[c] == 0) {
          // reinit centroid to a random data point
          newCentroids[c] = List.from(data[rnd.nextInt(data.length)]);
          continue;
        }
        for (int d = 0; d < dim; d++) newCentroids[c][d] /= counts[c];
      }
      // check movement
      double maxMove = 0;
      for (int c = 0; c < k; c++) {
        maxMove = max(maxMove, _euclidean(centroids[c], newCentroids[c]));
      }
      centroids = newCentroids;
      if (!changed || maxMove < tol) break;
    }
    return labels;
  }

  double _euclidean(List<double> a, List<double> b) {
    double s = 0;
    for (int i = 0; i < a.length; i++) s += (a[i] - b[i]) * (a[i] - b[i]);
    return sqrt(s);
  }
}
