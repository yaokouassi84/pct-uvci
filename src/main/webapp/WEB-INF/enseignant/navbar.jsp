<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Navbar</title>

<style>

body{
    margin:0;
    font-family:Arial, sans-serif;
}

/* Navbar */

.navbar{
    background:#2c3e50;
    height:60px;
    display:flex;
    justify-content:center;
    align-items:center;
    position:relative;
}

/* Menu centré */

.menu{
    display:flex;
    align-items:center;
    gap:40px;
}

/* Liens */

.menu a,
.dropbtn{
    color:white;
    text-decoration:none;
    font-size:16px;
    font-weight:bold;
    padding:10px 15px;
    border:none;
    background:none;
    cursor:pointer;
}

.menu a:hover,
.dropbtn:hover{
    color:#f1c40f;
}

/* Dropdown */

.dropdown{
    position:relative;
    display:inline-block;
}

.dropdown-content{
    display:none;
    position:absolute;
    background:white;
    min-width:180px;
    box-shadow:0 4px 10px rgba(0,0,0,0.2);
    z-index:1;
    border-radius:5px;
    overflow:hidden;
}

.dropdown-content a{
    color:#2c3e50;
    padding:12px 15px;
    display:block;
    text-decoration:none;
}

.dropdown-content a:hover{
    background:#ecf0f1;
}

.dropdown:hover .dropdown-content{
    display:block;
}

/* Déconnexion droite */

.logout{
    position:absolute;
    right:30px;
}

.logout a{
    color:white;
    text-decoration:none;
    font-weight:bold;
}

.logout a:hover{
    color:#e74c3c;
}

</style>

</head>
<body>

<div class="navbar">

    <div class="menu">

        <!-- Cours -->
        <a href="${pageContext.request.contextPath}/liste-cours">
            Cours
        </a>

        <!-- Activité Dropdown -->
        <div class="dropdown">

            <button class="dropbtn">
                Activité ▼
            </button>

            <div class="dropdown-content">

                <a href="${pageContext.request.contextPath}/liste-activite">
                    Liste activité
                </a>

                <a href="${pageContext.request.contextPath}/activite-form">
                    Ajouter activité
                </a>

            </div>

        </div>

    </div>

    <!-- Déconnexion -->
    <div class="logout">

        <a href="${pageContext.request.contextPath}/logout">
            Déconnexion
        </a>

    </div>

</div>

</body>
</html>