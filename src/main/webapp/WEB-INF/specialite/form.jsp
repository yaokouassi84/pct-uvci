<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Ajouter Spécialité</title>

<style>

body{
    font-family:Arial;
    background:#f4f4f4;
    margin:0;
    padding:40px;
}

.container{
    width:400px;
    margin:auto;
    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0 0 10px rgba(0,0,0,0.2);
}

h2{
    text-align:center;
    color:#2c3e50;
}

label{
    font-weight:bold;
}

input{
    width:100%;
    padding:10px;
    margin-top:5px;
    margin-bottom:15px;
    border:1px solid #ccc;
    border-radius:5px;
}

button{
    width:100%;
    padding:12px;
    background:#27ae60;
    color:white;
    border:none;
    border-radius:5px;
    font-size:16px;
    cursor:pointer;
}

button:hover{
    background:#219150;
}

.retour{
    display:block;
    text-align:center;
    margin-top:15px;
    text-decoration:none;
}

</style>

</head>
<body>

<div class="container">

    <h2>Ajouter Spécialité</h2>

    <form action="${pageContext.request.contextPath}/create-specialite"
          method="post">

        <label>Libellé spécialité</label>

        <input type="text"
               name="libelleSpecialite"
               placeholder="Entrer la spécialité"
               required>

        <label>ID Filière</label>

        <input type="number"
               name="idFiliere"
               placeholder="Entrer ID filière"
               required>

        <button type="submit">
            Enregistrer
        </button>

    </form>

    <a class="retour"
       href="${pageContext.request.contextPath}/liste-spec">
        Retour liste
    </a>

</div>

</body>
</html>