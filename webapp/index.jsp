<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
  <% String cat=request.getParameter("cat"); if (cat==null) cat="todos" ; // Datos de ejemplo directos en JSP para
    renderizar la interfaz String[][] productos={ {"1", "EcoTrail Bosque Oliva" , "senderismo" , "Senderismo"
    , "1,890.00" , "18" , "https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?auto=format&fit=crop&w=600&q=80"
    }, {"2", "EcoWave Brisa Azul" , "running" , "Running" , "2,150.00" , "3"
    , "https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?auto=format&fit=crop&w=600&q=80" },
    {"3", "EcoTerra Cáñamo V2" , "urbano" , "Urbano" , "1,750.00" , "0"
    , "https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77?auto=format&fit=crop&w=600&q=80" } }; %>
    <!DOCTYPE html>
    <html lang="es">

    <head>
      <!--INIT INICIAL-->
      <meta charset="UTF-8">
      <meta name="viewport" content="width=device-width, initial-scale=1.0">
      <title>EcoPaso | Calzado Deportivo Sostenible</title>
      <link rel="stylesheet" href="css/styles.css">
    </head>

    <body>

      <!-- RF-01: Encabezado de navegación -->
      <header>
        <a href="index.jsp" class="logo">🌿 EcoPaso</a>
        <nav>
          <a href="index.jsp">Catálogo</a>
          <a href="detalle.jsp">Producto Estrella</a>
          <a href="carrito.jsp">Carrito (1)</a>
        </nav>
      </header>

      <main>
        <!-- RF-01: Banner Hero Principal -->
        <section class="hero">
          <div>
            <h1>Nuevo EcoRunner Bambú Pro</h1>
            <p>Zapatillas fabricadas con fibra de bambú orgánico y suela de algas recicladas. Comodidad natural en cada
              paso.</p>
            <a href="detalle.jsp" class="btn-cta" style="max-width: 240px;">Comprar ahora — $2,290</a>
          </div>
          <img src="https://images.unsplash.com/photo-1542291026-7eec264c27ff?auto=format&fit=crop&w=800&q=80"
            alt="EcoRunner Bambú Pro">
        </section>

        <!-- RF-01: Barra de Categorías -->
        <div class="categorias">
          <a href="index.jsp?cat=todos" class="cat-link <%= " todos".equals(cat) ? "activa" : "" %>">Todos</a>
          <a href="index.jsp?cat=running" class="cat-link <%= " running".equals(cat) ? "activa" : "" %>">Running</a>
          <a href="index.jsp?cat=senderismo" class="cat-link <%= " senderismo".equals(cat) ? "activa" : ""
            %>">Senderismo</a>
          <a href="index.jsp?cat=urbano" class="cat-link <%= " urbano".equals(cat) ? "activa" : "" %>">Urbano</a>
        </div>

        <!-- RF-01, RF-02, RF-03, RF-04: Cuadrícula de Productos -->
        <section class="grid">
          <% for (String[] p : productos) { if (!"todos".equals(cat) && !p[2].equals(cat)) continue; int
            stock=Integer.parseInt(p[5]); String claseStock=stock> 5 ? "disponible" : (stock > 0 ? "pocas" : "agotado");
            String textoStock = stock > 5 ? "● Disponible" : (stock > 0 ? "▲ Pocas unidades" : "✖ Agotado");
            %>
            <article class="card">
              <img src="<%= p[6] %>" alt="<%= p[1] %>">
              <div class="card-body">
                <span class="categoria-tag">
                  <%= p[3] %>
                </span>
                <h2>
                  <%= p[1] %>
                </h2>
                <span class="badge <%= claseStock %>">
                  <%= textoStock %>
                </span>
                <div class="precio">$<%= p[4] %> MXN</div>
                <% if (stock> 0) { %>
                  <a href="carrito.jsp?producto=<%= p[1] %>" class="btn-cta">Comprar ahora</a>
                  <% } else { %>
                    <span class="btn-cta btn-disabled">Agotado</span>
                    <% } %>
              </div>
            </article>
            <% } %>
        </section>
      </main>

      <footer>
        EcoPaso © 2026 — Calzado Deportivo Sostenible
      </footer>

    </body>

    </html>