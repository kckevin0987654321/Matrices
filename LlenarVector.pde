void llenarVector(float[] v) {
  for (int i = 0; i < N; i++) v[i] = random(1, 9);
}

float[][] multiplicarMatrices(float[][] m1, float[][] m2) {
  float[][] res = new float[N][N];
  for (int i = 0; i < N; i++) {
    for (int j = 0; j < N; j++) {
      for (int k = 0; k < N; k++) res[i][j] += m1[i][k] * m2[k][j]; //
    }
  }
  return res;
}
