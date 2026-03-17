float[][] calcularTranspuesta(float[][] M) {
  float[][] res = new float[N][N];
  for (int i = 0; i < N; i++) {
    for (int j = 0; j < N; j++) res[j][i] = M[i][j];
  }
  return res;
}
