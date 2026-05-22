<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Transportes Don Bosco</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">Transportes Don Bosco</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="listaVehiculos.jsp">Vehículos</a></li>
                    <li class="nav-item"><a class="nav-link" href="listaConductores.jsp">Conductores</a></li>
                </ul>
            </div>
        </div>
    </nav>
    <div class="container mt-5 text-center">
        <h1>Bienvenido a Transportes Don Bosco</h1>
        <p class="lead">Sistema de Gestión de Flota de Vehículos y Conductores</p>
        <div class="row mt-4">
            <div class="col-md-6">
                <div class="card shadow-sm mb-3">
                    <div class="card-body">
                        <h5 class="card-title">Gestión de Vehículos</h5>
                        <p class="card-text">Registrar, modificar y eliminar vehículos de la flota.</p>
                        <a href="listaVehiculos.jsp" class="btn btn-primary">Ir a Vehículos</a>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card shadow-sm mb-3">
                    <div class="card-body">
                        <h5 class="card-title">Gestión de Conductores</h5>
                        <p class="card-text">Administrar el registro de conductores de la empresa.</p>
                        <a href="listaConductores.jsp" class="btn btn-primary">Ir a Conductores</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
