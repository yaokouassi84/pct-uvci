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

<title>Accueil Enseignant</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
      rel="stylesheet">

<!-- Bootstrap Icons -->
<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

body{
    margin:0;
    background:#f4f6f9;
    font-family:Arial,sans-serif;
}

/* SIDEBAR */

.sidebar{
    position:fixed;
    top:0;
    left:0;
    width:250px;
    height:100vh;
    background:#1e293b;
    color:white;
    padding:25px 15px;
}

.logo{
    text-align:center;
    font-size:24px;
    font-weight:bold;
    margin-bottom:30px;
}

.menu-link{
    display:block;
    color:#cbd5e1;
    text-decoration:none;
    padding:12px 15px;
    margin-bottom:10px;
    border-radius:10px;
    transition:.3s;
}

.menu-link:hover,
.menu-link.active{
    background:#2563eb;
    color:white;
}

.logout{
    background:#dc3545;
    color:white !important;
}

/* MAIN */

.main{
    margin-left:250px;
    padding:30px;
}

/* HEADER */

.header{
    background:white;
    padding:25px;
    border-radius:18px;
    box-shadow:0 4px 20px rgba(0,0,0,.08);
    margin-bottom:30px;
}

.header h1{
    margin:0;
    color:#1e293b;
    font-weight:bold;
}

.header p{
    margin:5px 0 0;
    color:#6b7280;
}

/* CARDS */

.card-box{
    border-radius:18px;
    padding:25px;
    color:white;
    box-shadow:0 4px 20px rgba(0,0,0,.08);
    transition:.3s;
}

.card-box:hover{
    transform:translateY(-5px);
}

.bg-blue{
    background:#2563eb;
}

.bg-green{
    background:#16a34a;
}

.bg-orange{
    background:#ea580c;
}

/* TABLE */

.table-section{
    background:white;
    border-radius:18px;
    padding:25px;
    box-shadow:0 4px 20px rgba(0,0,0,.08);
}

.table{
    border-radius:12px;
    overflow:hidden;
}

</style>

</head>

<body>

<!-- SIDEBAR -->

<div class="sidebar">

    <div class="logo">
        👨‍🏫 Enseignant
    </div>

    <a href="${pageContext.request.contextPath}/cour-nav"
       class="menu-link active">
        📚 Cours
    </a>

    <a href="${pageContext.request.contextPath}/ressource-nav"
       class="menu-link">
        📖 Ressources
    </a>

    <a href="${pageContext.request.contextPath}/annee-nav"
       class="menu-link">
        📅 Année académique
    </a>

    <a href="${pageContext.request.contextPath}/specialite-nav"
       class="menu-link">
        🎓 Spécialité
    </a>

    <a href="${pageContext.request.contextPath}/filiere-nav"
       class="menu-link">
        🏫 Filière
    </a>

    <hr>

    <a href="${pageContext.request.contextPath}/logout"
       class="menu-link logout">
        🚪 Déconnexion
    </a>

</div>

<!-- MAIN -->

<div class="main">

    <!-- HEADER -->

    <div class="header">

        <h1>
            Tableau de bord Enseignant
        </h1>

        <p>
            Bienvenue sur votre espace pédagogique
        </p>

    </div>

    <!-- CARDS -->

    <div class="row g-4">

        <div class="col-md-4">

            <div class="card-box bg-blue">

                <h3>
                    📚 Cours
                </h3>

                <p>
                    Gestion des cours
                </p>

            </div>

        </div>

        <div class="col-md-4">

            <div class="card-box bg-green">

                <h3>
                    📖 Ressources
                </h3>

                <p>
                    Documents pédagogiques
                </p>

            </div>

        </div>

        <div class="col-md-4">

            <div class="card-box bg-orange">

                <h3>
                    📅 Année académique
                </h3>

                <p>
                    Organisation scolaire
                </p>

            </div>

        </div>

    </div>

    <!-- TABLEAU -->

    <div class="table-section mt-5">

        <h3 class="mb-4">
            📌 Activités récentes
        </h3>

        <div class="table-responsive">

            <table class="table table-hover align-middle">

                <thead class="table-dark">

                    <tr>
                        <th>Cours</th>
                        <th>Crédits</th>
                        <th>Volume</th>
                        <th>Statut</th>
                    </tr>

                </thead>

                <tbody>

                    <!-- Données dynamiques -->

                    <c:choose>

                        <c:when test="${not empty coursList}">

                            <c:forEach var="cours"
                                       items="${coursList}">

                                <tr>

                                    <td>
                                        ${cours.specialite.libelleSpecialite}
                                    </td>

                                    <td>
                                        ${cours.nombreCrct}
                                        crédits
                                    </td>

                                    <td>
                                        ${cours.volumeHoraire}
                                        h
                                    </td>

                                    <td>

                                        <span class="badge bg-success">
                                            Disponible
                                        </span>

                                    </td>

                                </tr>

                            </c:forEach>

                        </c:when>

                        <c:otherwise>

                            <tr>

                                <td colspan="4"
                                    class="text-center text-muted">

                                    Aucun cours disponible

                                </td>

                            </tr>

                        </c:otherwise>

                    </c:choose>

                </tbody>

            </table>

        </div>

    </div>

</div>

<!-- Bootstrap JS -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>