<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Liste Activités</title>

<link
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<style>

body{
    background:#f4f6f9;
}

.table-card{
    background:white;
    padding:25px;
    border-radius:15px;
    box-shadow:0 4px 15px rgba(0,0,0,.1);
}

h2{
    color:#2c3e50;
    font-weight:bold;
}

</style>

</head>
<body>

<jsp:include
page="../enseignant/navbar.jsp"/>

<div class="container mt-5">

    <div class="d-flex
                justify-content-between
                align-items-center
                mb-4">

        <h2>Liste des Activités</h2>

        <a
        class="btn btn-success"
        href="${pageContext.request.contextPath}/create-activite">

            + Ajouter Activité

        </a>

    </div>

    <div class="table-card">

        <table
        class="table table-hover
               table-bordered
               align-middle">

            <thead
            class="table-dark">

                <tr>
                    <th>ID</th>
                    <th>Date</th>
                    
                    <th>Enseignant</th>
                    <th>Type</th>
                    <th>Année</th>
                    <th>Action</th>
                </tr>

            </thead>

            <tbody>

            <c:forEach
            var="a"
            items="${listeActivite}">

                <tr>

                    <td>${a.idAct}</td>

                    <td>${a.dateAct}</td>

                    

                    <td>
                        ${a.enseignant.nom}
                        ${a.enseignant.pnom}
                    </td>

                    <td>
                        ${a.typeActivite.libelle}
                    </td>

                    <td>
                        ${a.anneeAcademique.libelle}
                    </td>

                    <td>

                        <a
                        class="btn btn-primary btn-sm"
                        href="${pageContext.request.contextPath}/detail-activite?id=${a.idAct}">

                            Détail

                        </a>

                    </td>

                </tr>

            </c:forEach>

            </tbody>

        </table>

    </div>

</div>

</body>
</html>