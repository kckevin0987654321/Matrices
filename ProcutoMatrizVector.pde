float[] productoMatrizVector(float[][] M, float[] v) {
  float[] r = new float[N];
  for (int i = 0; i < N; i++) {
    for (int j = 0; j < N; j++) r[i] += M[i][j] * v[j];
  }
  return r;
}
