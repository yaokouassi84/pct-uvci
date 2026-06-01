<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Détail Ressource</title>
</head>
<body>

<h2>Détail Ressource</h2>

<table border="1" cellpadding="8">

<tr>
    <th>ID Ressource</th>
    <td>${ressource.idRess}</td>
</tr>

<tr>
    <th>Niveau compétence</th>
    <td>${ressource.niveauCompetence}</td>
</tr>

<tr>
    <th>Date création</th>
    <td>${ressource.dateCreation}</td>
</tr>

<tr>
    <th>Date mise à jour</th>
    <td>${ressource.dateMaj}</td>
</tr>

<tr>
    <th>ID Séquence</th>
    <td>${ressource.sequence.idSeq}</td>
</tr>

<tr>
    <th>ID Type Ressource</th>
    <td>${ressource.typeRessource.idTypRess}</td>
</tr>

</table>

<br><br>

<a href="ressource?action=detail&id=${ressource.idRess}">
Actualiser
</a>

|

<a href="ressource?action=edit&id=${ressource.idRess}">
Modifier
</a>

|

<a href="ressource-nav">
Retour liste
</a>

</body>
</html>