<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String prod = request.getParameter("producto");
    if (prod == null || prod.isEmpty()) prod = "EcoRunner Bambú Pro";
%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Carrito | EcoPaso</title>
  <link rel="stylesheet" href="css/styles.css">
</head>
<body>
  <header>
    <a href="index.jsp" class="logo">🌿 EcoPaso</a>
    <nav>
      <a href="index.jsp">Catálogo</a>
      <a href="detalle.jsp">Producto Estrella</a>
      <a href="carrito.jsp">Carrito (1)</a>
    </nav>
  </header>

  <main>
    <div class="card" style="padding: 2rem; max-width: 650px; margin: 0 auto;">
      <h1>Tu Carrito Sostenible</h1>
      <hr style="margin: 1rem 0; border: 0; border-top: 1px solid var(--color-border);">
      <p><strong>Producto:</strong> <%= prod %></p>
      <p><strong>Talla:</strong> 27 MX | <strong>Cantidad:</strong> 1</p>
      <p style="margin-top: 0.5rem; color: var(--color-success);"><strong>Envío Carbono Neutro:</strong> Gratis</p>
      <div class="precio" style="margin: 1.25rem 0;">Total: $2,290.00 MXN</div>
      <a href="index.jsp" class="btn-cta" onclick="alert('¡Compra confirmada en EcoPaso!')">Finalizar Compra</a>
      <p style="margin-top: 1rem; text-align:center;"><a href="index.jsp">← Seguir comprando</a></p>
    </div>
  </main>

  <footer>EcoPaso © 2026 — Calzado Deportivo Sostenible</footer>
</body>
</html>
