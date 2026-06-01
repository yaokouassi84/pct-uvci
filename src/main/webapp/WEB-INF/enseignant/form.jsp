<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ajouter Enseignant - PCT</title>
    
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
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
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
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.15);
        }
        
        .form-label {
            color: #1e293b;
            font-weight: 600;
            margin-bottom: 8px;
        }
        
        .form-label i {
            margin-right: 8px;
            color: #2563eb;
        }
        
        .btn-save {
            width: 100%;
            border-radius: 12px;
            padding: 14px;
            font-weight: 600;
            font-size: 16px;
            background: linear-gradient(135deg, #10b981, #059669);
            border: none;
            transition: all 0.3s ease;
        }
        
        .btn-save:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(16, 185, 129, 0.3);
            background: linear-gradient(135deg, #059669, #047857);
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
        
        .info-text {
            font-size: 12px;
            color: #6c757d;
            margin-top: 5px;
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
            <a href="${pageContext.request.contextPath}/liste-enseignants" class="btn btn-outline-primary">
                <i class="bi bi-arrow-left"></i> Retour à la liste
            </a>
        </div>
        
        <div class="form-card">
            <div class="card-header-custom">
                <h2><i class="bi bi-person-plus-fill"></i> Ajouter Enseignant</h2>
                <p>Ajouter un nouvel enseignant à la plateforme</p>
            </div>
            
            <div class="card-body-custom">
                
                <c:if test="${not empty erreur}">
                    <div class="alert alert-danger">
                        <i class="bi bi-exclamation-triangle-fill"></i> ${erreur}
                    </div>
                </c:if>
                
                <form action="${pageContext.request.contextPath}/ajouter-enseignant" method="post">
                    
                    <!-- TAUX HORAIRE -->
                    <div class="mb-3">
                        <label class="form-label">
                            <i class="bi bi-clock-history"></i> Taux Horaire (FCFA) <span class="required-star">*</span>
                        </label>
                        <input type="number" step="0.01" name="txHoraire" class="form-control" placeholder="Ex: 5000" required>
                        <div class="info-text">Taux horaire de l'enseignant en FCFA</div>
                    </div>
                    
                    <div class="row">
                        <!-- NOM -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">
                                <i class="bi bi-person"></i> Nom <span class="required-star">*</span>
                            </label>
                            <input type="text" name="nom" class="form-control" placeholder="Entrez le nom" required>
                        </div>
                        
                        <!-- PRÉNOM -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">
                                <i class="bi bi-person"></i> Prénom <span class="required-star">*</span>
                            </label>
                            <input type="text" name="pnom" class="form-control" placeholder="Entrez le prénom" required>
                        </div>
                    </div>
                    
                    <div class="row">
                        <!-- TÉLÉPHONE -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">
                                <i class="bi bi-telephone"></i> Téléphone <span class="required-star">*</span>
                            </label>
                            <input type="tel" name="tel" class="form-control" placeholder="77 123 45 67" required>
                        </div>
                        
                        <!-- EMAIL UTILISATEUR - MENU DÉROULANT -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">
                                <i class="bi bi-envelope"></i> Email Utilisateur <span class="required-star">*</span>
                            </label>
                            <select name="emailUtilisateur" class="form-select" required>
                                <option value="">-- Sélectionner un utilisateur --</option>
                                <c:forEach var="user" items="${listeUtilisateurs}">
                                    <option value="${user.email}">${user.email} (${user.nom} ${user.prenom})</option>
                                </c:forEach>
                            </select>
                            <div class="info-text">Sélectionnez l'utilisateur associé à l'enseignant</div>
                        </div>
                    </div>
                    
                    <div class="row">
                        <!-- DÉPARTEMENT -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">
                                <i class="bi bi-building"></i> Département <span class="required-star">*</span>
                            </label>
                            <select name="libelleDepartement" class="form-select" required>
                                <option value="">-- Sélectionner un département --</option>
                                <c:forEach var="dept" items="${listeDepartements}">
                                    <option value="${dept.nom}">${dept.nom}</option>
                                </c:forEach>
                            </select>
                            <div class="info-text">Sélectionnez le département de l'enseignant</div>
                        </div>
                        
                        <!-- GRADE -->
                        <div class="col-md-6 mb-3">
                            <label class="form-label">
                                <i class="bi bi-star"></i> Grade <span class="required-star">*</span>
                            </label>
                            <select name="grade" class="form-select" required>
                                <option value="">-- Choisir un grade --</option>
                                <option value="DOCTEUR">🎓 Docteur</option>
                                <option value="MAITRE_CONFERENCE">📖 Maître de Conférence</option>
                                <option value="PROFESSEUR">👨‍🏫 Professeur</option>
                                <option value="ASSISTANT">👨‍🎓 Assistant</option>
                                <option value="VACATAIRE">📅 Vacataire</option>
                            </select>
                        </div>
                    </div>
                    
                    <!-- STATUT -->
                    <div class="mb-4">
                        <label class="form-label">
                            <i class="bi bi-toggle-on"></i> Statut <span class="required-star">*</span>
                        </label>
                        <select name="statut" class="form-select" required>
                            <option value="">-- Choisir un statut --</option>
                            <option value="PERMANENT">🏛️ Permanent</option>
                            <option value="TEMPORAIRE">⏳ Temporaire</option>
                            <option value="VACATAIRE">📅 Vacataire</option>
                            <option value="STAGIAIRE">📚 Stagiaire</option>
                        </select>
                        <div class="info-text">Statut de l'enseignant dans l'établissement</div>
                    </div>
                    
                    <button type="submit" class="btn btn-success btn-save">
                        <i class="bi bi-check-circle-fill"></i> Enregistrer l'enseignant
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
        
        if (txHoraire <= 0) {
            e.preventDefault();
            alert('Le taux horaire doit être supérieur à 0');
            return false;
        }
        
        if (tel.length < 9) {
            e.preventDefault();
            alert('Le numéro de téléphone doit contenir au moins 9 chiffres');
            return false;
        }
        
        return true;
    });
</script>

</body>
</html>