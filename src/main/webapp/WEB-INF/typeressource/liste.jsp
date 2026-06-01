<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib prefix="c"
uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Liste des Ressources</title>

<style>

body{
    font-family: Arial;
    margin:20px;
}

table{
    border-collapse: collapse;
    width:100%;
}

th,td{
    border:1px solid #000;
    padding:10px;
    text-align:center;
}

th{
    background-color:#f2f2f2;
}

a, button{
    padding:5px 10px;
    text-decoration:none;
}

</style>

</head>
<body>

<h2>Liste des Ressources</h2>

<a href="ressource-form">
Créer une ressource
</a>

<br><br>

<table>

<tr>
    <th>ID</th>
    <th>Niveau compétence</th>
    <th>Date création</th>
    <th>Date MAJ</th>
    <th>Séquence</th>
    <th>Type Ressource</th>
    <th>Actions</th>
</tr>

<c:forEach var="r"
items="${listeRessource}">

<tr>

<td>${r.idRess}</td>

<td>${r.niveauCompetence}</td>

<td>${r.dateCreation}</td>

<td>${r.dateMaj}</td>

<td>${r.sequence.idSeq}</td>

<td>${r.typeRessource.idTypRess}</td>

<td>

<!-- DETAIL -->

<a href="ressource?action=detail&id=${r.idRess}">
Détail
</a>

|

<!-- MODIFIER -->

<a href="ressource?action=edit&id=${r.idRess}">
Modifier
</a>

|

<!-- SUPPRIMER -->

<form action="ressource"
method="post"
style="display:inline">

<input type="hidden"
name="action"
value="supprimer">

<input type="hidden"
name="id"
value="${r.idRess}">

<button type="submit"
onclick="return confirm('Supprimer cette ressource ?')">
Supprimer
</button>

</form>

</td>

</tr>

</c:forEach>

</table>

</body>
</html>