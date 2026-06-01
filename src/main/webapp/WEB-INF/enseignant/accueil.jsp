<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="fr">

<head>

<meta charset="UTF-8">
<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<title>Accueil - PCT</title>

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

/* HERO */

.hero-section{
    background:linear-gradient(135deg,#2563eb,#1d4ed8);
    color:white;
    border-radius:30px;
    padding:50px;
    margin-top:35px;
    box-shadow:0 10px 30px rgba(37,99,235,.18);
}

/* CARD */

.welcome-card{
    background:white;
    border:none;
    border-radius:25px;
    box-shadow:0 10px 25px rgba(15,23,42,.08);
    padding:35px;
    margin-top:-40px;
    position:relative;
}

/* ICON */

.icon-box{
    width:90px;
    height:90px;
    border-radius:25px;
    background:#eff6ff;
    display:flex;
    align-items:center;
    justify-content:center;
    margin:auto;
    color:#2563eb;
    font-size:42px;
}

/* MESSAGE */

.message-text{
    font-size:28px;
    font-weight:700;
    color:#0f172a;
    margin-top:20px;
}

/* DESCRIPTION */

.desc{
    color:#64748b;
    margin-top:10px;
}

/* BUTTONS */

.btn-custom{
    border-radius:14px;
    padding:12px 22px;
    font-weight:600;
    transition:.3s;
}

.btn-custom:hover{
    transform:translateY(-2px);
}

.btn-danger{
    box-shadow:0 8px 18px rgba(239,68,68,.18);
}

.btn-primary{
    box-shadow:0 8px 18px rgba(37,99,235,.18);
}

</style>

</head>

<body>

<!-- NAVBAR -->

<%@ include file="navbar.jsp" %>

<div class="container">

    <!-- HERO -->

    <div class="hero-section">

        <div class="row align-items-center">

            <div class="col-md-8">

                <h1 class="fw-bold">

                    Bienvenue sur la plateforme PCT

                </h1>

                <p class="mt-3 fs-5">

                    Gestion des cours, ressources pédagogiques,
                    enseignants et activités académiques.

                </p>

            </div>

            <div class="col-md-4 text-center">

                <i class="bi bi-mortarboard-fill"
                   style="font-size:90px; opacity:.9;"></i>

            </div>

        </div>

    </div>

    <!-- CARD -->

    <div class="welcome-card text-center">

        <div class="icon-box">

            <i class="bi bi-person-check-fill"></i>

        </div>

        <h2 class="message-text">

            ${message}

        </h2>

        <p class="desc">

            Votre espace de gestion est prêt.
            Utilisez le menu pour accéder aux différentes fonctionnalités.

        </p>

        <hr class="my-4">

        <!-- BOUTONS -->

        <div class="d-flex justify-content-center gap-3 flex-wrap">

            <a href="${pageContext.request.contextPath}/accueil"
               class="btn btn-primary btn-custom">

                <i class="bi bi-house-door-fill"></i>
                Accueil

            </a>

            <a href="${pageContext.request.contextPath}/logout"
               class="btn btn-danger btn-custom">

                <i class="bi bi-box-arrow-right"></i>
                Déconnexion

            </a>

        </div>

    </div>

</div>

<!-- Bootstrap JS -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>