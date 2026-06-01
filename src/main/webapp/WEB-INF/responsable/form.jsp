<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Créer Utilisateur - PCT Administration</title>
    
    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <style>
        body {
            background: #f4f7fc;
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        
        /* CONTENEUR */
        .page-container {
            padding: 40px 15px;
            flex: 1;
        }
        
        /* FORMULAIRE */
        .form-container {
            max-width: 700px;
            margin: auto;
        }
        
        /* CARD */
        .form-card {
            background: white;
            border: none;
            border-radius: 25px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(15, 23, 42, 0.08);
        }
        
        /* HEADER */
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
        
        /* BODY */
        .card-body-custom {
            padding: 35px;
        }
        
        /* INPUTS */
        .form-control,
        .form-select {
            border-radius: 12px;
            padding: 12px 15px;
            border: 1.5px solid #e2e8f0;
            transition: all 0.3s ease;
        }
        
        .form-control:focus,
        .form-select:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.15);
        }
        
        /* LABEL */
        .form-label {
            color: #1e293b;
            font-weight: 600;
            margin-bottom: 8px;
        }
        
        .form-label i {
            margin-right: 6px;
            color: #2563eb;
        }
        
        /* BOUTONS */
        .btn-save {
            width: 100%;
            border-radius: 12px;
            padding: 14px;
            font-weight: 600;
            font-size: 16px;
            background: linear-gradient(135deg, #10b981, #059669);
            border: none;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        
        .btn-save:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(16, 185, 129, 0.3);
            background: linear-gradient(135deg, #059669, #047857);
        }
        
        .btn-home {
            border-radius: 12px;
            padding: 10px 20px;
        }
        
        /* ALERT */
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
            background: #ecfdf5;
            color: #059669;
            border-left: 4px solid #10b981;
        }
        
        /* REQUIRED STAR */
        .required-star {
            color: #dc2626;
            margin-left: 4px;
        }
        
        /* PASSWORD VALIDATION */
        .password-strength {
            margin-top: 8px;
            font-size: 12px;
        }
        
        .strength-weak { color: #dc2626; }
        .strength-medium { color: #f59e0b; }
        .strength-strong { color: #10b981; }
        
        /* ANIMATION */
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
        
        /* Badges pour les rôles */
        .role-badge {
            display: inline-block;
            width: 100%;
            text-align: left;
        }
        
        .role-option {
            padding: 8px 0;
        }
    </style>
</head>
<body>

<!-- Inclusion de la navbar -->
<%@ include file="navbar.jsp" %>

<!-- CONTENU -->
<div class="page-container">
    <div class="form-container">
        
        <!-- RETOUR ACCUEIL -->
        <div class="mb-3">
            <a href="${pageContext.request.contextPath}/accueil-sec" class="btn btn-outline-primary btn-home">
                <i class="bi bi-house-door-fill"></i> Accueil
            </a>
        </div>
        
        <!-- CARD FORMULAIRE -->
        <div class="form-card">
            
            <!-- HEADER -->
            <div class="card-header-custom">
                <h2>
                    <i class="bi bi-person-plus-fill"></i>
                    Créer Utilisateur
                </h2>
                <p>Ajouter un nouvel utilisateur à la plateforme</p>
            </div>
            
            <!-- BODY -->
            <div class="card-body-custom">
                
                <!-- MESSAGE D'ERREUR -->
                <c:if test="${not empty erreur}">
                    <div class="alert alert-danger">
                        <i class="bi bi-exclamation-triangle-fill"></i>
                        ${erreur}
                    </div>
                </c:if>
                
                <!-- MESSAGE DE SUCCÈS -->
                <c:if test="${not empty success}">
                    <div class="alert alert-success">
                        <i class="bi bi-check-circle-fill"></i>
                        ${success}
                    </div>
                </c:if>
                
                <!-- FORMULAIRE -->
                <form id="userForm" action="${pageContext.request.contextPath}/create-user" method="post">
                    
                    <!-- NOM -->
                    <div class="mb-3">
                        <label class="form-label">
                            <i class="bi bi-person-badge"></i> Nom <span class="required-star">*</span>
                        </label>
                        <input type="text" 
                               name="nom" 
                               class="form-control" 
                               placeholder="Entrez le nom"
                               value="${param.nom}"
                               required>
                    </div>
                    
                    <!-- PRÉNOM -->
                    <div class="mb-3">
                        <label class="form-label">
                            <i class="bi bi-person"></i> Prénom <span class="required-star">*</span>
                        </label>
                        <input type="text" 
                               name="prenom" 
                               class="form-control" 
                               placeholder="Entrez le prénom"
                               value="${param.prenom}"
                               required>
                    </div>
                    
                    <!-- EMAIL -->
                    <div class="mb-3">
                        <label class="form-label">
                            <i class="bi bi-envelope"></i> Email <span class="required-star">*</span>
                        </label>
                        <input type="email" 
                               name="email" 
                               class="form-control" 
                               placeholder="exemple@email.com"
                               value="${param.email}"
                               required>
                    </div>
                    
                    <!-- RÔLE - 3 options seulement -->
                    <div class="mb-3">
                        <label class="form-label">
                            <i class="bi bi-shield-lock"></i> Rôle <span class="required-star">*</span>
                        </label>
                        <select name="role" class="form-select" required>
                            <option value="">-- Choisir un rôle --</option>
                            <option value="RESPONSABLE" ${param.role == 'RESPONSABLE' ? 'selected' : ''}>
                                📊 Responsable
                            </option>
                            <option value="ENSEIGNANT" ${param.role == 'ENSEIGNANT' ? 'selected' : ''}>
                                📚 Enseignant
                            </option>
                            <option value="SECRETAIRE" ${param.role == 'SECRETAIRE' ? 'selected' : ''}>
                                📝 Secrétaire
                            </option>
                        </select>
                    </div>
                    
                    <!-- MOT DE PASSE -->
                    <div class="mb-3">
                        <label class="form-label">
                            <i class="bi bi-key"></i> Mot de passe <span class="required-star">*</span>
                        </label>
                        <input type="password" 
                               name="motdepasse" 
                               id="motdepasse"
                               class="form-control" 
                               placeholder="Entrez le mot de passe (min. 6 caractères)"
                               required>
                        <div class="password-strength" id="passwordStrength"></div>
                    </div>
                    
                    <!-- CONFIRMER MOT DE PASSE -->
                    <div class="mb-3">
                        <label class="form-label">
                            <i class="bi bi-check-circle"></i> Confirmer mot de passe <span class="required-star">*</span>
                        </label>
                        <input type="password" 
                               name="confirmer" 
                               id="confirmer"
                               class="form-control" 
                               placeholder="Confirmez le mot de passe"
                               required>
                    </div>
                    
                    <!-- DESCRIPTION -->
                    <div class="mb-4">
                        <label class="form-label">
                            <i class="bi bi-file-text"></i> Description
                        </label>
                        <textarea name="description" 
                                  rows="3" 
                                  class="form-control" 
                                  placeholder="Informations supplémentaires sur l'utilisateur...">${param.description}</textarea>
                    </div>
                    
                    <!-- BOUTON ENREGISTRER -->
                    <button type="submit" class="btn btn-success btn-save" id="submitBtn">
                        <i class="bi bi-check-circle-fill"></i>
                        Créer utilisateur
                    </button>
                    
                </form>
            </div>
        </div>
    </div>
</div>

<!-- Inclusion du footer -->
<%@ include file="footer.jsp" %>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // Validation des mots de passe
    const form = document.getElementById('userForm');
    const mdp = document.getElementById('motdepasse');
    const cmdp = document.getElementById('confirmer');
    const submitBtn = document.getElementById('submitBtn');
    const passwordStrength = document.getElementById('passwordStrength');
    
    // Vérification de la force du mot de passe
    function checkPasswordStrength(password) {
        let strength = 0;
        
        if (password.length >= 6) strength++;
        if (password.length >= 10) strength++;
        if (password.match(/[a-z]/) && password.match(/[A-Z]/)) strength++;
        if (password.match(/[0-9]/)) strength++;
        if (password.match(/[^a-zA-Z0-9]/)) strength++;
        
        if (password.length === 0) {
            passwordStrength.innerHTML = '';
            return;
        }
        
        if (strength <= 2) {
            passwordStrength.innerHTML = '<span class="strength-weak">🔴 Mot de passe faible</span>';
        } else if (strength <= 4) {
            passwordStrength.innerHTML = '<span class="strength-medium">🟠 Mot de passe moyen</span>';
        } else {
            passwordStrength.innerHTML = '<span class="strength-strong">🟢 Mot de passe fort</span>';
        }
    }
    
    mdp.addEventListener('input', function() {
        checkPasswordStrength(this.value);
    });
    
    form.addEventListener('submit', function(e) {
        if (mdp.value !== cmdp.value) {
            e.preventDefault();
            alert('❌ Les mots de passe ne correspondent pas !');
            cmdp.style.borderColor = '#dc2626';
            cmdp.focus();
            return false;
        }
        
        if (mdp.value.length < 6) {
            e.preventDefault();
            alert('❌ Le mot de passe doit contenir au moins 6 caractères !');
            mdp.style.borderColor = '#dc2626';
            mdp.focus();
            return false;
        }
        
        submitBtn.disabled = true;
        submitBtn.innerHTML = '<i class="bi bi-hourglass-split"></i> Création en cours...';
        
        return true;
    });
    
    cmdp.addEventListener('input', function() {
        if (mdp.value === cmdp.value) {
            cmdp.style.borderColor = '#10b981';
        } else {
            cmdp.style.borderColor = '#e2e8f0';
        }
    });
    
    mdp.addEventListener('input', function() {
        mdp.style.borderColor = '#e2e8f0';
    });
    
    document.addEventListener('DOMContentLoaded', function() {
        document.querySelector('input[name="nom"]').focus();
    });
</script>

</body>
</html>