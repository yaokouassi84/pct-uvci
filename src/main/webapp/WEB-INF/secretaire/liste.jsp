<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Liste des secrétaires - PCT</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #e9edf2 100%);
            font-family: 'Segoe UI', Roboto, system-ui;
        }
        
        .main-container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 1.5rem;
        }
        
        .card-custom {
            background: white;
            border-radius: 1.25rem;
            box-shadow: 0 10px 30px rgba(0,0,0,0.08);
            overflow: hidden;
        }
        
        .card-header-custom {
            background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%);
            padding: 1.5rem 2rem;
            border-bottom: none;
        }
        
        .card-header-custom h1 {
            font-size: 1.75rem;
            font-weight: 600;
            letter-spacing: -0.3px;
        }
        
        .table-custom {
            margin-bottom: 0;
        }
        
        .table-custom thead th {
            background: #f1f5f9;
            color: #0f172a;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.75rem;
            letter-spacing: 0.5px;
            border-bottom: 2px solid #cbd5e1;
            padding: 1rem;
        }
        
        .table-custom tbody td {
            padding: 1rem;
            vertical-align: middle;
            color: #334155;
            border-bottom: 1px solid #e2e8f0;
        }
        
        .table-custom tbody tr:hover {
            background-color: #fefce8;
            transition: background 0.2s;
        }
        
        .badge-role {
            padding: 0.35rem 0.85rem;
            border-radius: 2rem;
            font-size: 0.75rem;
            font-weight: 600;
            display: inline-block;
            background: #dbeafe;
            color: #1e40af;
        }
        
        .btn-action {
            padding: 0.3rem 0.85rem;
            border-radius: 0.5rem;
            font-size: 0.75rem;
            font-weight: 500;
            transition: all 0.2s;
            margin: 0 0.2rem;
        }
        
        .btn-modifier {
            background: #10b981;
            color: white;
            border: none;
        }
        
        .btn-modifier:hover {
            background: #059669;
            transform: translateY(-1px);
        }
        
        .btn-supprimer {
            background: #ef4444;
            color: white;
            border: none;
        }
        
        .btn-supprimer:hover {
            background: #dc2626;
            transform: translateY(-1px);
        }
        
        .btn-ajouter {
            background: linear-gradient(135deg, #0f172a, #1e293b);
            color: white;
            border: none;
            padding: 0.6rem 1.5rem;
            border-radius: 2rem;
            font-weight: 500;
            transition: all 0.2s;
        }
        
        .btn-ajouter:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 14px rgba(15,23,42,0.25);
            color: white;
        }
        
        .empty-row td {
            text-align: center;
            padding: 3rem;
            color: #64748b;
            font-style: italic;
        }
        
        .btn-retour {
            background: #64748b;
            color: white;
            border: none;
            padding: 0.6rem 1.5rem;
            border-radius: 2rem;
            font-weight: 500;
            transition: all 0.2s;
        }
        
        .btn-retour:hover {
            background: #475569;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>

<%@ include file="navbar.jsp" %>

<div class="main-container">
    <div class="card-custom">
        <div class="card-header-custom">
            <h1 class="text-white mb-0">
                <i class="bi bi-person-workspace me-2"></i> Liste des secrétaires
            </h1>
            <p class="text-white-50 mt-2 mb-0">Gestion des comptes secrétaires</p>
        </div>
        
        <div class="p-4">
            <div class="text-end mb-4">
                <a href="${pageContext.request.contextPath}/accueil-sec" class="btn btn-retour">
                    <i class="bi bi-arrow-left me-1"></i> Retour à l'accueil
                </a>
            </div>
            
            <div class="table-responsive">
                <table class="table table-custom">
                    <thead>
                        <tr>
                            <th><i class="bi bi-hash"></i> ID</th>
                            <th><i class="bi bi-person-badge"></i> Nom</th>
                            <th><i class="bi bi-person-vcard"></i> Prénom</th>
                            <th><i class="bi bi-envelope-fill"></i> Email</th>
                            <th><i class="bi bi-shield-lock-fill"></i> Rôle</th>
                            <th><i class="bi bi-tools"></i> Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="secretaire" items="${secretaires}">
                            <tr>
                                <td class="fw-semibold">#${secretaire.idUtil}</td>
                                <td>${secretaire.nom}</td>
                                <td>${secretaire.prenom}</td>
                                <td>${secretaire.email}</td>
                                <td>
                                    <span class="badge-role">
                                        <i class="bi bi-person-badge me-1"></i> ${secretaire.role}
                                    </span>
                                </td>
                                <td>
                                    <a href="modifier-secretaire?id=${secretaire.idUtil}" class="btn btn-action btn-modifier text-decoration-none">
                                        <i class="bi bi-pencil-square"></i> Modifier
                                    </a>
                                    <a href="supprimer-secretaire?id=${secretaire.idUtil}" class="btn btn-action btn-supprimer text-decoration-none" 
                                       onclick="return confirm('⚠️ Confirmer la suppression du secrétaire ${secretaire.nom} ${secretaire.prenom} ?')">
                                        <i class="bi bi-trash3"></i> Supprimer
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty secretaires}">
                            <tr class="empty-row">
                                <td colspan="6">
                                    <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                                    Aucun secrétaire trouvé
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
<c:if test="${not empty sessionScope.successMessage}">
    <div class="alert alert-success alert-dismissible fade show" role="alert">
        <i class="bi bi-check-circle-fill me-2"></i> ${sessionScope.successMessage}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
    <% session.removeAttribute("successMessage"); %>
</c:if>

<c:if test="${not empty sessionScope.errorMessage}">
    <div class="alert alert-danger alert-dismissible fade show" role="alert">
        <i class="bi bi-exclamation-triangle-fill me-2"></i> ${sessionScope.errorMessage}
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
    <% session.removeAttribute("errorMessage"); %>
</c:if>
<%@ include file="footer.jsp" %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>