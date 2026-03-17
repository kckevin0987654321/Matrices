//LOGICA MATEMATICA 

void llenarMatriz(float[][] M, String modo) {
  float contador = 1;
  for (int i = 0; i < N; i++) {
    for (int j = 0; j < N; j++) {
      M[i][j] = modo.equals("aleatorio") ? random(1, 9) : contador++; 
    }
  }
}
