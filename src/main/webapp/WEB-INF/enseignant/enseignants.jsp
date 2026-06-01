<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
    uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="fr">
<head>

<meta charset="UTF-8">
<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Gestion des Enseignants - PCT</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<link rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

body{
    background:#f4f6f9;
}

.sidebar{
    width:250px;
    height:100vh;
    background:#1f2937;
    position:fixed;
    color:white;
    padding:20px;
}

.sidebar .logo{
    font-size:22px;
    font-weight:bold;
    margin-bottom:30px;
}

.sidebar ul{
    list-style:none;
    padding:0;
}

.sidebar ul li{
    margin:10px 0;
}

.sidebar ul li a{
    color:#d1d5db;
    text-decoration:none;
    display:block;
    padding:12px;
    border-radius:8px;
    transition:.3s;
}

.sidebar ul li a:hover,
.sidebar ul li a.active{
    background:#2563eb;
    color:white;
}

.main{
    margin-left:270px;
    padding:30px;
}

.card-box{
    background:white;
    border-radius:15px;
    padding:25px;
    box-shadow:0 4px 15px rgba(0,0,0,.08);
}

.table th{
    background:#0d6efd;
    color:white;
}

.badge-grade{
    padding:8px 10px;
    border-radius:8px;
}

</style>

</head>

<body>

<!-- SIDEBAR -->

<div class="sidebar">

    <div class="logo">

        👨‍🏫 PCT

    </div>

    <ul>

        <li>
            <a href="${pageContext.request.contextPath}/admin">

                <i class="bi bi-speedometer2"></i>
                Dashboard

            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/enseignant-nav"
               class="active">

                <i class="bi bi-mortarboard-fill"></i>
                Enseignants

            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/cours">

                <i class="bi bi-book-fill"></i>
                Cours

            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/logout">

                <i class="bi bi-box-arrow-right"></i>
                Déconnexion

            </a>
        </li>

    </ul>

</div>

<!-- MAIN -->

<div class="main">

    <!-- HEADER -->

    <div class="d-flex justify-content-between align-items-center mb-4">

        <div>

            <h2>

                Gestion des Enseignants

            </h2>

            <p class="text-muted">

                Administration des enseignants et affectations

            </p>

        </div>

        <a href="${pageContext.request.contextPath}/enseignant-ajout.jsp"
           class="btn btn-success">

            <i class="bi bi-plus-circle"></i>
            Ajouter

        </a>

    </div>

    <!-- MESSAGE -->

    <c:if test="${not empty message}">

        <div class="alert alert-success">

            ${message}

        </div>

    </c:if>

    <!-- TABLE -->

    <div class="card-box">

        <div class="table-responsive">

            <table class="table table-hover align-middle">

                <thead>

                    <tr>

                        <th>ID</th>
                        <th>Nom</th>
                        <th>Prénom</th>
                        <th>Téléphone</th>
                        <th>Taux Horaire</th>
                        <th>Grade</th>
                        <th>Statut</th>
                        <th>Département</th>
                        <th>Actions</th>

                    </tr>

                </thead>

                <tbody>

                    <c:choose>

                        <c:when test="${not empty enseignants}">

                            <c:forEach var="e"
                                       items="${enseignants}">

                                <tr>

                                    <td>

                                        ${e.idEns}

                                    </td>

                                    <td>

                                        ${e.nom}

                                    </td>

                                    <td>

                                        ${e.pnom}

                                    </td>

                                    <td>

                                        ${e.tel}

                                    </td>

                                    <td>

                                        ${e.txHoraire}

                                    </td>

                                    <td>

                                        <c:choose>

                                            <c:when test="${e.grade=='DOCTEUR'}">

                                                <span class="badge bg-primary">

                                                    Docteur

                                                </span>

                                            </c:when>

                                            <c:when test="${e.grade=='MAITRE_CONFERENCE'}">

                                                <span class="badge bg-info">

                                                    Maître Conf.

                                                </span>

                                            </c:when>

                                            <c:when test="${e.grade=='PROFESSEUR'}">

                                                <span class="badge bg-danger">

                                                    Professeur

                                                </span>

                                            </c:when>

                                            <c:otherwise>

                                                <span class="badge bg-secondary">

                                                    ${e.grade}

                                                </span>

                                            </c:otherwise>

                                        </c:choose>

                                    </td>

                                    <td>

                                        <c:choose>

                                            <c:when test="${e.statut=='PERMANENT'}">

                                                <span class="badge bg-success">

                                                    Permanent

                                                </span>

                                            </c:when>

                                            <c:otherwise>

                                                <span class="badge bg-warning text-dark">

                                                    ${e.statut}

                                                </span>

                                            </c:otherwise>

                                        </c:choose>

                                    </td>

                                    <td>

                                        ${e.departement.nom}

                                    </td>

                                    <td>

                                        <a href="${pageContext.request.contextPath}/enseignant-edit?id=${e.idEns}"
                                           class="btn btn-sm btn-primary">

                                            <i class="bi bi-pencil"></i>

                                        </a>

                                        <a href="${pageContext.request.contextPath}/enseignant-delete?id=${e.idEns}"
                                           class="btn btn-sm btn-danger"
                                           onclick="return confirm('Supprimer cet enseignant ?')">

                                            <i class="bi bi-trash"></i>

                                        </a>

                                    </td>

                                </tr>

                            </c:forEach>

                        </c:when>

                        <c:otherwise>

                            <tr>

                                <td colspan="9"
                                    class="text-center text-muted">

                                    Aucun enseignant trouvé

                                </td>

                            </tr>

                        </c:otherwise>

                    </c:choose>

                </tbody>

            </table>

        </div>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>