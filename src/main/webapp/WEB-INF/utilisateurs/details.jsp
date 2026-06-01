<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détails Utilisateur</title>
    
    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <style>
        body {
            background: #f4f7fc;
            font-family: 'Segoe UI', sans-serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        
        .page-container {
            padding: 40px 15px;
            flex: 1;
        }
        
        .details-container {
            max-width: 800px;
            margin: auto;
        }
        
        .details-card {
            background: white;
            border: none;
            border-radius: 25px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(15, 23, 42, 0.08);
        }
        
        .card-header-custom {
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            color: white;
            padding: 30px;
            text-align: center;
        }
        
        .card-header-custom h2 {
            margin: 0;
            font-weight: 700;
        }
        
        .avatar-circle {
            width: 80px;
            height: 80px;
            background: rgba(255,255,255,0.2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
        }
        
        .avatar-circle i {
            font-size: 40px;
        }
        
        .card-body-custom {
            padding: 35px;
        }
        
        .info-section {
            margin-bottom: 25px;
        }
        
        .info-label {
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: #6c757d;
            margin-bottom: 5px;
        }
        
        .info-value {
            font-size: 18px;
            font-weight: 600;
            color: #1e293b;
            padding: 10px 0;
            border-bottom: 2px solid #e2e8f0;
        }
        
        .badge-role {
            display: inline-block;
            padding: 8px 20px;
            border-radius: 30px;
            font-weight: 600;
            font-size: 14px;
        }
        
        .badge-admin { background: #dc2626; color: white; }
        .badge-enseignant { background: #10b981; color: white; }
        .badge-responsable { background: #f59e0b; color: white; }
        .badge-secretaire { background: #8b5cf6; color: white; }
        
        .action-buttons {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            justify-content: center;
            flex-wrap: wrap;
        }
        
        .btn-action {
            padding: 12px 25px;
            border-radius: 12px;
            font-weight: 600;
        }
        
        .btn-back {
            border-radius: 12px;
            padding: 10px 20px;
        }
        
        .alert {
            border-radius: 12px;
            border: none;
        }
        
        .alert-danger {
            background: #fef2f2;
            color: #dc2626;
            border-left: 4px solid #dc2626;
        }
    </style>
</head>
<body>

<!-- Inclusion de la navbar -->
<%@ include file="../../../navbar.jsp" %>

<!-- CONTENU -->
<div class="page-container">
    <div class="details-container">
        
        <!-- Bouton retour -->
        <div class="mb-3">
            <a href="${pageContext.request.contextPath}/liste-user" class="btn btn-outline-primary btn-back">
                <i class="bi bi-arrow-left-circle-fill"></i> Retour à la liste
            </a>
        </div>
        
        <!-- CARD DÉTAILS -->
        <div class="details-card">
            <div class="card-header-custom">
                <div class="avatar-circle">
                    <i class="bi bi-person-circle"></i>
                </div>
                <h2>
                    <i class="bi bi-info-circle-fill"></i>
                    Détails Utilisateur
                </h2>
                <p class="mb-0 mt-2">Consultez les informations complètes de l'utilisateur</p>
            </div>
            
            <div class="card-body-custom">
                
                <c:if test="${not empty erreur}">
                    <div class="alert alert-danger">
                        <i class="bi bi-exclamation-triangle-fill"></i>
                        ${erreur}
                    </div>
                </c:if>
                
                <div class="info-section">
                    <div class="info-label">
                        <i class="bi bi-hash"></i> ID UTILISATEUR
                    </div>
                    <div class="info-value">
                        #${utilisateur.idUtil}
                    </div>
                </div>
                
                <div class="info-section">
                    <div class="info-label">
                        <i class="bi bi-person-badge"></i> NOM COMPLET
                    </div>
                    <div class="info-value">
                        ${utilisateur.nom} ${utilisateur.prenom}
                    </div>
                </div>
                
                <div class="info-section">
                    <div class="info-label">
                        <i class="bi bi-envelope"></i> EMAIL
                    </div>
                    <div class="info-value">
                        <i class="bi bi-envelope-fill text-secondary me-2"></i>
                        ${utilisateur.email}
                    </div>
                </div>
                
                <div class="info-section">
                    <div class="info-label">
                        <i class="bi bi-shield-lock"></i> RÔLE
                    </div>
                    <div class="info-value">
                        <c:choose>
                            <c:when test="${utilisateur.role == 'ADMIN'}">
                                <span class="badge-role badge-admin">
                                    <i class="bi bi-shield-fill-check"></i> ADMINISTRATEUR
                                </span>
                            </c:when>
                            <c:when test="${utilisateur.role == 'ENSEIGNANT'}">
                                <span class="badge-role badge-enseignant">
                                    <i class="bi bi-mortarboard"></i> ENSEIGNANT
                                </span>
                            </c:when>
                            <c:when test="${utilisateur.role == 'RESPONSABLE'}">
                                <span class="badge-role badge-responsable">
                                    <i class="bi bi-diagram-3"></i> RESPONSABLE
                                </span>
                            </c:when>
                            <c:when test="${utilisateur.role == 'SECRETAIRE'}">
                                <span class="badge-role badge-secretaire">
                                    <i class="bi bi-file-text"></i> SECRÉTAIRE
                                </span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge-role badge-secondary">${utilisateur.role}</span>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
                
                <div class="info-section">
                    <div class="info-label">
                        <i class="bi bi-file-text"></i> DESCRIPTION
                    </div>
                    <div class="info-value">
                        <c:choose>
                            <c:when test="${not empty utilisateur.description}">
                                ${utilisateur.description}
                            </c:when>
                            <c:otherwise>
                                <span class="text-muted">Aucune description fournie</span>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
                
                <!-- BOUTONS D'ACTIONS -->
                <div class="action-buttons">
                    <a href="${pageContext.request.contextPath}/edit-user?id=${utilisateur.idUtil}" 
                       class="btn btn-warning btn-action">
                        <i class="bi bi-pencil-square"></i> Modifier
                    </a>
                    <a href="${pageContext.request.contextPath}/update-user?id=${utilisateur.idUtil}" 
                       class="btn btn-info btn-action">
                        <i class="bi bi-key-fill"></i> Changer mot de passe
                    </a>
                    <a href="${pageContext.request.contextPath}/delete-user?id=${utilisateur.idUtil}" 
                       class="btn btn-danger btn-action"
                       onclick="return confirm('⚠️ Confirmation de suppression\n\nÊtes-vous sûr de vouloir supprimer l\'utilisateur ${utilisateur.nom} ${utilisateur.prenom} ?\n\nCette action est irréversible.')">
                        <i class="bi bi-trash-fill"></i> Supprimer
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Inclusion du footer -->
<%@ include file="../../../footer.jsp" %>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>