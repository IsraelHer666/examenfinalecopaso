# Justificación de Diseño y Teoría del Color — EcoPaso

- **Estilo:** Orgánico Minimalista, con amplio espacio en blanco y tarjetas limpias que dirigen la vista hacia el botón de compra.
- **Paleta Análoga Natural (RNF-01):** Verde oliva (`#3D5229`, `#E5ECE0`) y azul cielo suave (`#D4E6E8`) para evocar naturaleza y tranquilidad.
- **Regla 60-30-10 (RNF-02):**
  - **60%** Fondo claro neutro (`--color-bg: #F7F9F7`, `--color-surface: #FFFFFF`).
  - **30%** Superficies y encabezados en verde oliva y azul bruma (`--color-primary`, `--color-secondary`).
  - **10%** Botón CTA *"Comprar ahora"* en terracota cálido (`--color-cta: #B84A27`).
- **Accesibilidad WCAG >= 4.5:1 (RNF-03, RF-02, RF-04):**
  - Botón CTA blanco sobre `#B84A27`: contraste **5.32:1**.
  - Estados acompañados de color, símbolo y texto: `● Disponible`, `▲ Pocas unidades`, `✖ Agotado`.
- **Variables Globales (RNF-04):** Definidas en `:root` dentro de `webapp/css/styles.css`.
