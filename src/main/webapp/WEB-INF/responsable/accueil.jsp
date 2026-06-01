<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Accueil - PCT Administration</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <style>
        body {
            background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        /* Navbar personnalisée */
        .navbar-custom {
            background: rgba(15, 23, 42, 0.95);
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 20px rgba(0,0,0,0.1);
        }
        
        /* Hero Section */
        .hero-section {
            padding: 80px 0;
            text-align: center;
            color: white;
        }
        
        .hero-title {
            font-size: 48px;
            font-weight: 700;
            margin-bottom: 20px;
            animation: fadeInDown 0.8s ease-out;
        }
        
        .hero-subtitle {
            font-size: 20px;
            opacity: 0.9;
            margin-bottom: 40px;
            animation: fadeInUp 0.8s ease-out;
        }
        
        /* Cartes de statistiques */
        .stat-card {
            background: white;
            border-radius: 20px;
            padding: 25px;
            text-align: center;
            transition: all 0.3s ease;
            cursor: pointer;
            border: none;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            animation: fadeIn 0.6s ease-out;
        }
        
        .stat-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.15);
        }
        
        .stat-icon {
            width: 70px;
            height: 70px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
            font-size: 30px;
            color: white;
        }
        
        .stat-number {
            font-size: 32px;
            font-weight: bold;
            color: #1e293b;
        }
        
        .stat-label {
            color: #64748b;
            font-size: 14px;
            margin-top: 5px;
        }
        
        /* Menu rapide */
        .quick-menu {
            background: white;
            border-radius: 20px;
            padding: 25px;
            margin-top: 40px;
        }
        
        .quick-menu h3 {
            color: #1e293b;
            margin-bottom: 20px;
            font-size: 20px;
        }
        
        .quick-link {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            padding: 10px 20px;
            margin: 5px;
            background: #f1f5f9;
            border-radius: 12px;
            text-decoration: none;
            color: #1e293b;
            transition: all 0.3s;
        }
        
        .quick-link:hover {
            background: #10b981;
            color: white;
            transform: translateY(-2px);
        }
        
        /* Footer */
        .footer {
            background: rgba(15, 23, 42, 0.95);
            color: rgba(255,255,255,0.6);
            padding: 20px;
            text-align: center;
            margin-top: 60px;
            font-size: 13px;
        }
        
        /* Animations */
        @keyframes fadeInDown {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: scale(0.9);
            }
            to {
                opacity: 1;
                transform: scale(1);
            }
        }
        
        /* Responsive */
        @media (max-width: 768px) {
            .hero-title {
                font-size: 32px;
            }
            .hero-subtitle {
                font-size: 16px;
            }
            .stat-card {
                margin-bottom: 20px;
            }
        }
        
        /* Badge utilisateur */
        .user-badge {
            background: rgba(255,255,255,0.1);
            padding: 8px 15px;
            border-radius: 30px;
            font-size: 14px;
        }
        
        .user-badge i {
            margin-right: 8px;
            color: #10b981;
        }
    </style>
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-custom">
    <div class="container">
        <a class="navbar-brand text-white fw-bold" href="#">
            <i class="bi bi-mortarboard-fill text-success"></i>
            PCT - Administration
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon bg-white rounded"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link text-white" href="${pageContext.request.contextPath}/accueil">
                        <i class="bi bi-house-door"></i> Accueil
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link text-white" href="${pageContext.request.contextPath}/liste-user">
                        <i class="bi bi-people"></i> Utilisateurs
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link text-white" href="${pageContext.request.contextPath}/liste-enseignants">
                        <i class="bi bi-mortarboard"></i> Enseignants
                    </a>
                </li>
                <li class="nav-item">
                    <a class="btn btn-danger rounded-pill px-3 ms-2" href="${pageContext.request.contextPath}/logout">
                        <i class="bi bi-box-arrow-right"></i> Déconnexion
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- HERO SECTION -->
<div class="hero-section">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="hero-title">
                    <i class="bi bi-mortarboard-fill text-success me-2"></i>
                    Bienvenue, ${sessionScope.utilisateur.nom} ${sessionScope.utilisateur.prenom} !
                </div>
                <div class="hero-subtitle">
                    Plateforme de Gestion des Cours - PCT
                    <div class="user-badge d-inline-block ms-3">
                        <i class="bi bi-shield-check"></i> 
                        ${sessionScope.utilisateur.role}
                    </div>
                </div>
                <p class="text-white-50">
                    Gérez facilement les utilisateurs, les cours, les enseignants et bien plus encore.
                </p>
            </div>
        </div>
    </div>
</div>

<!-- STATISTIQUES -->
<div class="container">
    <div class="row g-4">
        <div class="col-md-3 col-sm-6">
            <div class="stat-card" onclick="window.location.href='${pageContext.request.contextPath}/liste-user'">
                <div class="stat-icon" style="background: linear-gradient(135deg, #3b82f6, #1d4ed8);">
                    <i class="bi bi-people-fill"></i>
                </div>
                <div class="stat-number">
                    <c:choose>
                        <c:when test="${not empty nbUtilisateurs}">${nbUtilisateurs}</c:when>
                        <c:otherwise>0</c:otherwise>
                    </c:choose>
                </div>
                <div class="stat-label">Utilisateurs</div>
            </div>
        </div>
        
        <div class="col-md-3 col-sm-6">
            <div class="stat-card" onclick="window.location.href='${pageContext.request.contextPath}/liste-enseignants'">
                <div class="stat-icon" style="background: linear-gradient(135deg, #10b981, #059669);">
                    <i class="bi bi-mortarboard-fill"></i>
                </div>
                <div class="stat-number">
                    <c:choose>
                        <c:when test="${not empty nbEnseignants}">${nbEnseignants}</c:when>
                        <c:otherwise>0</c:otherwise>
                    </c:choose>
                </div>
                <div class="stat-label">Enseignants</div>
            </div>
        </div>
        
        <div class="col-md-3 col-sm-6">
            <div class="stat-card" onclick="window.location.href='${pageContext.request.contextPath}/liste-cours'">
                <div class="stat-icon" style="background: linear-gradient(135deg, #f59e0b, #d97706);">
                    <i class="bi bi-book-fill"></i>
                </div>
                <div class="stat-number">
                    <c:choose>
                        <c:when test="${not empty nbCours}">${nbCours}</c:when>
                        <c:otherwise>0</c:otherwise>
                    </c:choose>
                </div>
                <div class="stat-label">Cours</div>
            </div>
        </div>
        
        <div class="col-md-3 col-sm-6">
            <div class="stat-card" onclick="window.location.href='${pageContext.request.contextPath}/liste-departements'">
                <div class="stat-icon" style="background: linear-gradient(135deg, #8b5cf6, #7c3aed);">
                    <i class="bi bi-building"></i>
                </div>
                <div class="stat-number">
                    <c:choose>
                        <c:when test="${not empty nbDepartements}">${nbDepartements}</c:when>
                        <c:otherwise>0</c:otherwise>
                    </c:choose>
                </div>
                <div class="stat-label">Départements</div>
            </div>
        </div>
    </div>
    
    <!-- MENU RAPIDE -->
    <div class="quick-menu">
        <h3><i class="bi bi-grid-3x3-gap-fill me-2 text-success"></i> Accès rapide</h3>
        <div class="d-flex flex-wrap justify-content-center">
            <a href="${pageContext.request.contextPath}/create-user" class="quick-link">
                <i class="bi bi-person-plus-fill"></i> Nouvel utilisateur
            </a>
            <a href="${pageContext.request.contextPath}/ajouter-enseignant" class="quick-link">
                <i class="bi bi-person-badge-plus"></i> Nouvel enseignant
            </a>
            <a href="${pageContext.request.contextPath}/liste-departements" class="quick-link">
                <i class="bi bi-building-add"></i> Gérer départements
            </a>
            <a href="${pageContext.request.contextPath}/ListerSemestresServlet" class="quick-link">
                <i class="bi bi-calendar-plus"></i> Gérer semestres
            </a>
            <a href="${pageContext.request.contextPath}/liste-user" class="quick-link">
                <i class="bi bi-people"></i> Liste utilisateurs
            </a>
            <a href="${pageContext.request.contextPath}/liste-enseignants" class="quick-link">
                <i class="bi bi-person-workspace"></i> Liste enseignants
            </a>
        </div>
    </div>
</div>

<!-- FOOTER -->
<div class="footer">
    <div class="container">
        <div class="row">
            <div class="col-md-6 text-center text-md-start">
                <p class="mb-0">
                    <i class="bi bi-mortarboard-fill text-success"></i>
                    PCT - Plateforme de Gestion des Cours
                </p>
            </div>
            <div class="col-md-6 text-center text-md-end">
                <p class="mb-0">
                    <i class="bi bi-calendar3"></i>
                    © 2024 - Tous droits réservés
                </p>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // Animation au scroll
    document.addEventListener('DOMContentLoaded', function() {
        const cards = document.querySelectorAll('.stat-card');
        cards.forEach((card, index) => {
            card.style.animationDelay = `${index * 0.1}s`;
        });
    });
</script>

</body>
</html>