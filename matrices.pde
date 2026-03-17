/**
 * Programación 1
 * Matrices y arreglos 
 * Nombres: Kevyn Castro, Juan Jose Martinez
 * Curso: 203
 */

// 4.1 Estructuras Globales
int N = 3; 
float[][] A = new float[N][N];
float[][] B = new float[N][N];
float[][] C, T, Inv;
float[] v1 = new float[N];
float[] v2 = new float[N];
float[] r_vec;
float s_punto;

void setup() {
  size(900, 700); 
  
  //Carga de valores
  llenarMatriz(A, "aleatorio"); 
  llenarMatriz(B, "aleatorio"); 
  llenarVector(v1);
  llenarVector(v2);

  // Ejecución de cálculos matriciales y vectoriales
  C = multiplicarMatrices(A, B);
  T = calcularTranspuesta(A);
  Inv = calcularInversa(A);
  r_vec = productoMatrizVector(A, v1);
  s_punto = productoPunto(v1, v2);
}

void draw() {
  background(240);
  fill(0);
  textSize(14);
  
  //Mostrar resultados en la pantalla
  dibujarMatriz(A, 50, 80, "Matriz A");
  dibujarMatriz(B, 300, 80, "Matriz B");
  dibujarMatriz(C, 550, 80, "Prod. C = A * B");
  
  dibujarVector(v1, 50, 300, "Vector v1");
  dibujarVector(v2, 200, 300, "Vector v2");
  dibujarVector(r_vec, 350, 300, "A * v1 (Columna)");
  
  text("Prod. Punto v1·v2: " + nf(s_punto, 0, 2), 600, 300);
  
  dibujarMatriz(T, 50, 480, "Transpuesta A^T");
  
  if (Inv != null) {
    dibujarMatriz(Inv, 350, 480, "Inversa A^-1 (Gauss-Jordan)");
  } else {
    fill(200, 0, 0);
    text("A no es invertible", 350, 480);
    fill(0);
  }
}
