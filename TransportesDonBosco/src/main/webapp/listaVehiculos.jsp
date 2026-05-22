<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.sql" prefix="sql" %>

<sql:setDataSource var="db" dataSource="jdbc/flotadb" />
<sql:query dataSource="${db}" var="vehiculos">
    SELECT v.*, t.nombre_tipo FROM vehiculo v INNER JOIN tipo_vehiculo t ON v.id_tipo = t.id_tipo
</sql:query>

<!DOCTYPE html>
<html>
<head>
    <title>Lista de Vehículos - Transportes Don Bosco</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">Transportes Don Bosco</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link active" href="listaVehiculos.jsp">Vehículos</a></li>
                    <li class="nav-item"><a class="nav-link" href="listaConductores.jsp">Conductores</a></li>
                </ul>
            </div>
        </div>
    </nav>
    <div class="container mt-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h2>Lista de Vehículos</h2>
            <a href="formularioVehiculo.jsp" class="btn btn-success">Nuevo Vehículo</a>
        </div>
        
        <c:if test="${not empty param.msg}">
            <div class="alert alert-info alert-dismissible fade show" role="alert">
                ${param.msg}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>

        <table class="table table-striped table-hover shadow-sm">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Tipo</th>
                    <th>Marca</th>
                    <th>Modelo</th>
                    <th>Año</th>
                    <th>Dato Específico</th>
                    <th>Estado</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="v" items="${vehiculos.rows}">
                    <tr>
                        <td>${v.id_vehiculo}</td>
                        <td>${v.nombre_tipo}</td>
                        <td>${v.marca}</td>
                        <td>${v.modelo}</td>
                        <td>${v.anio}</td>
                        <td>${v.dato_especifico}</td>
                        <td>
                            <span class="badge ${v.estado_mantenimiento == 'Al día' ? 'bg-success' : (v.estado_mantenimiento == 'Requiere revisión' ? 'bg-warning' : 'bg-danger')}">
                                ${v.estado_mantenimiento}
                            </span>
                        </td>
                        <td>
                            <a href="formularioVehiculo.jsp?id=${v.id_vehiculo}" class="btn btn-sm btn-primary">Editar</a>
                            <form action="controller.jsp" method="post" class="d-inline">
                                <input type="hidden" name="action" value="deleteVehiculo">
                                <input type="hidden" name="id" value="${v.id_vehiculo}">
                                <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('¿Seguro que desea eliminar este vehículo?');">Eliminar</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty vehiculos.rows}">
                    <tr>
                        <td colspan="8" class="text-center">No hay vehículos registrados.</td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
