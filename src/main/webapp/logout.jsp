<%@ page language="java"
contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="fr">

<head>

<meta charset="UTF-8">
<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<title>Connexion</title>

<!-- Bootstrap -->

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<!-- Bootstrap Icons -->

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

body{
    margin:0;
    font-family:'Segoe UI',sans-serif;
    background:linear-gradient(135deg,#2563eb,#1d4ed8);
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

/* CARD */

.login-card{
    width:100%;
    max-width:430px;
    border:none;
    border-radius:25px;
    overflow:hidden;
    background:white;
    box-shadow:0 15px 35px rgba(0,0,0,.18);
}

/* HEADER */

.card-header-custom{
    background:linear-gradient(90deg,#0f172a,#1e293b);
    color:white;
    text-align:center;
    padding:30px;
}

.card-header-custom h3{
    margin:0;
    font-weight:700;
}

/* BODY */

.card-body-custom{
    padding:35px;
}

/* INPUT */

.form-control{
    border-radius:14px;
    padding:12px;
    border:1px solid #dbe2ea;
}

.form-control:focus{
    border-color:#2563eb;
    box-shadow:0 0 0 .2rem rgba(37,99,235,.15);
}

/* LABEL */

.form-label{
    font-weight:600;
    color:#1e293b;
}

/* BUTTON */

.btn-login{
    border-radius:14px;
    padding:12px;
    font-weight:600;
    font-size:16px;
    box-shadow:0 8px 18px rgba(37,99,235,.22);
    transition:.3s;
}

.btn-login:hover{
    transform:translateY(-2px);
}

/* ALERT */

.alert{
    border-radius:14px;
}

.logo-icon{
    font-size:42px;
    margin-bottom:10px;
}

</style>

</head>

<body>

<div class="login-card">

    <!-- HEADER -->

    <div class="card-header-custom">

        <div class="logo-icon">

            <i class="bi bi-mortarboard-fill"></i>

        </div>

        <h3>

            Connexion

        </h3>

        <p class="mb-0 mt-2">

            Accédez à votre espace PCT-UVCI

        </p>

    </div>

    <!-- BODY -->

    <div class="card-body-custom">

        <%
        String erreur =
        (String)request.getAttribute("erreur");

        if(erreur != null){
        %>

        <div class="alert alert-danger">

            <i class="bi bi-exclamation-triangle-fill"></i>
            <%= erreur %>

        </div>

        <%
        }
        %>

        <form action="${pageContext.request.contextPath}/login"
              method="post">

            <!-- EMAIL -->

            <div class="mb-3">

                <label class="form-label">

                    Email

                </label>

                <div class="input-group">

                    <span class="input-group-text">

                        <i class="bi bi-envelope-fill"></i>

                    </span>

                    <input type="email"
                           name="email"
                           class="form-control"
                           placeholder="Entrer votre email"
                           required>

                </div>

            </div>

            <!-- PASSWORD -->

            <div class="mb-4">

                <label class="form-label">

                    Mot de passe

                </label>

                <div class="input-group">

                    <span class="input-group-text">

                        <i class="bi bi-lock-fill"></i>

                    </span>

                    <input type="password"
                           name="motdepasse"
                           class="form-control"
                           placeholder="Entrer votre mot de passe"
                           required>

                </div>

            </div>

            <!-- BUTTON -->

            <button type="submit"
                    class="btn btn-primary w-100 btn-login">

                <i class="bi bi-box-arrow-in-right"></i>
                Se connecter

            </button>

        </form>

    </div>

</div>

<!-- Bootstrap JS -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>