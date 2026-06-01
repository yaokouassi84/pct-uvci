<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modifier Enseignant - PCT</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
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
        
        .form-container {
            max-width: 800px;
            margin: auto;
        }
        
        .form-card {
            background: white;
            border: none;
            border-radius: 25px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(15, 23, 42, 0.08);
        }
        
        .card-header-custom {
            background: linear-gradient(135deg, #f59e0b, #d97706);
            color: white;
            text-align: center;
            padding: 35px 30px;
        }
        
        .card-header-custom h2 {
            margin: 0;
            font-weight: 700;
            font-size: 28px;
        }
        
        .card-header-custom p {
            margin: 10px 0 0;
            opacity: 0.9;
        }
        
        .card-body-custom {
            padding: 35px;
        }
        
        .form-control, .form-select {
            border-radius: 12px;
            padding: 12px 15px;
            border: 1.5px solid #e2e8f0;
            transition: all 0.3s ease;
        }
        
        .form-control:focus, .form-select:focus {
            border-color: #f59e0b;
            box-shadow: 0 0 0 3px rgba(245, 158, 11, 0.15);
        }
        
        .form-label {
            color: #1e293b;
            font-weight: 600;
            margin-bottom: 8px;
        }
        
        .form-label i {
            margin-right: 8px;
            color: #f59e0b;
        }
        
        .btn-update {
            width: 100%;
            border-radius: 12px;
            padding: 14px;
            font-weight: 600;
            font-size: 16px;
            background: linear-gradient(135deg, #f59e0b, #d97706);
            border: none;
            transition: all 0.3s ease;
        }
        
        .btn-update:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(245, 158, 11, 0.3);
            background: linear-gradient(135deg, #d97706, #b45309);
            color: white;
        }
        
        .required-star {
            color: #dc2626;
            margin-left: 4px;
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
        
        .alert-success {
            background: #f0fdf4;
            color: #16a34a;
            border-left: 4px solid #16a34a;
        }
        
        .info-text {
            font-size: 12px;
            color: #6c757d;
            margin-top: 5px;
        }
        
        .info-badge {
            background: #e2e8f0;
            padding: 10px 15px;
            border-radius: 12px;
            margin-bottom: 20px;
        }
        
        .email-display {
            background: #f1f5f9;
            padding: 8px 12px;
            border-radius: 8px;
            font-family: monospace;
        }
        
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .form-card {
            animation: fadeIn 0.5s ease-out;
        }
    </style>
</head>
<body>

<%@ include file="../../../navbar.jsp" %>

<div class="page-container">
    <div class="form-container">
        
        <div class="mb-3">
            <a href="${pageContext.request.contextPath}/liste-enseignants" class="btn btn-outline-secondary">
                <i class="bi bi-arrow-left"></i> Retour à la liste
            </a>
        </div>
        
        <div class="form-card">
            <div class="card-header-custom">
                <h2><i class="bi bi-pencil-square"></i> Modifier Enseignant</h2>
                <p>Modifier les informations de l'enseignant</p>
            </div>
            
            <div class="card-body-custom">
                
                <c:if test="${not empty param.success}">
                    <div class="alert alert-success">
                        <i class="bi bi-check-circle-fill"></i> Enseignant modifié avec succès !
                    </div>
                </c:if>
                
                <c:if test="${not empty erreur}">
                    <div class="alert alert-danger">
                        <i class="bi bi-exclamation-triangle-fill"></i> ${erreur}
                    </div>
                </c:if>
                
                <!-- Informations de l'enseignant -->
                <div class="info-badge">
                    <div class="row">
                        <div class="col-md-4">
                            <small class="text-muted">ID Enseignant</small>
                            <div><strong><i class="bi bi-hash"></i> ${enseignant.idEns}</strong></div>
                        </div>
                        <div class="col-md-8">
                            <small class="text-muted">Email associé</small>
                            <div>
                                <strong><i class="bi bi-envelope"></i> ${enseignant.utilisateur.email}</strong>
                                <span class="text-muted">(${enseignant.utilisateur.nom} ${enseignant.utilisateur.prenom})</span>
                            </div>
                        </div>
                    </div>
                </div>
                
                <form action="${pageContext.request.contextPath}/update-enseignant" method="post">
                    
                    <input type="hidden" name="idEns" value="${enseignant.idEns}">
                    
                    <div class="row">
                        <!-- NOM -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">
                                <i class="bi bi-person"></i> Nom <span class="required-star">*</span>
                            </label>
                            <input type="text" name="nom" class="form-control" value="${enseignant.nom}" required>
                        </div>
                        
                        <!-- PRÉNOM -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">
                                <i class="bi bi-person"></i> Prénom(s) <span class="required-star">*</span>
                            </label>
                            <input type="text" name="pnom" class="form-control" value="${enseignant.pnom}" required>
                        </div>
                    </div>
                    
                    <div class="row">
                        <!-- TÉLÉPHONE -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">
                                <i class="bi bi-telephone"></i> Téléphone <span class="required-star">*</span>
                            </label>
                            <input type="tel" name="tel" class="form-control" value="${enseignant.tel}" required>
                        </div>
                        
                        <!-- TAUX HORAIRE -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">
                                <i class="bi bi-clock-history"></i> Taux Horaire (FCFA) <span class="required-star">*</span>
                            </label>
                            <input type="number" step="0.01" name="txHoraire" class="form-control" value="${enseignant.txHoraire}" required>
                        </div>
                    </div>
                    
                    <div class="row">
                        <!-- GRADE -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">
                                <i class="bi bi-star"></i> Grade <span class="required-star">*</span>
                            </label>
                            <select name="grade" class="form-select" required>
                                <option value="">-- Choisir un grade --</option>
                                <option value="DOCTEUR" ${enseignant.grade == 'DOCTEUR' ? 'selected' : ''}>🎓 Docteur</option>
                                <option value="MAITRE_CONFERENCE" ${enseignant.grade == 'MAITRE_CONFERENCE' ? 'selected' : ''}>📖 Maître de Conférence</option>
                                <option value="PROFESSEUR" ${enseignant.grade == 'PROFESSEUR' ? 'selected' : ''}>👨‍🏫 Professeur</option>
                                <option value="ASSISTANT" ${enseignant.grade == 'ASSISTANT' ? 'selected' : ''}>👨‍🎓 Assistant</option>
                                <option value="VACATAIRE" ${enseignant.grade == 'VACATAIRE' ? 'selected' : ''}>📅 Vacataire</option>
                            </select>
                        </div>
                        
                        <!-- STATUT -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">
                                <i class="bi bi-toggle-on"></i> Statut <span class="required-star">*</span>
                            </label>
                            <select name="statut" class="form-select" required>
                                <option value="">-- Choisir un statut --</option>
                                <option value="ACTIF" ${enseignant.statut == 'ACTIF' ? 'selected' : ''}>🟢 Actif</option>
                                <option value="INACTIF" ${enseignant.statut == 'INACTIF' ? 'selected' : ''}>🔴 Inactif</option>
                                <option value="CONGE" ${enseignant.statut == 'CONGE' ? 'selected' : ''}>🟡 Congé</option>
                            </select>
                        </div>
                    </div>
                    
                    <!-- DÉPARTEMENT -->
                    <div class="mb-4">
                        <label class="form-label">
                            <i class="bi bi-building"></i> Département <span class="required-star">*</span>
                        </label>
                        <select name="libelleDepartement" class="form-select" required>
                            <option value="">-- Sélectionner un département --</option>
                            <c:forEach var="dept" items="${listeDepartements}">
                                <option value="${dept.nom}" ${enseignant.departement.nom == dept.nom ? 'selected' : ''}>
                                    <i class="bi bi-building"></i> ${dept.nom}
                                </option>
                            </c:forEach>
                        </select>
                        <div class="info-text">Le département d'affectation de l'enseignant</div>
                    </div>
                    
                    <button type="submit" class="btn btn-update">
                        <i class="bi bi-save"></i> Enregistrer les modifications
                    </button>
                    
                </form>
            </div>
        </div>
    </div>
</div>

<%@ include file="../../../footer.jsp" %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    document.querySelector('form').addEventListener('submit', function(e) {
        const txHoraire = document.querySelector('input[name="txHoraire"]').value;
        const tel = document.querySelector('input[name="tel"]').value;
        const nom = document.querySelector('input[name="nom"]').value;
        const pnom = document.querySelector('input[name="pnom"]').value;
        
        // Validation des champs
        if (!nom || nom.trim() === '') {
            e.preventDefault();
            alert('Le nom est obligatoire');
            return false;
        }
        
        if (!pnom || pnom.trim() === '') {
            e.preventDefault();
            alert('Le prénom est obligatoire');
            return false;
        }
        
        if (txHoraire <= 0) {
            e.preventDefault();
            alert('Le taux horaire doit être supérieur à 0');
            return false;
        }
        
        if (tel && tel.length < 9 && tel.length > 0) {
            e.preventDefault();
            alert('Le numéro de téléphone doit contenir au moins 9 chiffres');
            return false;
        }
        
        return true;
    });
</script>

</body>
</html>