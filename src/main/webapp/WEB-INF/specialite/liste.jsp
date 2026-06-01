<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Liste Spécialités</title>

<style>

body{
    font-family:Arial;
    background:#f4f6f9;
    margin:0;
    padding:30px;
}

.header{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:30px;
}

h2{
    color:#2c3e50;
}

.add-btn{
    background:#27ae60;
    color:white;
    padding:10px 18px;
    text-decoration:none;
    border-radius:5px;
    font-weight:bold;
}

.add-btn:hover{
    background:#219150;
}

/* Grid */

.grid-container{
    display:grid;
    grid-template-columns:
        repeat(auto-fit,minmax(250px,1fr));
    gap:20px;
}

/* Card */

.card{
    background:white;
    padding:20px;
    border-radius:10px;
    box-shadow:0 2px 10px rgba(0,0,0,0.1);
    transition:0.3s;
}

.card:hover{
    transform:translateY(-5px);
}

.card h3{
    margin-top:0;
    color:#3498db;
}

.info{
    margin:10px 0;
    color:#555;
}

.actions{
    margin-top:15px;
}

.actions a{
    text-decoration:none;
    padding:8px 12px;
    border-radius:5px;
    color:white;
    margin-right:8px;
    font-size:14px;
}

.edit{
    background:#2980b9;
}

.delete{
    background:#e74c3c;
}

.edit:hover{
    background:#21618c;
}

.delete:hover{
    background:#c0392b;
}

</style>

</head>
<body>

<div class="header">

    <h2>Liste des Spécialités</h2>

    <a class="add-btn"
       href="${pageContext.request.contextPath}/nav-form-spc">
        + Ajouter
    </a>

</div>

<div class="grid-container">

<c:forEach var="s"
items="${listeSpecialite}">

    <div class="card">

        <h3>
            ${s.libelleSpecialite}
        </h3>

        <div class="info">
            <b>ID :</b>
            ${s.idSpec}
        </div>

        <div class="info">
            <b>Filière :</b>
            ${s.filiere.idFiliere}
        </div>

        <div class="actions">

            <a class="edit"
               href="${pageContext.request.contextPath}/edit-specialite?id=${s.idSpec}">
                Modifier
            </a>

            <a class="delete"
               href="${pageContext.request.contextPath}/delete-spec?id=${s.idSpec}">
                Supprimer
            </a>
<a class="edit"
               href="${pageContext.request.contextPath}/edit-spec?id=${s.idSpec}">
                Supprimer
            </a>
        </div>

    </div>

</c:forEach>

</div>

</body>
</html>