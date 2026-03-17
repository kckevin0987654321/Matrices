void dibujarVector(float[] v, float x, float y, String titulo) {
  text(titulo, x, y - 20);
  for (int i = 0; i < N; i++) {
    text(nf(v[i], 0, 1), x, y + (i * 30));
  }
}
