<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.sql" prefix="sql" %>

<sql:setDataSource var="db" dataSource="jdbc/flotadb" />
<sql:query dataSource="${db}" var="tipos">
    SELECT * FROM tipo_vehiculo
</sql:query>

<c:if test="${not empty param.id}">
    <sql:query dataSource="${db}" var="vehiculoData">
        SELECT * FROM vehiculo WHERE id_vehiculo = ?
        <sql:param value="${param.id}" />
    </sql:query>
    <c:set var="v" value="${vehiculoData.rows[0]}" />
</c:if>

<!DOCTYPE html>
<html>
<head>
    <title>${empty v ? 'Nuevo' : 'Editar'} Vehículo</title>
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
        <h2>${empty v ? 'Registrar Nuevo' : 'Editar'} Vehículo</h2>
        <div class="card shadow-sm p-4 mt-3">
            <form action="controller.jsp" method="post">
                <input type="hidden" name="action" value="${empty v ? 'insertVehiculo' : 'updateVehiculo'}">
                <c:if test="${not empty v}">
                    <input type="hidden" name="id_vehiculo" value="${v.id_vehiculo}">
                </c:if>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Tipo de Vehículo</label>
                        <select name="id_tipo" class="form-select" required>
                            <option value="">Seleccione...</option>
                            <c:forEach var="t" items="${tipos.rows}">
                                <option value="${t.id_tipo}" ${v.id_tipo == t.id_tipo ? 'selected' : ''}>${t.nombre_tipo}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Marca</label>
                        <input type="text" name="marca" class="form-control" value="${v.marca}" required maxlength="50">
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Modelo</label>
                        <input type="text" name="modelo" class="form-control" value="${v.modelo}" required maxlength="50">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Año</label>
                        <input type="number" name="anio" class="form-control" value="${v.anio}" required min="1950" max="2030">
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Dato Específico (Ej: CC para moto, Tonelaje para camión)</label>
                        <input type="number" step="0.01" name="dato_especifico" class="form-control" value="${v.dato_especifico}" required>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Estado de Mantenimiento</label>
                        <select name="estado_mantenimiento" class="form-select" required>
                            <option value="Al día" ${v.estado_mantenimiento == 'Al día' ? 'selected' : ''}>Al día</option>
                            <option value="Requiere revisión" ${v.estado_mantenimiento == 'Requiere revisión' ? 'selected' : ''}>Requiere revisión</option>
                            <option value="En taller" ${v.estado_mantenimiento == 'En taller' ? 'selected' : ''}>En taller</option>
                        </select>
                    </div>
                </div>

                <div class="mt-3">
                    <button type="submit" class="btn btn-primary">Guardar</button>
                    <a href="listaVehiculos.jsp" class="btn btn-secondary">Cancelar</a>
                </div>
            </form>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
