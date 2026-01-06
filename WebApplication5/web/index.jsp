<%@ page import="java.util.Map" %>
<%@ page import="model.Automovil" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Automóviles</title>

    <style>
        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background-color: #f4f6f9;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 80%;
            margin: 40px auto;
            background-color: #ffffff;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        h1 {
            text-align: center;
            color: #2c3e50;
            margin-bottom: 30px;
        }

        h3 {
            color: #1f4e79;
            border-bottom: 2px solid #1f4e79;
            padding-bottom: 5px;
            margin-top: 30px;
        }

        .auto {
            padding: 10px 15px;
            margin: 8px 0;
            background-color: #ecf0f1;
            border-left: 5px solid #1f4e79;
            border-radius: 4px;
        }

        .mensaje {
            padding: 12px;
            background-color: #fdecea;
            color: #c0392b;
            border-left: 5px solid #c0392b;
            border-radius: 4px;
            margin-top: 10px;
        }

        footer {
            text-align: center;
            margin-top: 40px;
            font-size: 13px;
            color: #7f8c8d;
        }
    </style>
</head>

<body>

<div class="container">
    <h1>Listado de Automóviles</h1>

    <h3>HashMap (sin orden)</h3>
    <%
        Map<String, Automovil> hashMap =
                (Map<String, Automovil>) request.getAttribute("hashMap");
        if (hashMap != null) {
            for (Automovil a : hashMap.values()) {
    %>
        <div class="auto">
            <strong>Modelo:</strong> <%= a.getModelo() %>
        </div>
    <%
            }
        } else {
    %>
        <div class="mensaje">
            No hay datos. Debes acceder mediante el Servlet.
        </div>
    <%
        }
    %>

    <h3>LinkedHashMap (orden de inserción)</h3>
    <%
        Map<String, Automovil> linkedHashMap =
                (Map<String, Automovil>) request.getAttribute("linkedHashMap");
        if (linkedHashMap != null) {
            for (Automovil a : linkedHashMap.values()) {
    %>
        <div class="auto">
            <strong>Modelo:</strong> <%= a.getModelo() %>
        </div>
    <%
            }
        } else {
    %>
        <div class="mensaje">
            No hay datos. Debes acceder mediante el Servlet.
        </div>
    <%
        }
    %>

    <h3>TreeMap (orden alfabético)</h3>
    <%
        Map<String, Automovil> treeMap =
                (Map<String, Automovil>) request.getAttribute("treeMap");
        if (treeMap != null) {
            for (Automovil a : treeMap.values()) {
    %>
        <div class="auto">
            <strong>Modelo:</strong> <%= a.getModelo() %>
        </div>
    <%
            }
        } else {
    %>
        <div class="mensaje">
            No hay datos. Debes acceder mediante el Servlet.
        </div>
    <%
        }
    %>

    <footer>
        © 2026 · Proyecto Java Web · PUCESE · Moisés Alcívar
    </footer>
</div>

</body>
</html>
