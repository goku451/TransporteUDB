<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.sql" prefix="sql" %>

<sql:setDataSource var="db" dataSource="jdbc/flotadb" />
<sql:query dataSource="${db}" var="conductores">
    SELECT * FROM conductor
</sql:query>

<!DOCTYPE html>
<html>
<head>
    <title>Lista de Conductores - Transportes Don Bosco</title>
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
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h2>Lista de Conductores</h2>
            <a href="formularioConductor.jsp" class="btn btn-success">Nuevo Conductor</a>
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
                    <th>DUI</th>
                    <th>Nombre Completo</th>
                    <th>Edad</th>
                    <th>Sexo</th>
                    <th>Licencia</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="c" items="${conductores.rows}">
                    <tr>
                        <td>${c.dui}</td>
                        <td>${c.nombre_completo}</td>
                        <td>${c.edad}</td>
                        <td>${c.sexo == 'M' ? 'Masculino' : 'Femenino'}</td>
                        <td>
                            <span class="badge ${c.licencia_vigente ? 'bg-success' : 'bg-danger'}">${c.licencia_vigente ? 'Vigente' : 'Vencida o Invalida'}</span>
                        </td>
                        <td>
                            <a href="formularioConductor.jsp?dui=${c.dui}" class="btn btn-sm btn-primary">Editar</a>
                            <form action="controller.jsp" method="post" class="d-inline">
                                <input type="hidden" name="action" value="deleteConductor">
                                <input type="hidden" name="dui" value="${c.dui}">
                                <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('¿Seguro que desea eliminar este conductor?');">Eliminar</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty conductores.rows}">
                    <tr>
                        <td colspan="6" class="text-center">No hay conductores registrados.</td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
