# 0013. Tutorial animado dibujado con SwiftUI

- **Estado:** Aceptada
- **Fecha:** 2026-11-29

## Contexto

En el auto no se entendían las instrucciones: qué es el "umbral" (ahora,
pisadera), dónde están los pilares A y B, qué es el "cojín" o qué significan
la bola y la barra de la guía. Las ayudas con un dibujo fijo mejoraron los
textos, pero un dibujo quieto no muestra el gesto: apuntar, marcar, mover la
palanca hasta que coincida.

Se tomó como referencia visual el estilo de las apps de ejercicio: fondo
oscuro, siluetas translúcidas tipo "rayos X" y lo importante en neón con una
etiqueta grande.

## Decisión

1. Un **tutorial animado** de seis escenas (`TutorialStep`): la pisadera, el
   punto 1 (pilar B), el punto 2 (pilar A), la base del asiento, el ángulo del
   respaldo y cómo guía la app. Cada escena tiene un titular con la palabra
   clave en su color, un texto corto, un dibujo animado y una etiqueta de neón.
2. **Todo se dibuja con SwiftUI** (formas, trazos, sombras de color), sin
   vídeos ni imágenes: pesa poco, se ve nítido en cualquier tamaño y se
   mantiene en el mismo código. El diseño es propio, inspirado en ese estilo.
3. La animación es una **función del tiempo** (`TimelineView`): cada escena
   calcula un avance de 0 a 1 y dibuja según él. Así se reinicia al volver a
   una escena, se repite con una pausa al final y se prueba con números
   (`TutorialScene.progress`).
4. Los colores son los de la realidad aumentada: azul para la referencia,
   naranja para la base, rosa para el respaldo y verde para "en su sitio".
5. **Cuándo se ve:** se abre solo la primera vez que se crea una posición
   (`TutorialPreferences`, en `UserDefaults`), desde **Cómo funciona** en la
   lista y desde los botones **¿Qué es la pisadera?** y **¿Dónde apunto?**,
   que abren la escena que toca. Reemplaza a las hojas de ayuda con dibujo
   fijo.
6. **Accesibilidad:** con *Reducir movimiento*, cada escena se muestra quieta
   y completa. Los dibujos se ocultan a VoiceOver; el titular, el texto y la
   etiqueta se leen.

## Alternativas consideradas

- **Vídeo o GIF:** más fácil de diseñar fuera, pero pesa, se ve borroso al
  escalar, no respeta *Reducir movimiento* y no se puede cambiar sin rehacerlo.
- **Lottie u otra librería de animación:** añade una dependencia y un formato
  que hay que editar con herramientas externas.
- **Dejar las ayudas con dibujo fijo:** explican el sitio, pero no el gesto.
- **Tutorial en realidad aumentada sobre el auto real:** el más claro, pero
  exige reconocer la puerta y el asiento automáticamente, que es justo lo que
  se evita marcando puntos ([ADR 0007](0007-guia-ar-del-asiento.md)).

## Consecuencias

- Las instrucciones se entienden sin leer mucho.
- Los dibujos son esquemáticos: no se parecen a un auto concreto.
- La lógica de avance y la preferencia tienen pruebas unitarias; el aspecto de
  la animación solo se revisa en el iPhone. Las pruebas de interfaz recorren
  las escenas y comprueban que se abre sola solo la primera vez
  (`-firstLaunch`).
