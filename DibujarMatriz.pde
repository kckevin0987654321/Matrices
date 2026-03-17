void dibujarMatriz(float[][] M, float x, float y, String titulo) {
  text(titulo, x, y - 20);
  for (int i = 0; i < N; i++) {
    for (int j = 0; j < N; j++) {
      text(nf(M[i][j], 0, 1), x + (j * 55), y + (i * 30));
    }
  }
}
