<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Secrétariat | PCT</title>
    
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,300;14..32,400;14..32,500;14..32,600;14..32,700&display=swap" rel="stylesheet">
    
    <style>
        * {
            font-family: 'Inter', sans-serif;
        }
        
        body {
            background: linear-gradient(145deg, #f0f4f8 0%, #e8edf2 100%);
            min-height: 100vh;
        }
        
        /* Hero / Header */
        .hero-dashboard {
            background: linear-gradient(115deg, #0f172a 0%, #1e293b 45%, #2d3a5e 100%);
            border-radius: 1.75rem;
            padding: 2rem 2rem 2rem 2.5rem;
            margin-bottom: 2rem;
            box-shadow: 0 20px 35px -12px rgba(0, 0, 0, 0.2);
            position: relative;
            overflow: hidden;
        }
        
        .hero-dashboard::before {
            content: '';
            position: absolute;
            top: -30%;
            right: -10%;
            width: 300px;
            height: 300px;
            background: rgba(255, 255, 255, 0.05);
            border-radius: 50%;
            pointer-events: none;
        }
        
        .hero-dashboard::after {
            content: '';
            position: absolute;
            bottom: -20%;
            left: -5%;
            width: 220px;
            height: 220px;
            background: rgba(59, 130, 246, 0.1);
            border-radius: 50%;
            pointer-events: none;
        }
        
        .welcome-badge {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(4px);
            display: inline-block;
            padding: 0.35rem 1rem;
            border-radius: 60px;
            font-size: 0.8rem;
            font-weight: 500;
            letter-spacing: 0.3px;
        }
        
        /* Cartes statistiques */
        .stat-card {
            background: white;
            border: none;
            border-radius: 1.5rem;
            padding: 1.4rem 1rem;
            transition: all 0.25s ease-in-out;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.03), 0 2px 6px rgba(0, 0, 0, 0.05);
            position: relative;
            overflow: hidden;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 30px -12px rgba(0, 0, 0, 0.12);
        }
        
        .stat-icon {
            width: 55px;
            height: 55px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 1.2rem;
            font-size: 1.8rem;
        }
        
        .stat-value {
            font-size: 2rem;
            font-weight: 800;
            letter-spacing: -0.5px;
            color: #0f172a;
            line-height: 1.2;
        }
        
        .stat-label {
            font-size: 0.85rem;
            font-weight: 500;
            color: #5b6e8c;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        /* Cartes accès rapide */
        .quick-card {
            background: white;
            border: none;
            border-radius: 1.5rem;
            padding: 1.8rem 1rem;
            transition: all 0.3s ease;
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.05);
            cursor: pointer;
            height: 100%;
        }
        
        .quick-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 25px 35px -12px rgba(0, 0, 0, 0.15);
        }
        
        .quick-icon {
            width: 70px;
            height: 70px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1rem auto;
            border-radius: 1.8rem;
            font-size: 2rem;
            transition: 0.2s;
        }
        
        .quick-card h5 {
            font-weight: 700;
            font-size: 1.2rem;
            margin-top: 0.5rem;
            color: #0f172a;
        }
        
        .quick-card p {
            font-size: 0.85rem;
            color: #5b6e8c;
            margin-bottom: 1.25rem;
        }
        
        .btn-rapide {
            border-radius: 2rem;
            padding: 0.5rem 1.4rem;
            font-weight: 600;
            font-size: 0.8rem;
            transition: 0.2s;
            width: 85%;
        }
        
        .section-title {
            font-weight: 700;
            font-size: 1.5rem;
            color: #0f172a;
            letter-spacing: -0.3px;
            margin-bottom: 1.25rem;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .section-title i {
            font-size: 1.7rem;
            color: #2563eb;
        }
        
        /* Dernières activités (optionnel si tu veux enrichir) */
        .activity-timeline {
            background: white;
            border-radius: 1.25rem;
            padding: 1.2rem;
            box-shadow: 0 5px 15px rgba(0,0,0,0.03);
        }
        
        @media (max-width: 768px) {
            .hero-dashboard {
                padding: 1.5rem;
            }
            .stat-value {
                font-size: 1.6rem;
            }
            .quick-icon {
                width: 55px;
                height: 55px;
                font-size: 1.6rem;
            }
        }
    </style>
</head>
<body>

<%@ include file="navbar.jsp" %>

<div class="container mt-4 mb-5">
    
    <!-- Bannière d'accueil dynamique -->
    <div class="hero-dashboard">
        <div class="row align-items-center">
            <div class="col-md-8">
                <span class="welcome-badge text-white mb-2 d-inline-block">
                    <i class="bi bi-calendar-check-fill me-1"></i> Tableau de bord
                </span>
                <h1 class="text-white fw-bold mt-2" style="font-size: 1.9rem;">
                    Bonjour, <span style="background: linear-gradient(120deg, #a5f3fc, #7dd3fc); background-clip: text; -webkit-background-clip: text; color: transparent;">Secrétaire</span> 👋
                </h1>
                <p class="text-white-50 mb-0 mt-2">
                    Bienvenue dans votre espace de pilotage académique. Gérez les cours, les utilisateurs et toutes les activités en un clin d'œil.
                </p>
            </div>
            <div class="col-md-4 text-end d-none d-md-block">
                <i class="bi bi-person-workspace" style="font-size: 4rem; opacity: 0.2; color: white;"></i>
            </div>
        </div>
    </div>
    
    <!-- BLOC STATISTIQUES (valeurs dynamiques depuis la base) -->
    <div class="row g-4 mb-5">
        <div class="col-sm-6 col-xl-3">
            <div class="stat-card d-flex align-items-center justify-content-between">
                <div>
                    <div class="stat-value">${empty totalEnseignants ? '0' : totalEnseignants}</div>
                    <div class="stat-label mt-1"><i class="bi bi-people-fill me-1"></i> Enseignants</div>
                </div>
                <div class="stat-icon" style="background: rgba(37, 99, 235, 0.1); color: #2563eb;">
                    <i class="bi bi-mortarboard-fill"></i>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-xl-3">
            <div class="stat-card d-flex align-items-center justify-content-between">
                <div>
                    <div class="stat-value">${empty totalCours ? '0' : totalCours}</div>
                    <div class="stat-label mt-1"><i class="bi bi-bookmark-fill me-1"></i> Cours actifs</div>
                </div>
                <div class="stat-icon" style="background: rgba(16, 185, 129, 0.1); color: #10b981;">
                    <i class="bi bi-book-fill"></i>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-xl-3">
            <div class="stat-card d-flex align-items-center justify-content-between">
                <div>
                    <div class="stat-value">${empty totalFilieres ? '0' : totalFilieres}</div>
                    <div class="stat-label mt-1"><i class="bi bi-diagram-3-fill me-1"></i> Filières</div>
                </div>
                <div class="stat-icon" style="background: rgba(245, 158, 11, 0.1); color: #f59e0b;">
                    <i class="bi bi-building"></i>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-xl-3">
            <div class="stat-card d-flex align-items-center justify-content-between">
                <div>
                    <div class="stat-value">${empty totalSemestres ? '0' : totalSemestres}</div>
                    <div class="stat-label mt-1"><i class="bi bi-calendar-week-fill me-1"></i> Semestres</div>
                </div>
                <div class="stat-icon" style="background: rgba(139, 92, 246, 0.1); color: #8b5cf6;">
                    <i class="bi bi-calendar3"></i>
                </div>
            </div>
        </div>
    </div>
    
    <!-- ACCÈS RAPIDES (modules métier) -->
    <div class="d-flex justify-content-between align-items-center flex-wrap mb-3">
        <div class="section-title">
            <i class="bi bi-lightning-charge-fill"></i> 
            <span>Modules rapides</span>
        </div>
        <small class="text-muted">Accédez aux fonctionnalités essentielles</small>
    </div>
    
    <div class="row g-4">
        <!-- Enseignants / Utilisateurs -->
        <div class="col-md-4">
            <div class="quick-card text-center">
                <div class="quick-icon mx-auto" style="background: linear-gradient(145deg, #eef2ff, #e0e7ff); color: #2563eb;">
                    <i class="bi bi-person-badge-fill"></i>
                </div>
                <h5>Gestion utilisateurs</h5>
                <p>Enseignants, secrétaires, responsables... Gérez tous les profils.</p>
                <a href="${pageContext.request.contextPath}/liste-user" class="btn btn-rapide btn-dark">
                    <i class="bi bi-arrow-right-circle me-1"></i> Accéder
                </a>
            </div>
        </div>
        
        <!-- Cours & Ressources -->
        <div class="col-md-4">
            <div class="quick-card text-center">
                <div class="quick-icon mx-auto" style="background: linear-gradient(145deg, #e6f7ed, #d1fae5); color: #10b981;">
                    <i class="bi bi-journal-bookmark-fill"></i>
                </div>
                <h5>Cours & ressources</h5>
                <p>Consultez, ajoutez ou modifiez les cours, ressources pédagogiques.</p>
                <a href="${pageContext.request.contextPath}/liste-cours" class="btn btn-rapide btn-success">
                    <i class="bi bi-arrow-right-circle me-1"></i> Explorer
                </a>
            </div>
        </div>
        
        <!-- Activités (filières, semestres, spécialités) -->
        <div class="col-md-4">
            <div class="quick-card text-center">
                <div class="quick-icon mx-auto" style="background: linear-gradient(145deg, #fff3e3, #ffedd5); color: #f59e0b;">
                    <i class="bi bi-grid-3x3-gap-fill"></i>
                </div>
                <h5>Activités académiques</h5>
                <p>Filières, spécialités, année académique, semestres.</p>
                <a href="${pageContext.request.contextPath}/filier-secretaire" class="btn btn-rapide btn-warning text-dark">
                    <i class="bi bi-arrow-right-circle me-1"></i> Gérer
                </a>
            </div>
        </div>
    </div>
    
    <!-- PETIT ESPACE ADDITIONNEL (tendance / récap) facultatif -->
    <div class="row mt-5">
        <div class="col-12">
            <div class="activity-timeline d-flex justify-content-between align-items-center flex-wrap">
                <div>
                    <i class="bi bi-info-circle-fill text-primary me-2"></i>
                    <span class="fw-semibold">Dernière synchronisation :</span> 
                    <span class="text-muted"><%= new java.text.SimpleDateFormat("dd/MM/yyyy HH:mm").format(new java.util.Date()) %></span>
                </div>
                <div class="mt-2 mt-sm-0">
                    <span class="badge bg-light text-dark px-3 py-2 rounded-pill">
                        <i class="bi bi-database me-1"></i> Base active
                    </span>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>