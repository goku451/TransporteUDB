<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.sql" prefix="sql" %>

<sql:setDataSource var="db" dataSource="jdbc/flotadb" />

<c:if test="${not empty param.dui}">
    <sql:query dataSource="${db}" var="condData">
        SELECT * FROM conductor WHERE dui = ?
        <sql:param value="${param.dui}" />
    </sql:query>
    <c:set var="c" value="${condData.rows[0]}" />
</c:if>

<!DOCTYPE html>
<html>
<head>
    <title>${empty c ? 'Nuevo' : 'Editar'} Conductor</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">Transportes Don Bosco</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item"><a class="nav-link" href="listaVehiculos.jsp">Vehículos</a></li>
                    <li class="nav-item"><a class="nav-link active" href="listaConductores.jsp">Conductores</a></li>
                </ul>
            </div>
        </div>
    </nav>
    <div class="container mt-4">
        <h2>${empty c ? 'Registrar Nuevo' : 'Editar'} Conductor</h2>
        <div class="card shadow-sm p-4 mt-3">
            <form action="controller.jsp" method="post">
                <input type="hidden" name="action" value="${empty c ? 'insertConductor' : 'updateConductor'}">
                <c:if test="${not empty c}">
                    <input type="hidden" name="old_dui" value="${c.dui}">
                </c:if>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">DUI (Formato: XXXXXXXX-X)</label>
                        <input type="text" name="dui" class="form-control" value="${c.dui}" pattern="\d{8}-\d{1}" placeholder="12345678-9" required>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Nombre Completo</label>
                        <input type="text" name="nombre_completo" class="form-control" value="${c.nombre_completo}" required maxlength="100">
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-4 mb-3">
                        <label class="form-label">Edad</label>
                        <input type="number" name="edad" class="form-control" value="${c.edad}" min="18" max="99" required>
                    </div>
                    <div class="col-md-4 mb-3">
                        <label class="form-label">Sexo</label>
                        <select name="sexo" class="form-select" required>
                            <option value="">Seleccione...</option>
                            <option value="M" ${c.sexo == 'M' ? 'selected' : ''}>Masculino</option>
                            <option value="F" ${c.sexo == 'F' ? 'selected' : ''}>Femenino</option>
                        </select>
                    </div>
                    <div class="col-md-4 mb-3">
                        <label class="form-label">Licencia Vigente</label>
                        <select name="licencia_vigente" class="form-select" required>
                            <option value="1" ${c.licencia_vigente == true ? 'selected' : ''}>Sí, Vigente</option>
                            <option value="0" ${c.licencia_vigente == false ? 'selected' : ''}>No</option>
                        </select>
                    </div>
                </div>

                <div class="mt-3">
                    <button type="submit" class="btn btn-primary">Guardar</button>
                    <a href="listaConductores.jsp" class="btn btn-secondary">Cancelar</a>
                </div>
            </form>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
