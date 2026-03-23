# Cálculo por Elementos Finitos - Trabajo Práctico 1

## Descripción
Este repositorio contiene la implementación en MATLAB de diversos métodos numéricos fundamentales para el análisis, la interpolación y la resolución de ecuaciones diferenciales ordinarias (EDOs), desarrollados como parte del Trabajo Práctico 1 de la asignatura **Cálculo por Elementos Finitos**. 

El objetivo principal de esta colección de scripts es sentar las bases matemáticas y algorítmicas esenciales para el desarrollo posterior del Método de los Elementos Finitos (MEF). Las implementaciones demuestran una sólida comprensión del cálculo numérico, resolución de sistemas dinámicos y la discretización de problemas continuos.

## Estructura y Contenido del Repositorio

El código está dividido en tres áreas fundamentales del cálculo numérico avanzado:

### 1. Integración Numérica
La evaluación analítica de integrales en el MEF suele ser intratable algebraicamente. Por esto, la implementación computacional de la matriz de rigidez y el vector de fuerzas requiere de integradores numéricos precisos. Se incluyen:
- **Cuadratura de Gauss-Legendre (1D y 2D):** `cuad_gauss_1D.m`, `cuad_gauss_2D.m`, `cuadgauss.m`. Implementación de la integración numérica óptima mediante la evaluación de la función en puntos de Gauss ajustados por sus respectivos pesos ortogonales. Alcanza la exactitud máxima para polinomios de grado \(2n-1\) con \(n\) puntos.
- **Regla de Simpson:** `simpson.m`, `simpsons2.m`. Aproximación integral que minimiza el error asumiendo arcos parabólicos subyacentes.
- **Regla del Trapecio:** `trapecios.m`, `trapecios2.m`. Integración numérica mediante aproximación seccionalmente lineal.

### 2. Resolución de Ecuaciones Diferenciales Ordinarias (EDO)
El análisis transitorio de estructuras o campos escalares requiere esquemas de paso precisos para Problemas de Valor Inicial (PVI).
- **Método de Runge-Kutta de 4to Orden (RK4):** `metodo_runge_kutta_4.m`. Algoritmo clásico, con error de truncamiento local del orden de \(O(h^4)\). 
- **Método de Euler Explícito:** `metodo_euler.m`. Método de aproximación en diferencias finitas de primer orden.
- **Método de Euler para EDOs de 2do Orden:** `metodo_euler_ecord2.m`. Extensión algorítmica requerida para ecuaciones diferenciales dinámicas estacionarias, lograda mediante la inteligente reducción analítica de un sistema de 2do orden a un sistema acoplado de EDOs de primer orden.

### 3. Interpolación y Teoría de Aproximación
- **Interpolador polinómico:** `interpolador.m`. Algoritmo fundamental para la conformación matemática de las funciones de forma (*shape functions*), piezas indispensables para la discretización de dominios requerida en la definición de Mallas de los Elementos Finitos.

### Otros recursos
- `intef.m`, `g.m`: Funciones auxiliares genéricas para evaluación funcional en los integradores.
- `F.mat`: Archivo contenedor de matrices multidimensionales de prueba para evaluación escalar y serialización del entorno de ejecución.

## Conocimientos Matemáticos y Competencias Demostradas
La redacción analítica de este tipo de librerías desde los primeros principios comprueba el manejo firme de:
- **Análisis Numérico y de Error:** Comprensión profunda del error de truncamiento, criterios de estabilidad temporal (condición Courant-Friedrichs-Lewy u homólogas implícitas) y convergencia funcional de sucesiones de aproximaciones.
- **Ecuaciones Diferenciales Acopladas:** Dominio del formalismo matemático para descender la dimensionalidad de espacios vectoriales en resolución de dinámicas estructurales.
- **Álgebra Lineal Computacional:** Capacidad de esquematizar y evaluar operaciones de grado tensorial sobre el software, priorizando la vectorización sobre la iteración cíclica para lograr mayor eficiencia de máquina.
- **Transformación de Coordenadas:** Aplicación de mapeos paramétricos desde dominios genéricos hacia dominios de isoperimetría de referencia \([-1, 1]\), exigidos por las Cuadraturas Gaussianas.

## Entorno de Ejecución
Este código fue escrito rigurosamente para **MATLAB** (completamente portabilizable a GNU Octave). 
Cada función está internamente documentada admitiendo por argumentos estándar `(a, b, y0, N)`, en caso de ODEs, o análogos. 

---
*Este framework matemático conforma los pilares requeridos en el desarrollo posterior de solucionadores de ingeniería complejos basados en matrices elementales, ya sea para campo térmico, electrostático o modelos físicos elastoplásticos regidos por las leyes de comportamiento continuo.*
