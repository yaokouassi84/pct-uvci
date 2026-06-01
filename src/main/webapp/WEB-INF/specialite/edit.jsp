<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Modifier Spécialité</title>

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
    background:#3498db;
    color:white;
    border:none;
    border-radius:5px;
    font-size:16px;
    cursor:pointer;
}

button:hover{
    background:#2980b9;
}

a{
    text-decoration:none;
}

.retour{
    display:block;
    margin-top:15px;
    text-align:center;
}

</style>

</head>
<body>

<div class="container">

    <h2>Modifier Spécialité</h2>

    <form action="${pageContext.request.contextPath}/edit-specialite"
          method="post">

        <!-- ID caché -->
        <input type="hidden"
               name="id"
               value="${specialite.idSpec}">

        <label>Libellé spécialité</label>

        <input type="text"
               name="libelleSpecialite"
               value="${specialite.libelleSpecialite}"
               required>

        <label>ID Filière</label>

        <input type="number"
               name="idFiliere"
               value="${specialite.filiere.idFiliere}"
               required>

        <button type="submit">
            Modifier
        </button>

    </form>

    <a class="retour"
       href="${pageContext.request.contextPath}/liste-specialite">
        Retour liste
    </a>

</div>

</body>
</html>