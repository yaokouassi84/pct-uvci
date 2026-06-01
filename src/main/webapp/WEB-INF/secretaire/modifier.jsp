<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Modifier un secrétaire - PCT</title>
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
            border-bottom: none;
        }
        
        .card-header-custom h1 {
            font-size: 1.75rem;
            font-weight: 600;
        }
        
        .form-label {
            font-weight: 600;
            color: #1e293b;
        }
        
        .form-control, .form-select {
            border-radius: 0.5rem;
            border: 1px solid #cbd5e1;
            padding: 0.6rem 1rem;
        }
        
        .form-control:focus, .form-select:focus {
            border-color: #0f172a;
            box-shadow: 0 0 0 0.2rem rgba(15,23,42,0.1);
        }
        
        .btn-sauvegarder {
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
            border: none;
            padding: 0.6rem 1.5rem;
            border-radius: 0.5rem;
            font-weight: 500;
            transition: all 0.2s;
        }
        
        .btn-sauvegarder:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(16,185,129,0.3);
        }
        
        .btn-annuler {
            background: #64748b;
            color: white;
            border: none;
            padding: 0.6rem 1.5rem;
            border-radius: 0.5rem;
            font-weight: 500;
            transition: all 0.2s;
        }
        
        .btn-annuler:hover {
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
                <i class="bi bi-pencil-square me-2"></i> Modifier un secrétaire
            </h1>
            <p class="text-white-50 mt-2 mb-0">Modifiez les informations du secrétaire</p>
        </div>
        
        <div class="p-4">
            <form action="${pageContext.request.contextPath}/modifier-secretaire" method="post">
                <input type="hidden" name="id" value="${secretaire.idUtil}">
                
                <div class="mb-3">
                    <label class="form-label">
                        <i class="bi bi-person-badge me-1"></i> Nom
                    </label>
                    <input type="text" name="nom" class="form-control" value="${secretaire.nom}" required>
                </div>
                
                <div class="mb-3">
                    <label class="form-label">
                        <i class="bi bi-person-vcard me-1"></i> Prénom
                    </label>
                    <input type="text" name="prenom" class="form-control" value="${secretaire.prenom}" required>
                </div>
                
                <div class="mb-3">
                    <label class="form-label">
                        <i class="bi bi-envelope-fill me-1"></i> Email
                    </label>
                    <input type="email" name="email" class="form-control" value="${secretaire.email}" required>
                </div>
                
                <div class="mb-4">
                    <label class="form-label">
                        <i class="bi bi-shield-lock-fill me-1"></i> Rôle
                    </label>
                    <input type="text" class="form-control" value="${secretaire.role}" disabled readonly>
                    <small class="text-muted">Le rôle ne peut pas être modifié</small>
                </div>
                
                <div class="d-flex gap-2 justify-content-end">
                    <a href="${pageContext.request.contextPath}/liste-secretaires" class="btn btn-annuler text-decoration-none">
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