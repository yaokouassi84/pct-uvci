<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Modifier la ressource</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            background: linear-gradient(135deg, #0f172a, #1e293b);
            font-family: 'Segoe UI', sans-serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        
        /* NAVBAR STYLES */
        .navbar-custom {
            background: linear-gradient(90deg, #0f172a, #1e293b);
            padding: 12px 0;
            box-shadow: 0 4px 20px rgba(0,0,0,0.2);
        }
        
        .navbar-brand {
            font-size: 1.5rem;
            font-weight: 700;
            transition: all 0.3s ease;
            color: white !important;
        }
        
        .navbar-brand:hover {
            transform: scale(1.02);
            opacity: 0.95;
        }
        
        .nav-link {
            font-weight: 500;
            padding: 10px 18px !important;
            border-radius: 10px;
            transition: all 0.3s ease;
            margin: 0 2px;
            color: rgba(255,255,255,0.8) !important;
        }
        
        .nav-link:hover {
            background: rgba(255,255,255,0.1);
            transform: translateY(-2px);
            color: white !important;
        }
        
        .nav-link i {
            margin-right: 8px;
            font-size: 1.1rem;
        }
        
        .dropdown-menu {
            background: white;
            border: none;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            margin-top: 10px;
            padding: 8px;
            min-width: 220px;
        }
        
        .dropdown-item {
            padding: 10px 15px;
            border-radius: 8px;
            transition: all 0.3s ease;
            font-size: 14px;
        }
        
        .dropdown-item:hover {
            background: #f0fdf4;
            color: #10b981;
            transform: translateX(5px);
        }
        
        .dropdown-item i {
            margin-right: 10px;
            width: 20px;
            color: #64748b;
        }
        
        .dropdown-item:hover i {
            color: #10b981;
        }
        
        .dropdown-divider {
            margin: 8px 0;
        }
        
        .btn-logout {
            background: linear-gradient(135deg, #dc2626, #b91c1c);
            padding: 8px 20px !important;
            border-radius: 30px !important;
            transition: all 0.3s ease;
            margin-left: 15px;
            color: white !important;
        }
        
        .btn-logout:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(220,38,38,0.3);
            background: linear-gradient(135deg, #b91c1c, #991b1b);
        }
        
        /* FORM CONTAINER */
        .form-container {
            max-width: 700px;
            margin: 40px auto;
            background: white;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
            flex: 1;
        }
        
        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #1e293b;
        }
        
        .form-label {
            font-weight: 600;
        }
        
        .btn-save {
            background: linear-gradient(135deg, #f59e0b, #d97706);
            width: 100%;
            padding: 12px;
            font-weight: bold;
            border: none;
        }
        
        .btn-save:hover {
            transform: translateY(-2px);
        }
        
        .btn-back {
            margin-bottom: 20px;
        }
        
        .alert {
            border-radius: 12px;
        }
        
        .info-badge {
            background: #e8f5e9;
            color: #4CAF50;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
        }
        
        /* FOOTER */
        .footer-custom {
            background: #1e293b;
            color: #94a3b8;
            padding: 15px;
            text-align: center;
            font-size: 13px;
            margin-top: auto;
        }
        
        @media (max-width: 991px) {
            .navbar-nav {
                padding: 15px 0;
            }
            .btn-logout {
                margin: 10px 0 0 0;
                text-align: center;
                display: inline-block;
                width: 100%;
            }
            .form-container {
                margin: 20px;
                padding: 20px;
            }
        }
    </style>
</head>
<body>

<!-- ========== NAVBAR INTÉGRÉE ========== -->
<nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
    <div class="container-fluid px-4">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/accueil-sec">
            <i class="bi bi-mortarboard-fill"></i>
            PCT - SECRETARIAT
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarMenu">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarMenu">
            <ul class="navbar-nav ms-auto align-items-lg-center">
                
                <li class="nav-item">
                    <a class="nav-link px-3" href="${pageContext.request.contextPath}/accueil-sec">
                        <i class="bi bi-house-door-fill"></i> Accueil
                    </a>
                </li>
                
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle px-3" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="bi bi-people-fill"></i> Utilisateurs
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/liste-user"><i class="bi bi-list-ul"></i> Tous les utilisateurs</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/liste-enseignants"><i class="bi bi-mortarboard-fill"></i> Enseignants</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/liste-secretaires"><i class="bi bi-person-workspace"></i> Secrétaires</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/liste-responsables"><i class="bi bi-diagram-3-fill"></i> Responsables</a></li>
                    </ul>
                </li>
                
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle px-3" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="bi bi-book-fill"></i> Cours
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/liste-ressources"><i class="bi bi-folder2-open"></i> Ressources</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/liste-types-ressource"><i class="bi bi-tags"></i> Type de Ressource</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/liste-cours"><i class="bi bi-list-ul"></i> Tous les cours</a></li>
                    </ul>
                </li>
                
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle px-3" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="bi bi-grid-fill"></i> Activité
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/liste-filiere"><i class="bi bi-building"></i> Filières</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/specialite-nav"><i class="bi bi-diagram-3"></i> Spécialités</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/ListerSemestresServlet"><i class="bi bi-calendar3"></i> Semestres</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/annee-nav"><i class="bi bi-calendar-event"></i> Année académique</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/liste-departements"><i class="bi bi-building"></i> Départements</a></li>
                    </ul>
                </li>
                
                <li class="nav-item ms-lg-2">
                    <a class="btn btn-logout" href="${pageContext.request.contextPath}/logout">
                        <i class="bi bi-box-arrow-right"></i> Déconnexion
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- ========== FORMULAIRE DE MODIFICATION ========== -->
<div class="form-container">
    <a href="${pageContext.request.contextPath}/liste-ressources" class="btn btn-outline-secondary btn-back">
        <i class="bi bi-arrow-left"></i> Retour à la liste
    </a>
    
    <h2><i class="bi bi-pencil-square"></i> Modifier la ressource</h2>
    
    <c:if test="${not empty erreur}">
        <div class="alert alert-danger">${erreur}</div>
    </c:if>
    
    <div class="mb-3">
        <span class="info-badge"><i class="bi bi-hash"></i> ID: ${r.idRess}</span>
    </div>
    
    <form action="${pageContext.request.contextPath}/ModifierRessourceServlet" method="post">
        
        <input type="hidden" name="idRess" value="${r.idRess}">
        
        <!-- Niveau Compétence -->
        <div class="mb-3">
            <label class="form-label"><i class="bi bi-star"></i> Niveau Compétence</label>
            <select name="niveauCompetence" class="form-select" required>
                <option value="">-- Sélectionner --</option>
                <option value="Débutant" ${r.niveauCompetence == 'Débutant' ? 'selected' : ''}>🌟 Débutant</option>
                <option value="Intermédiaire" ${r.niveauCompetence == 'Intermédiaire' ? 'selected' : ''}>📚 Intermédiaire</option>
                <option value="Avancé" ${r.niveauCompetence == 'Avancé' ? 'selected' : ''}>🎓 Avancé</option>
                <option value="Expert" ${r.niveauCompetence == 'Expert' ? 'selected' : ''}>🏆 Expert</option>
            </select>
        </div>
        
        <!-- Date Mise à jour -->
        <div class="mb-3">
            <label class="form-label"><i class="bi bi-calendar-check"></i> Date de mise à jour</label>
            <input type="date" name="dateMaj" class="form-control" value="${r.dateMaj}">
            <div class="form-text text-muted">Date de création: ${r.dateCreation} (non modifiable)</div>
        </div>
        
        <!-- Type Ressource -->
        <div class="mb-3">
            <label class="form-label"><i class="bi bi-tag"></i> Type de ressource</label>
            <select name="idType" class="form-select" required>
                <option value="">-- Sélectionner --</option>
                <c:forEach var="type" items="${types}">
                    <option value="${type.idTypRess}" ${r.typeRessource.idTypRess == type.idTypRess ? 'selected' : ''}>
                        ${type.libelle}
                    </option>
                </c:forEach>
            </select>
        </div>
        
        <!-- Séquence -->
        <div class="mb-3">
            <label class="form-label"><i class="bi bi-diagram-3"></i> Séquence</label>
            <select name="idSeq" class="form-select" required>
                <option value="">-- Sélectionner --</option>
                <c:forEach var="seq" items="${sequences}">
                    <option value="${seq.idSeq}" ${r.sequence.idSeq == seq.idSeq ? 'selected' : ''}>
                        ${seq.titreSequence}
                    </option>
                </c:forEach>
            </select>
        </div>
        
        <button type="submit" class="btn btn-warning btn-save">
            <i class="bi bi-check-circle"></i> Mettre à jour
        </button>
        
    </form>
</div>

<!-- ========== FOOTER INTÉGRÉ ========== -->
<footer class="footer-custom">
    <div class="container-fluid text-center">
        <p class="mb-0">&copy; 2024 PCT - Tous droits réservés</p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>