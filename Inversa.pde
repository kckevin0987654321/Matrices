float[][] calcularInversa(float[][] M) {
  float[][] I = new float[N][N];
  float[][] temp = new float[N][N];
  for (int i = 0; i < N; i++) {
    I[i][i] = 1;
    for (int j = 0; j < N; j++) temp[i][j] = M[i][j];
  }
  for (int i = 0; i < N; i++) {
    float p = temp[i][i];
    if (abs(p) < 1e-6) return null; //Validación no invertible 
    for (int j = 0; j < N; j++) {
      temp[i][j] /= p; 
      I[i][j] /= p;
    }
    for (int k = 0; k < N; k++) {
      if (k != i) {
        float f = temp[k][i];
        for (int j = 0; j < N; j++) {
          temp[k][j] -= f * temp[i][j];
          I[k][j] -= f * I[i][j]; //Método Gauss-Jordan
        }
      }
    }
  }
  return I;
}
