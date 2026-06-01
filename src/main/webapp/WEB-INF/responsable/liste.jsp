<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Liste des enseignants - PCT</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #e9edf2 100%);
            font-family: 'Segoe UI', Roboto, system-ui;
        }
        
        .main-container {
            max-width: 1300px;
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
        }
        
        .card-header-custom h1 {
            font-size: 1.75rem;
            font-weight: 600;
        }
        
        .search-card {
            background: #f8fafc;
            border-radius: 1rem;
            padding: 1.25rem 1.5rem;
            margin-bottom: 1.5rem;
            border: 1px solid #e2e8f0;
        }
        
        .table-custom thead th {
            background: #f1f5f9;
            color: #0f172a;
            font-weight: 600;
            font-size: 0.75rem;
            text-transform: uppercase;
            padding: 1rem;
        }
        
        .table-custom tbody td {
            padding: 1rem;
            vertical-align: middle;
        }
        
        .badge-role {
            background: #dbeafe;
            color: #1e40af;
            padding: 0.35rem 0.85rem;
            border-radius: 2rem;
            font-size: 0.75rem;
            font-weight: 600;
        }
        
        .btn-action {
            padding: 0.3rem 0.85rem;
            border-radius: 0.5rem;
            font-size: 0.75rem;
            margin: 0 0.2rem;
        }
        
        .btn-modifier {
            background: #10b981;
            color: white;
        }
        
        .btn-modifier:hover {
            background: #059669;
            color: white;
        }
        
        .btn-supprimer {
            background: #ef4444;
            color: white;
        }
        
        .btn-supprimer:hover {
            background: #dc2626;
            color: white;
        }
        
        .btn-rechercher {
            background: #3b82f6;
            color: white;
            border: none;
            padding: 0.4rem 1.2rem;
            border-radius: 0.5rem;
        }
        
        .btn-rechercher:hover {
            background: #2563eb;
            color: white;
        }
        
        .btn-ajouter {
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
            border: none;
            padding: 0.4rem 1.2rem;
            border-radius: 0.5rem;
            font-weight: 500;
        }
        
        .btn-ajouter:hover {
            background: linear-gradient(135deg, #059669, #047857);
            color: white;
            transform: translateY(-1px);
        }
        
        .empty-row td {
            text-align: center;
            padding: 3rem;
            color: #64748b;
        }
    </style>
</head>
<body>

<%@ include file="navbar.jsp" %>

<div class="main-container">
    <div class="card-custom">
        <div class="card-header-custom">
            <h1 class="text-white mb-0">
                <i class="bi bi-mortarboard-fill me-2"></i> Gestion des enseignants
            </h1>
            <p class="text-white-50 mt-2 mb-0">Liste complète des enseignants de la plateforme</p>
        </div>
        
        <div class="p-4">
            <!-- Formulaire de recherche avec bouton Ajouter -->
            <div class="search-card">
                <form method="get" action="${pageContext.request.contextPath}/rechercher-enseignants" class="row g-3 align-items-end">
                    <div class="col-md-4">
                        <label class="form-label fw-semibold">
                            <i class="bi bi-person-badge me-1"></i> Nom
                        </label>
                        <input type="text" name="nom" class="form-control" placeholder="Nom de l'enseignant" value="${nomRecherche}">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-semibold">
                            <i class="bi bi-person-vcard me-1"></i> Prénom
                        </label>
                        <input type="text" name="prenom" class="form-control" placeholder="Prénom de l'enseignant" value="${prenomRecherche}">
                    </div>
                    <div class="col-md-4">
                        <div class="d-flex gap-2">
                            <button type="submit" class="btn btn-rechercher flex-grow-1">
                                <i class="bi bi-search me-1"></i> Rechercher
                            </button>
                            <a href="${pageContext.request.contextPath}/create-user" class="btn btn-ajouter">
                                <i class="bi bi-person-plus-fill me-1"></i> Ajouter
                            </a>
                        </div>
                    </div>
                </form>
            </div>
            
            <!-- Messages d'alerte -->
            <c:if test="${not empty sessionScope.successMessage}">
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="bi bi-check-circle-fill me-2"></i> ${sessionScope.successMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    <% session.removeAttribute("successMessage"); %>
                </div>
            </c:if>
            
            <c:if test="${not empty sessionScope.errorMessage}">
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="bi bi-exclamation-triangle-fill me-2"></i> ${sessionScope.errorMessage}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    <% session.removeAttribute("errorMessage"); %>
                </div>
            </c:if>
            
            <!-- Tableau des enseignants -->
            <div class="table-responsive">
                <table class="table table-custom">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Nom</th>
                            <th>Prénom</th>
                            <th>Email</th>
                            <th>Description</th>
                            <th>Rôle</th>
                            <th>Actions</th>
                         </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="enseignant" items="${enseignants}">
                            <tr>
                                <td class="fw-semibold">#${enseignant.idUtil}</td>
                                <td>${enseignant.nom}</td>
                                <td>${enseignant.prenom}</td>
                                <td>${enseignant.email}</td>
                                <td>${not empty enseignant.description ? enseignant.description : '-'}</td>
                                <td><span class="badge-role"><i class="bi bi-mortarboard-fill me-1"></i> ${enseignant.role}</span></td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/modifier-enseignant?id=${enseignant.idUtil}" class="btn btn-action btn-modifier text-decoration-none">
                                        <i class="bi bi-pencil-square"></i> Modifier
                                    </a>
                                    <a href="${pageContext.request.contextPath}/supprimer-enseignant?id=${enseignant.idUtil}" class="btn btn-action btn-supprimer text-decoration-none" 
                                       onclick="return confirm('Confirmer la suppression de ${enseignant.nom} ${enseignant.prenom} ?')">
                                        <i class="bi bi-trash3"></i> Supprimer
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty enseignants}">
                            <tr class="empty-row">
                                <td colspan="7">
                                    <i class="bi bi-inbox fs-1 d-block mb-2"></i>
                                    Aucun enseignant trouvé
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>