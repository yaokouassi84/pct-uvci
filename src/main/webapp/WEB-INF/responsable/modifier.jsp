<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Modifier un responsable - PCT</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    <style>
        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #e9edf2 100%);
            font-family: 'Segoe UI', Roboto, system-ui;
        }
        
        .main-container {
            max-width: 800px;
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
        
        .form-label {
            font-weight: 600;
            color: #1e293b;
        }
        
        .form-control {
            border-radius: 0.5rem;
            border: 1px solid #cbd5e1;
            padding: 0.6rem 1rem;
        }
        
        .btn-sauvegarder {
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
            padding: 0.6rem 1.5rem;
            border-radius: 0.5rem;
            font-weight: 500;
        }
        
        .btn-annuler {
            background: #64748b;
            color: white;
            padding: 0.6rem 1.5rem;
            border-radius: 0.5rem;
        }
    </style>
</head>
<body>

<%@ include file="navbar.jsp" %>

<div class="main-container">
    <div class="card-custom">
        <div class="card-header-custom">
            <h1 class="text-white mb-0">
                <i class="bi bi-pencil-square me-2"></i> Modifier un responsable
            </h1>
            <p class="text-white-50 mt-2 mb-0">Modifiez les informations du responsable</p>
        </div>
        
        <div class="p-4">
            <form action="${pageContext.request.contextPath}/modifier-responsable" method="post">
                <input type="hidden" name="id" value="${responsable.idUtil}">
                
                <div class="mb-3">
                    <label class="form-label"><i class="bi bi-person-badge me-1"></i> Nom</label>
                    <input type="text" name="nom" class="form-control" value="${responsable.nom}" required>
                </div>
                
                <div class="mb-3">
                    <label class="form-label"><i class="bi bi-person-vcard me-1"></i> Prénom</label>
                    <input type="text" name="prenom" class="form-control" value="${responsable.prenom}" required>
                </div>
                
                <div class="mb-3">
                    <label class="form-label"><i class="bi bi-envelope-fill me-1"></i> Email</label>
                    <input type="email" name="email" class="form-control" value="${responsable.email}" required>
                </div>
                
                <div class="mb-3">
                    <label class="form-label"><i class="bi bi-key-fill me-1"></i> Nouveau mot de passe</label>
                    <input type="password" name="motdepasse" class="form-control" placeholder="Laisser vide pour ne pas modifier">
                    <small class="text-muted">Laissez vide si vous ne voulez pas changer le mot de passe</small>
                </div>
                
                <div class="mb-3">
                    <label class="form-label"><i class="bi bi-chat-text-fill me-1"></i> Description</label>
                    <textarea name="description" class="form-control" rows="3" placeholder="Description du responsable...">${responsable.description}</textarea>
                </div>
                
                <div class="mb-4">
                    <label class="form-label"><i class="bi bi-shield-lock-fill me-1"></i> Rôle</label>
                    <input type="text" class="form-control" value="${responsable.role}" disabled readonly>
                </div>
                
                <div class="d-flex gap-2 justify-content-end">
                    <a href="${pageContext.request.contextPath}/liste-responsables" class="btn btn-annuler text-decoration-none">
                        <i class="bi bi-x-circle me-1"></i> Annuler
                    </a>
                    <button type="submit" class="btn btn-sauvegarder">
                        <i class="bi bi-check-circle me-1"></i> Sauvegarder
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>