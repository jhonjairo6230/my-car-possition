# Uso en el auto

## 1. Guardar tu posición (una vez)

> La primera vez que pulses **+** se abre un **tutorial animado** que enseña
> todo esto en 20 segundos. Puedes volver a verlo desde **Cómo funciona** en
> la lista, o desde **¿Qué es la pisadera?** y **¿Dónde apunto?** mientras
> marcas.

1. Deja todo a tu gusto: asiento, respaldo, volante y espejos.
2. Abre la app → **+**. Se abre la **cámara trasera**. Mueve el móvil
   despacio unos segundos hasta que deje de pedirlo: ARKit está reconociendo
   el auto.
3. Con la puerta del conductor abierta, marca estos puntos con la **mira**
   del centro (cuando la mira se pone verde, pulsa **Marcar**). En la app, el
   botón **¿Qué es la pisadera?** lo explica con un dibujo.

La **pisadera** es la parte de abajo del marco de la puerta: la franja que
pisas o sobre la que pasas el pie al subir (también se le dice estribo o
umbral). El **pilar B** es el poste entre tu puerta y la de atrás; el
**pilar A**, el del lado de las bisagras, hacia el parabrisas.

```text
 pilar A (bisagras, parabrisas)          pilar B (entre tu puerta y la de atrás)
      │                                    │
      │        hueco de la puerta          │
      │                                    │
      └──────────────── pisadera ──────────┘
      ● 2. extremo delantero   1. extremo trasero ●
```

| # | Punto | Dónde exactamente |
| - | ----- | ----------------- |
| 1 | Pisadera, extremo trasero | El final de la pisadera junto al pilar B. |
| 2 | Pisadera, extremo delantero | El otro final, junto al pilar A. |
| 3 | Borde delantero de la base del asiento | La orilla de la parte donde te sientas que queda bajo tus rodillas, en el centro. |
| 4 | Respaldo, parte baja | Centro del respaldo, un palmo por encima de la base del asiento. |
| 5 | Respaldo, parte alta | Centro del respaldo, justo debajo del reposacabezas. |

```text
            ● 5. respaldo, parte alta (justo debajo del reposacabezas)
           /
          /   respaldo
         /
        ● 4. respaldo, parte baja (un palmo por encima de la base)
        │
        └──────────────● 3. orilla delantera de la base del asiento
            base del asiento   (bajo tus rodillas, en el centro)
```

En la app, el botón **¿Dónde apunto?** lo explica con un dibujo.

4. Ponle nombre y, en **Notas**, lo que la cámara no mide: *"Volante: 2ª
   muesca. Espejo izquierdo: veo la manija de la puerta abajo a la derecha"*.
5. **Guardar posición.**

> Marca siempre los **mismos** puntos (por ejemplo, un tornillo o el borde
> de la placa de la pisadera). De eso depende la precisión.

## 2. Recuperarla (cada vez que te devuelven el auto)

Abre tu posición → **Ajustar asiento**:

1. **Referencia:** marca otra vez los dos extremos de la pisadera. Aparece en
   verde, sobre el asiento real, el **asiento ideal**: una bola donde debe
   quedar la orilla de la base del asiento y una barra con el ángulo del respaldo.
2. **Base del asiento:** apunta la mira a la orilla delantera de la base del asiento. Se dibuja una
   barra naranja hasta la bola verde y la app dice cuánto mover
   (*"Adelanta el asiento unos 3 cm"*, *"Sube el asiento unos 2 cm"*). Mueve
   la palanca con la mira apuntando al asiento hasta que salga **Asiento en su
   sitio**. → **Siguiente: respaldo**.
3. **Respaldo:** marca la parte baja del respaldo y apunta a la parte alta.
   Se dibujan la barra actual (naranja), la ideal (verde) y **el arco del
   ángulo** entre ambas. Inclina o endereza hasta **Respaldo en su sitio**.
4. **Terminar:** resumen y tus notas (espejos, volante).

```mermaid
flowchart TD
    A[Marcar pisadera: 2 puntos] --> B[Aparece el asiento ideal en verde]
    B --> C{Asiento en su sitio?}
    C -- No --> C1[Mueve adelante/atrás o la altura<br/>apuntando a la base del asiento] --> C
    C -- Sí --> D[Marcar respaldo, parte baja]
    D --> E{Respaldo en su sitio?}
    E -- No --> E1[Inclina o endereza<br/>apuntando a la parte alta] --> E
    E -- Sí --> F[Resumen + notas de espejos y volante]
```

Si el asiento quedó como te gusta pero distinto del guardado, en el resumen
puedes **Guardar este asiento como ideal**.

## 3. Complemento: comprobar con tu cara (cámara frontal)

Útil si también llevas el móvil en un soporte fijo del auto.

- **Calibrar con mi cara** (una vez): con el asiento ya en su sitio, pon el
  móvil en el soporte, pulsa **Calibrar**, manos al volante y mira al frente.
- **Comprobar con mi cara:** con el móvil en el mismo soporte, te dice si tu
  cabeza quedó más adelante, atrás, arriba o abajo que en la calibración. Si
  el soporte cambió de ángulo, te pide recolocarlo primero.

## Consejos

- Buena luz: ARKit necesita ver texturas. De noche, enciende la luz interior.
- Si la alfombrilla tapa la pisadera, apunta a la parte de plástico, no a la
  alfombrilla.
- Si la guía da números raros, pulsa **Reiniciar** y vuelve a marcar la pisadera.
- Con LiDAR (iPhone Pro) la mira es más precisa sobre la tapicería.
- Nunca uses la app manejando: es para ajustar con el auto detenido.
