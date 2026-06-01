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

<title>Formulaire Filière</title>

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
    box-shadow:0 4px 18px rgba(0,0,0,.12);
    padding:12px 20px;
}

.navbar-brand{
    color:white !important;
    font-weight:700;
    font-size:20px;
}

.navbar-custom .nav-link{
    color:#e2e8f0 !important;
    padding:10px 16px;
    border-radius:10px;
    transition:.3s;
    font-weight:500;
}

.navbar-custom .nav-link:hover{
    background:rgba(255,255,255,.08);
    color:#38bdf8 !important;
}

/* PAGE */

.page-container{
    padding:35px 20px;
}

/* HEADER */

.page-header{
    background:linear-gradient(135deg,#16a34a,#15803d);
    color:white;
    border-radius:25px;
    padding:30px;
    margin-bottom:30px;
    box-shadow:0 10px 25px rgba(22,163,74,.18);
}

.page-header h2{
    margin:0;
    font-weight:700;
}

/* CARD */

.form-card{
    border:none;
    border-radius:25px;
    box-shadow:0 10px 25px rgba(15,23,42,.06);
    overflow:hidden;
    background:white;
}

/* FORM */

.form-label{
    font-weight:600;
    color:#334155;
}

.form-control{
    border-radius:14px;
    border:1px solid #dbe2ea;
    padding:12px;
}

.form-control:focus{
    border-color:#16a34a;
    box-shadow:0 0 0 .2rem rgba(22,163,74,.15);
}

/* BUTTONS */

.btn{
    border-radius:12px;
    font-weight:500;
    padding:10px 18px;
}

.btn-save{
    box-shadow:0 5px 15px rgba(22,163,74,.18);
}

.btn-retour{
    border-radius:12px;
}

</style>

</head>

<body>

<!-- NAVBAR -->
<%@ include file="../../../navbar.jsp" %>

<!-- PAGE -->

<div class="container page-container">

    <!-- RETOUR -->

    <div class="mb-3">

    </div>

    <!-- HEADER -->

    <div class="page-header">

        <div class="d-flex justify-content-between align-items-center flex-wrap">

            <div>

                <h2>

                    <i class="bi bi-building-add"></i>

                    <c:choose>

                        <c:when test="${not empty filiere}">
                            Modifier Filière
                        </c:when>

                        <c:otherwise>
                            Ajouter Filière
                        </c:otherwise>

                    </c:choose>

                </h2>

                <p class="mb-0 mt-2">

                    Gestion des informations d'une filière

                </p>

            </div>

        </div>

    </div>

    <!-- FORM CARD -->

    <div class="row justify-content-center">

        <div class="col-lg-7">

            <div class="card form-card">

                <div class="card-body p-4 p-md-5">

                    <form action="create-filiere"
                          method="post">

                        <input type="hidden"
                               name="idFiliere"
                               value="${filiere.idFiliere}">

                        <!-- LIBELLE -->

                        <div class="mb-4">

                            <label class="form-label">

                                Libellé Filière

                            </label>

                            <input type="text"
                                   name="libelleFiliere"
                                   class="form-control"
                                   value="${filiere.libelleFiliere}"
                                   placeholder="Ex : Informatique, Mathématiques..."
                                   required>

                        </div>

                        <!-- ACTIONS -->

                        <div class="d-flex justify-content-between">

                            <a href="filiere"
                               class="btn btn-secondary">

                                <i class="bi bi-arrow-left"></i>
                                Retour

                            </a>

                            <button type="submit"
                                    class="btn btn-success btn-save">

                                <i class="bi bi-save"></i>

                                <c:choose>

                                    <c:when test="${not empty filiere}">
                                        Modifier
                                    </c:when>

                                    <c:otherwise>
                                        Enregistrer
                                    </c:otherwise>

                                </c:choose>

                            </button>

                        </div>

                    </form>

                </div>

            </div>

        </div>

    </div>

</div>

<!-- Bootstrap JS -->
<%@ include file="../../../footer.jsp" %>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>