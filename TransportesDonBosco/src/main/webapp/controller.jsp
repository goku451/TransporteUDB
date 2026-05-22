<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%--es una directiva JSP--%>
<%--Sirve para configurar la pagina--%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.sql" prefix="sql" %>
<%--Importa la librería JSTL Core y prefijo para codigo y consultas sql--%>
<sql:setDataSource var="db" dataSource="jdbc/flotadb" />
<%--Crea una conexión a base de datos y Usa el DataSource configurado en context.xml web.xml--%>
<c:choose>
<%--    choose funciona como switch para cada INSERT UPDATE DELETE--%>
    <%--VEHICULOS --%>
    <c:when test="${param.action == 'insertVehiculo'}">
<%--        Obtiene un parámetro enviado desde formulario o URL--%>
        <sql:update dataSource="${db}" var="result">
<%--            Ejecuta una consulta SQL que modifica datos--%>
            INSERT INTO vehiculo (id_tipo, marca, modelo, anio, dato_especifico, estado_mantenimiento)
            VALUES (?, ?, ?, ?, ?, ?)
            <sql:param value="${param.id_tipo}" />
            <sql:param value="${param.marca}" />
            <sql:param value="${param.modelo}" />
            <sql:param value="${param.anio}" />
            <sql:param value="${param.dato_especifico}" />
            <sql:param value="${param.estado_mantenimiento}" />
        </sql:update>
        <c:redirect url="listaVehiculos.jsp?msg=Vehiculo+registrado+exitosamente"/>
<%--        Redirecciona a otra página.--%>
    </c:when>

    <c:when test="${param.action == 'updateVehiculo'}">
        <sql:update dataSource="${db}" var="result">
            UPDATE vehiculo SET id_tipo=?, marca=?, modelo=?, anio=?, dato_especifico=?, estado_mantenimiento=? WHERE id_vehiculo=?
            <sql:param value="${param.id_tipo}" />
            <sql:param value="${param.marca}" />
            <sql:param value="${param.modelo}" />
            <sql:param value="${param.anio}" />
            <sql:param value="${param.dato_especifico}" />
            <sql:param value="${param.estado_mantenimiento}" />
            <sql:param value="${param.id_vehiculo}" />
        </sql:update>
        <c:redirect url="listaVehiculos.jsp?msg=Vehiculo+actualizado+exitosamente"/>
    </c:when>

    <c:when test="${param.action == 'deleteVehiculo'}">
        <sql:update dataSource="${db}" var="result">
            DELETE FROM vehiculo WHERE id_vehiculo=?
            <sql:param value="${param.id}" />
        </sql:update>
        <c:redirect url="listaVehiculos.jsp?msg=Vehiculo+eliminado+exitosamente"/>
    </c:when>

    <%-- CONDUCTORES  --%>
<%--    LO MISMO PARA ESTO--%>
    <c:when test="${param.action == 'insertConductor'}">
        <sql:update dataSource="${db}" var="result">
            INSERT INTO conductor (dui, nombre_completo, edad, sexo, licencia_vigente)
            VALUES (?, ?, ?, ?, ?)
            <sql:param value="${param.dui}" />
            <sql:param value="${param.nombre_completo}" />
            <sql:param value="${param.edad}" />
            <sql:param value="${param.sexo}" />
            <sql:param value="${param.licencia_vigente}" />
        </sql:update>
        <c:redirect url="listaConductores.jsp?msg=Conductor+registrado+exitosamente"/>
    </c:when>

    <c:when test="${param.action == 'updateConductor'}">
        <sql:update dataSource="${db}" var="result">
            UPDATE conductor SET dui=?, nombre_completo=?, edad=?, sexo=?, licencia_vigente=? WHERE dui=?
            <sql:param value="${param.dui}" />
            <sql:param value="${param.nombre_completo}" />
            <sql:param value="${param.edad}" />
            <sql:param value="${param.sexo}" />
            <sql:param value="${param.licencia_vigente}" />
            <sql:param value="${param.old_dui}" />
        </sql:update>
        <c:redirect url="listaConductores.jsp?msg=Conductor+actualizado+exitosamente"/>
    </c:when>

    <c:when test="${param.action == 'deleteConductor'}">
        <sql:update dataSource="${db}" var="result">
            DELETE FROM conductor WHERE dui=?
            <sql:param value="${param.dui}" />
        </sql:update>
        <c:redirect url="listaConductores.jsp?msg=Conductor+eliminado+exitosamente"/>
    </c:when>
eso es equivalnte al else
    <c:otherwise>
        <c:redirect url="index.jsp"/>
    </c:otherwise>
</c:choose>
<%--las equites choose otherwise redirect son de pertenecen a la librería JSTL Core de Jakarta Standard Tag Library--%>
