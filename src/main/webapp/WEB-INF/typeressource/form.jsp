<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Créer Ressource</title>
</head>
<body>

<h2>Créer une ressource</h2>

<form action="ressource"
method="post">

<input type="hidden"
name="action"
value="ajouter">

<label>Niveau compétence</label>
<br>

<input type="text"
name="niveauCompetence"
required>

<br><br>

<label>Date création</label>
<br>

<input type="date"
name="dateCreation"
required>

<br><br>

<label>Date MAJ</label>
<br>

<input type="date"
name="dateMaj"
required>

<br><br>

<label>ID Sequence</label>
<br>

<input type="number"
name="idSequence"
required>

<br><br>

<label>ID Type Ressource</label>
<br>

<input type="number"
name="idTypeRessource"
required>

<br><br>

<input type="submit"
value="Enregistrer">

</form>

<br>

<a href="ressource-nav">
Retour liste
</a>

</body>
</html>