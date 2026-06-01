<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modifier Filière</title>
    
    <link href="[cdn.jsdelivr.net](https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css)" rel="stylesheet">
    <link rel="stylesheet" href="[cdn.jsdelivr.net](https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css)">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            font-family: 'Segoe UI', sans-serif;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .form-container {
            width: 100%;
            max-width: 480px;
        }

        /* Bouton retour */
        .btn-back {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            color: white;
            text-decoration: none;
            font-weight: 500;
            margin-bottom: 20px;
            padding: 10px 20px;
            background: rgba(255,255,255,0.15);
            border-radius: 12px;
            backdrop-filter: blur(10px);
            transition: all 0.3s ease;
        }

        .btn-back:hover {
            background: rgba(255,255,255,0.25);
            color: white;
            transform: translateX(-5px);
        }

        /* Carte principale */
        .form-card {
            background: white;
            border-radius: 24px;
            padding: 45px 40px;
            box-shadow: 0 25px 50px rgba(0,0,0,0.15);
            animation: slideUp 0.5s ease;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* En-tête */
        .form-header {
            text-align: center;
            margin-bottom: 35px;
        }

        .form-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.4);
        }

        .form-icon i {
            font-size: 36px;
            color: white;
        }

        .form-header h2 {
            color: #1e293b;
            font-weight: 700;
            font-size: 26px;
            margin-bottom: 8px;
        }

        .form-header p {
            color: #64748b;
            font-size: 15px;
        }

        /* ID Badge */
        .id-badge {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: linear-gradient(135deg, #f0f9ff 0%, #e0f2fe 100%);
            color: #0369a1;
            padding: 12px 20px;
            border-radius: 12px;
            font-weight: 600;
            font-size: 14px;
            margin-bottom: 25px;
            border: 1px solid #bae6fd;
        }

        .id-badge i {
            font-size: 18px;
        }

        /* Champs du formulaire */
        .form-group {
            margin-bottom: 25px;
        }

        .form-label {
            display: block;
            font-weight: 600;
            color: #334155;
            margin-bottom: 10px;
            font-size: 14px;
        }

        .form-control {
            width: 100%;
            padding: 16px 20px;
            font-size: 16px;
            border: 2px solid #e2e8f0;
            border-radius: 14px;
            transition: all 0.3s ease;
            background: #f8fafc;
        }

        .form-control:focus {
            outline: none;
            border-color: #667eea;
            background: white;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }

        /* Boutons */
        .btn-group {
            display: flex;
            gap: 12px;
            margin-top: 30px;
        }

        .btn {
            flex: 1;
            padding: 16px 24px;
            font-size: 15px;
            font-weight: 600;
            border-radius: 14px;
            border: none;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            transition: all 0.3s ease;
            text-decoration: none;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 35px rgba(102, 126, 234, 0.4);
        }

        .btn-secondary {
            background: #f1f5f9;
            color: #475569;
        }

        .btn-secondary:hover {
            background: #e2e8f0;
        }

        /* Responsive */
        @media (max-width: 500px) {
            .form-card {
                padding: 30px 25px;
            }

            .btn-group {
                flex-direction: column;
            }

            .form-header h2 {
                font-size: 22px;
            }
        }
    </style>
</head>
<body>
<%@ include file="../../../navbar.jsp" %>
<div class="form-container">

    <!-- Bouton retour -->
    <a href="${pageContext.request.contextPath}/liste-filiere" class="btn-back">
        <i class="bi bi-arrow-left-circle"></i>
        Retour à la liste
    </a>

    <!-- Carte du formulaire -->
    <div class="form-card">

        <!-- En-tête -->
        <div class="form-header">
            <div class="form-icon">
                <i class="bi bi-pencil-square"></i>
            </div>
            <h2>Modifier la Filière</h2>
            <p>Mettez à jour les informations ci-dessous</p>
        </div>

        <form action="${pageContext.request.contextPath}/edit-filiere" method="post">

            <!-- Badge ID -->
            <div class="id-badge">
                <i class="bi bi-hash"></i>
                Filière ID : ${filiere.idFiliere}
            </div>

            <!-- Champ caché ID -->
            <input type="hidden" name="idFiliere" value="${filiere.idFiliere}">

            <!-- Libellé -->
            <div class="form-group">
                <label class="form-label">
                    <i class="bi bi-building"></i> Libellé de la filière
                </label>
                <input type="text" 
                       name="libelleFiliere" 
                       class="form-control"
                       value="${filiere.libelleFiliere}"
                       placeholder="Ex: Informatique, Génie Civil..."
                       required>
            </div>

            <!-- Boutons -->
            <div class="btn-group">
                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-check2-circle"></i>
                    Enregistrer
                </button>
                <a href="${pageContext.request.contextPath}/liste-filiere" class="btn btn-secondary">
                    <i class="bi bi-x-circle"></i>
                    Annuler
                </a>
            </div>

        </form>

    </div>

</div>
<%@ include file="../../../footer.jsp" %>
</body>
</html>
