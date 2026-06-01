<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="fr">

<head>

<meta charset="UTF-8">
<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<title>Gestion des Cours</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<!-- Bootstrap Icons -->
<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

body{
    background:#f4f7fc;
    font-family:'Segoe UI',sans-serif;
}

/* NAVBAR */

.navbar-custom{
    background:linear-gradient(90deg,#0f172a,#1e293b);
    box-shadow:0 4px 18px rgba(0,0,0,.15);
    padding:12px 20px;
}

.navbar-brand{
    color:white !important;
    font-size:22px;
    font-weight:700;
}

.navbar-custom .nav-link{
    color:#e2e8f0 !important;
    font-weight:500;
    padding:10px 16px;
    border-radius:10px;
    transition:.3s;
}

.navbar-custom .nav-link:hover{
    background:rgba(255,255,255,.08);
    color:#38bdf8 !important;
}

/* PAGE */

.page-content{
    width:92%;
    margin:35px auto;
}

/* HEADER */

.header-box{
    background:linear-gradient(135deg,#2563eb,#1d4ed8);
    color:white;
    border-radius:25px;
    padding:30px;
    box-shadow:0 10px 25px rgba(37,99,235,.18);
    margin-bottom:30px;
}

.header-box h2{
    margin:0;
    font-weight:700;
}

/* CARD */

.table-card{
    background:white;
    border-radius:25px;
    padding:30px;
    box-shadow:0 10px 25px rgba(15,23,42,.06);
}

/* TABLE */

.table thead th{
    background:#eff6ff;
    color:#1e3a8a;
    border:none;
    font-weight:600;
    padding:15px;
}

.table td{
    vertical-align:middle;
    padding:15px;
}

.table tbody tr:hover{
    background:#f8fafc;
}

/* BUTTONS */

.btn-custom{
    border-radius:12px;
    font-weight:600;
    transition:.3s;
}

.btn-custom:hover{
    transform:translateY(-2px);
}

/* BADGES */

.badge-custom{
    padding:8px 12px;
    border-radius:10px;
    font-size:13px;
}

/* EMPTY */

.empty-box{
    padding:40px;
    text-align:center;
    color:#64748b;
}

</style>

</head>

<body>

<!-- NAVBAR -->

<nav class="navbar navbar-expand-lg navbar-custom">

    <div class="container-fluid">

        <a class="navbar-brand"
           href="${pageContext.request.contextPath}/accueil">

            <i class="bi bi-mortarboard-fill"></i>
            PCT-UVCI

        </a>

        <button class="navbar-toggler bg-light"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarMenu">

            <span class="navbar-toggler-icon"></span>

        </button>

        <div class="collapse navbar-collapse"
             id="navbarMenu">

            <ul class="navbar-nav ms-auto">

                <li class="nav-item">

                    <a class="nav-link"
                       href="${pageContext.request.contextPath}/accueil">

                        <i class="bi bi-house-door-fill"></i>
                        Accueil

                    </a>

                </li>

                <li class="nav-item">

                    <a class="nav-link active"
                       href="${pageContext.request.contextPath}/liste-cours">

                        <i class="bi bi-book-fill"></i>
                        Cours

                    </a>

                </li>

                <li class="nav-item">

                    <a class="nav-link"
                       href="${pageContext.request.contextPath}/liste-filiere">

                        <i class="bi bi-building"></i>
                        Filières

                    </a>

                </li>

                <li class="nav-item">

                    <a class="nav-link text-danger"
                       href="${pageContext.request.contextPath}/logout">

                        <i class="bi bi-box-arrow-right"></i>
                        Déconnexion

                    </a>

                </li>

            </ul>

        </div>

    </div>

</nav>

<!-- CONTENU -->

<div class="page-content">

    <!-- HEADER -->

    <div class="header-box">

        <div class="d-flex justify-content-between align-items-center flex-wrap">

            <div>

                <h2>

                    <i class="bi bi-book-half"></i>
                    Gestion des Cours

                </h2>

                <p class="mb-0 mt-2">

                    Liste complète des cours enregistrés

                </p>

            </div>

            <div class="d-flex gap-2 mt-3 mt-md-0">

                <a class="btn btn-light btn-custom"
                   href="${pageContext.request.contextPath}/accueil">

                    <i class="bi bi-house-door-fill"></i>
                    Accueil

                </a>

                <a class="btn btn-success btn-custom"
                   href="${pageContext.request.contextPath}/cours-form">

                    <i class="bi bi-plus-circle"></i>
                    Ajouter

                </a>

            </div>

        </div>

    </div>

    <!-- TABLE -->

    <div class="table-card">

        <div class="d-flex justify-content-between align-items-center mb-3">

            <h4 class="fw-bold">

                Liste des cours

            </h4>

            <span class="badge bg-primary fs-6">

                ${listeCours.size()} cours

            </span>

        </div>

        <div class="table-responsive">

            <table class="table table-hover align-middle">

                <thead>

                    <tr>

                        <th>ID</th>
                        <th>Heures</th>
                        <th>CRCT</th>
                        <th>Volume</th>
                        <th>Spécialité</th>
                        <th>Semestre</th>
                        <th>Enseignant</th>
                        <th width="240">
                            Actions
                        </th>

                    </tr>

                </thead>

                <tbody>

                    <c:choose>

                        <c:when test="${not empty listeCours}">

                            <c:forEach var="c"
                            items="${listeCours}">

                                <tr>

                                    <td>
                                        <strong>
                                            #${c.idCrs}
                                        </strong>
                                    </td>

                                    <td>${c.nbreHeuresBase} h</td>
                                    <td>${c.nombreCrct}</td>
                                    <td>${c.volumeHoraire} h</td>

                                    <td>
                                        <span class="badge bg-info badge-custom">
                                            ${c.specialite.idSpec}
                                        </span>
                                    </td>

                                    <td>
                                        <span class="badge bg-secondary badge-custom">
                                            S${c.semestre.idSem}
                                        </span>
                                    </td>

                                    <td>
                                        <span class="badge bg-success badge-custom">
                                            ENS-${c.enseignant.idEns}
                                        </span>
                                    </td>

                                    <td>

                                        <a class="btn btn-primary btn-sm"
                                           href="${pageContext.request.contextPath}/edit-cours?id=${c.idCrs}">

                                            <i class="bi bi-pencil-square"></i>
                                            Modifier

                                        </a>

                                        <a class="btn btn-danger btn-sm"
                                           href="${pageContext.request.contextPath}/delete-cours?id=${c.idCrs}"
                                           onclick="return confirm('Supprimer ce cours ?')">

                                            <i class="bi bi-trash"></i>
                                            Supprimer

                                        </a>

                                    </td>

                                </tr>

                            </c:forEach>

                        </c:when>

                        <c:otherwise>

                            <tr>

                                <td colspan="8">

                                    <div class="empty-box">

                                        <i class="bi bi-inbox fs-1"></i>

                                        <h5 class="mt-3">
                                            Aucun cours trouvé
                                        </h5>

                                        <p>
                                            Aucun cours enregistré.
                                        </p>

                                    </div>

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