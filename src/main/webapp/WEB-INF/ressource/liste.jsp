<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion des Ressources</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f5f5f5;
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
        
        /* MAIN CONTENT */
        .container {
            max-width: 1200px;
            margin: 20px auto;
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            padding: 25px;
            flex: 1;
        }
        
        h1 {
            color: #333;
            margin-bottom: 20px;
            text-align: center;
            font-size: 28px;
        }
        
        .btn-ajouter {
            display: inline-block;
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            margin-bottom: 20px;
            text-decoration: none;
            border-radius: 5px;
            transition: background-color 0.3s;
            border: none;
            cursor: pointer;
            font-size: 14px;
        }
        
        .btn-ajouter:hover {
            background-color: #45a049;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }
        
        th {
            background-color: #4CAF50;
            color: white;
            padding: 12px;
            text-align: left;
            font-weight: 600;
        }
        
        td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
        }
        
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        
        tr:hover {
            background-color: #f5f5f5;
        }
        
        .btn-modifier {
            background-color: #2196F3;
            color: white;
            padding: 6px 12px;
            text-decoration: none;
            border-radius: 4px;
            display: inline-block;
            margin-right: 5px;
            transition: background-color 0.3s;
            border: none;
            cursor: pointer;
            font-size: 13px;
        }
        
        .btn-modifier:hover {
            background-color: #0b7dda;
        }
        
        .btn-supprimer {
            background-color: #f44336;
            color: white;
            padding: 6px 12px;
            text-decoration: none;
            border-radius: 4px;
            display: inline-block;
            transition: background-color 0.3s;
            border: none;
            cursor: pointer;
            font-size: 13px;
        }
        
        .btn-supprimer:hover {
            background-color: #da190b;
        }
        
        .btn-details {
            background-color: #17a2b8;
            color: white;
            padding: 6px 12px;
            text-decoration: none;
            border-radius: 4px;
            display: inline-block;
            margin-right: 5px;
            transition: background-color 0.3s;
            border: none;
            cursor: pointer;
            font-size: 13px;
        }
        
        .btn-details:hover {
            background-color: #138496;
        }
        
        .message {
            padding: 12px;
            margin-bottom: 20px;
            border-radius: 5px;
            text-align: center;
        }
        
        .succes {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .erreur {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        .info {
            background-color: #d1ecf1;
            color: #0c5460;
            border: 1px solid #bee5eb;
        }
        
        .actions {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }
        
        .empty-row {
            text-align: center;
            color: #999;
            padding: 40px;
        }
        
        .footer-actions {
            margin-top: 20px;
            text-align: center;
        }
        
        .badge {
            display: inline-block;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 11px;
            font-weight: bold;
        }
        
        .badge-competence {
            background-color: #e8f5e9;
            color: #4CAF50;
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
                
                <!-- ACCUEIL -->
                <li class="nav-item">
                    <a class="nav-link px-3" href="${pageContext.request.contextPath}/accueil-sec">
                        <i class="bi bi-house-door-fill"></i> Accueil
                    </a>
                </li>
                
                <!-- UTILISATEURS (DROPDOWN) -->
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle px-3" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="bi bi-people-fill"></i> Utilisateurs
                    </a>
                    <ul class="dropdown-menu">
                        <li>
                            <a class="dropdown-item" href="${pageContext.request.contextPath}/liste-user">
                                <i class="bi bi-list-ul"></i> Tous les utilisateurs
                            </a>
                        </li>
                        <li><hr class="dropdown-divider"></li>
                        <li>
                            <a class="dropdown-item" href="${pageContext.request.contextPath}/liste-enseignants">
                                <i class="bi bi-mortarboard-fill"></i> Enseignants
                            </a>
                        </li>
                        <li>
                            <a class="dropdown-item" href="${pageContext.request.contextPath}/liste-secretaires">
                                <i class="bi bi-person-workspace"></i> Secrétaires
                            </a>
                        </li>
                        <li>
                            <a class="dropdown-item" href="${pageContext.request.contextPath}/liste-responsables">
                                <i class="bi bi-diagram-3-fill"></i> Responsables
                            </a>
                        </li>
                    </ul>
                </li>
                
                <!-- COURS (DROPDOWN) -->
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle px-3" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="bi bi-book-fill"></i> Cours
                    </a>
                    <ul class="dropdown-menu">
                        <li>
                            <a class="dropdown-item" href="${pageContext.request.contextPath}/liste-ressources">
                                <i class="bi bi-folder2-open"></i> Ressources
                            </a>
                        </li>
                        <li>
                            <a class="dropdown-item" href="${pageContext.request.contextPath}/liste-types-ressource">
                                <i class="bi bi-tags"></i> Type de Ressource
                            </a>
                        </li>
                        <li><hr class="dropdown-divider"></li>
                        <li>
                            <a class="dropdown-item" href="${pageContext.request.contextPath}/liste-cours">
                                <i class="bi bi-list-ul"></i> Tous les cours
                            </a>
                        </li>
                    </ul>
                </li>
                
                <!-- ACTIVITÉ (DROPDOWN) -->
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
                
                <!-- DÉCONNEXION -->
                <li class="nav-item ms-lg-2">
                    <a class="btn btn-logout" href="${pageContext.request.contextPath}/logout">
                        <i class="bi bi-box-arrow-right"></i> Déconnexion
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- ========== CONTENU PRINCIPAL ========== -->
<div class="container">
    <h1>📚 Gestion des Ressources</h1>
    
    <c:if test="${not empty message}">
        <div class="message ${typeMessage}">${message}</div>
    </c:if>
    
    <a href="${pageContext.request.contextPath}/AjouterRessourceServlet" class="btn-ajouter">➕ Ajouter une ressource</a>
    
    <div style="overflow-x: auto;">
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Niveau Compétence</th>
                    <th>Date Création</th>
                    <th>Date Màj</th>
                    <th>Type</th>
                    <th>Séquence</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:choose>
                    <c:when test="${empty ressources}">
                        <tr>
                            <td colspan="7" class="empty-row">📭 Aucune ressource trouvée</td>
                        </tr>
                    </c:when>
                    <c:otherwise>
                        <c:forEach items="${ressources}" var="r">
                            <tr>
                                <td style="width: 60px;">${r.idRess}</td>
                                <td>
                                    <span class="badge badge-competence">${r.niveauCompetence}</span>
                                </td>
                                <td>${r.dateCreation}</td>
                                <td>${r.dateMaj}</td>
                                <td>${r.typeRessource.libelle}</td>
                                <td>${r.sequence.titreSequence}</td>
                                <td style="width: 180px;">
                                    <div class="actions">
                                        <a href="${pageContext.request.contextPath}/DetailsRessourceServlet?id=${r.idRess}" class="btn-details">
                                            🔍 Détails
                                        </a>
                                        <a href="${pageContext.request.contextPath}/ModifierRessourceServlet?id=${r.idRess}" class="btn-modifier">
                                            ✏️ Modifier
                                        </a>
                                        <a href="${pageContext.request.contextPath}/SupprimerRessourceServlet?id=${r.idRess}" 
                                           class="btn-supprimer"
                                           onclick="return confirm('Supprimer la ressource #${r.idRess} ?')">
                                            🗑️ Supprimer
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>
            </tbody>
        </table>
    </div>
    
    <div class="footer-actions">
        <small>📊 Total: ${fn:length(ressources)} ressource(s)</small>
    </div>
</div>

<!-- ========== FOOTER INTÉGRÉ ========== -->
<footer style="background: #1e293b; color: #94a3b8; padding: 12px; text-align: center; font-size: 12px; margin-top: auto;">
    <p>&copy; 2024 PCT - Tous droits réservés</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>