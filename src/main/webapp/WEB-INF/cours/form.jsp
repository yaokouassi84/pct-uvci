<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="fr">

<head>

<meta charset="UTF-8">
<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<title>Ajouter Cours</title>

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
    margin:0;
}

/* NAVBAR */

.navbar-custom{
    background:linear-gradient(90deg,#0f172a,#1e293b);
    box-shadow:0 4px 18px rgba(0,0,0,.12);
    padding:12px 20px;
}

.navbar-brand{
    color:white !important;
    font-size:20px;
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

.page-container{
    padding:40px 15px;
}

/* CARD */

.form-card{
    max-width:750px;
    margin:auto;
    background:white;
    border:none;
    border-radius:25px;
    overflow:hidden;
    box-shadow:0 10px 30px rgba(15,23,42,.08);
}

/* HEADER */

.card-header-custom{
    background:linear-gradient(135deg,#2563eb,#1d4ed8);
    color:white;
    text-align:center;
    padding:30px;
}

.card-header-custom h2{
    margin:0;
    font-weight:700;
}

/* BODY */

.card-body-custom{
    padding:35px;
}

/* INPUTS */

.form-control{
    border-radius:14px;
    padding:12px;
    border:1px solid #dbe2ea;
}

.form-control:focus{
    border-color:#2563eb;
    box-shadow:0 0 0 .2rem rgba(37,99,235,.15);
}

/* LABEL */

.form-label{
    font-weight:600;
    color:#1e293b;
}

/* BUTTONS */

.btn{
    border-radius:12px;
    font-weight:600;
    padding:10px 18px;
}

.btn-save{
    box-shadow:0 8px 18px rgba(34,197,94,.20);
}

.btn-back{
    box-shadow:0 5px 12px rgba(59,130,246,.12);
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

                    <a class="nav-link"
                       href="${pageContext.request.contextPath}/liste-cours">

                        <i class="bi bi-book-fill"></i>
                        Cours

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

<div class="page-container">

    <div class="form-card">

        <!-- HEADER -->

        <div class="card-header-custom">

            <h2>

                <i class="bi bi-journal-plus"></i>
                Ajouter un Cours

            </h2>

            <p class="mb-0 mt-2">

                Enregistrer un nouveau cours

            </p>

        </div>

        <!-- FORM -->

        <div class="card-body-custom">

            <form action="${pageContext.request.contextPath}/create-cours"
                  method="post"
                  id="coursForm">

                <div class="mb-3">

                    <label class="form-label">

                        Nombre Heures Base

                    </label>

                    <input type="number"
                           step="0.01"
                           name="nbreHeuresBase"
                           class="form-control"
                           required>

                </div>

                <div class="mb-3">

                    <label class="form-label">

                        Nombre CRCT

                    </label>

                    <input type="number"
                           name="nombreCrct"
                           class="form-control"
                           required>

                </div>

                <div class="mb-3">

                    <label class="form-label">

                        Volume Horaire

                    </label>

                    <input type="number"
                           step="0.01"
                           name="volumeHoraire"
                           class="form-control"
                           required>

                </div>

                <div class="mb-3">

                    <label class="form-label">

                        ID Spécialité

                    </label>

                    <input type="number"
                           name="idSpec"
                           class="form-control"
                           required>

                </div>

                <div class="mb-3">

                    <label class="form-label">

                        ID Semestre

                    </label>

                    <input type="number"
                           name="idSem"
                           class="form-control"
                           required>

                </div>

                <div class="mb-4">

                    <label class="form-label">

                        ID Enseignant

                    </label>

                    <input type="number"
                           name="idEns"
                           class="form-control"
                           required>

                </div>

                <!-- ACTIONS -->

                <div class="d-flex justify-content-between">

                    <a href="${pageContext.request.contextPath}/liste-cours"
                       class="btn btn-outline-primary btn-back">

                        <i class="bi bi-arrow-left-circle"></i>
                        Retour liste

                    </a>

                    <button type="submit"
                            class="btn btn-success btn-save">

                        <i class="bi bi-check-circle-fill"></i>
                        Enregistrer

                    </button>

                </div>

            </form>

        </div>

    </div>

</div>

<!-- Bootstrap JS -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>