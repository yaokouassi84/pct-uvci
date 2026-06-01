<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Créer Activité</title>

<!-- Bootstrap -->
<link
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>

body{
    background:#eef2f7;
    font-family:Arial,sans-serif;
}

/* Carte formulaire */
.form-card{
    max-width:650px;
    margin:50px auto;
    border:none;
    border-radius:18px;
    overflow:hidden;
    box-shadow:0 8px 25px rgba(0,0,0,0.12);
}

/* Header */
.card-header-custom{
    background:linear-gradient(
        135deg,
        #2c3e50,
        #3498db
    );
    color:white;
    padding:25px;
    text-align:center;
}

.card-header-custom h2{
    margin:0;
    font-weight:700;
}

/* Body */
.card-body{
    padding:35px;
}

.form-label{
    font-weight:600;
    color:#34495e;
}

.form-control,
.form-select{
    border-radius:10px;
    padding:12px;
}

.form-control:focus,
.form-select:focus{
    border-color:#3498db;
    box-shadow:0 0 0 .15rem rgba(52,152,219,.25);
}

/* Bouton */
.btn-save{
    background:#27ae60;
    border:none;
    border-radius:10px;
    padding:12px;
    font-size:16px;
    font-weight:bold;
    transition:0.3s;
}

.btn-save:hover{
    background:#1f8a4d;
}

</style>

</head>
<body>

<!-- Navbar -->
<jsp:include page="../enseignant/navbar.jsp"/>

<div class="container">

    <div class="card form-card">

        <!-- Header -->
        <div class="card-header-custom">
            <h2>Créer une Activité</h2>
            <small>
                Enregistrer une nouvelle activité pédagogique
            </small>
        </div>

        <!-- Body -->
        <div class="card-body">

            <!-- Message erreur -->
            <c:if test="${not empty erreur}">
                <div class="alert alert-danger">
                    ${erreur}
                </div>
            </c:if>

            <form
            action="${pageContext.request.contextPath}/create-activite"
            method="post">

                <!-- Date -->
                <div class="mb-3">

                    <label class="form-label">
                        Date activité
                    </label>

                    <input
                    type="date"
                    name="dateAct"
                    class="form-control"
                    required>

                </div>

                <!-- Volume horaire -->
                <div class="mb-3">

                    <label class="form-label">
                        Volume horaire
                    </label>

                    <input
                    type="number"
                    step="0.1"
                    name="vHor"
                    class="form-control"
                    placeholder="Ex : 4 heures"
                    required>

                </div>

                <!-- Enseignant -->
                <div class="mb-3">

                    <label class="form-label">
                        Enseignant
                    </label>

                    <select
                    name="idEns"
                    class="form-select"
                    required>

                        <option value="">
                            -- Sélectionner un enseignant --
                        </option>

                        <c:forEach
                        var="e"
                        items="${listeEnseignant}">

                            <option value="${e.idEns}">
                                ${e.nom} ${e.pnom}
                            </option>

                        </c:forEach>

                    </select>

                </div>

                <!-- Type activité -->
                <div class="mb-3">

                    <label class="form-label">
                        Type d'activité
                    </label>

                    <select
                    name="typeActivite"
                    class="form-select"
                    required>

                        <option value="">
                            -- Sélectionner un type --
                        </option>

                        <c:forEach
                        var="t"
                        items="${listeTypeActivite}">

                            <option value="${t}">
                                ${t.libelle}
                            </option>

                        </c:forEach>

                    </select>

                </div>

                <!-- Année académique -->
                <div class="mb-4">

                    <label class="form-label">
                        Année académique
                    </label>

                    <select
                    name="idAnnee"
                    class="form-select"
                    required>

                        <option value="">
                            -- Sélectionner année --
                        </option>

                        <c:forEach
                        var="a"
                        items="${listeAnnee}">

                            <option value="${a.idAnnee}">
                                ${a.libelle}
                            </option>

                        </c:forEach>

                    </select>

                </div>

                <!-- Bouton -->
                <button
                type="submit"
                class="btn btn-save w-100">

                    Enregistrer Activité

                </button>

            </form>

        </div>

    </div>

</div>

<!-- Bootstrap JS -->
<script
src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>