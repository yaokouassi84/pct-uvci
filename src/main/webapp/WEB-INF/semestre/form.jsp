<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ajouter un Semestre</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }
        
        .container {
            max-width: 600px;
            margin: 0 auto;
            background-color: white;
            border-radius: 15px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            overflow: hidden;
            animation: fadeIn 0.5s ease-in;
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
        
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }
        
        .header h1 {
            font-size: 28px;
            margin-bottom: 5px;
        }
        
        .header p {
            opacity: 0.9;
            font-size: 14px;
        }
        
        .content {
            padding: 30px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
            font-size: 14px;
        }
        
        label i {
            margin-right: 8px;
            color: #667eea;
        }
        
        input[type="text"],
        input[type="number"] {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s;
            font-family: inherit;
        }
        
        input[type="text"]:focus,
        input[type="number"]:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        
        .form-actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }
        
        .btn-submit {
            flex: 1;
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
            color: white;
            padding: 12px 20px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        
        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(40, 167, 69, 0.4);
        }
        
        .btn-cancel {
            flex: 1;
            background-color: #6c757d;
            color: white;
            padding: 12px 20px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            text-align: center;
            transition: background-color 0.3s;
            display: inline-block;
        }
        
        .btn-cancel:hover {
            background-color: #5a6268;
        }
        
        .message {
            padding: 12px;
            margin-bottom: 20px;
            border-radius: 8px;
            text-align: center;
            animation: slideDown 0.3s ease-out;
        }
        
        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        .error {
            background-color: #f8d7da;
            color: #721c24;
            border-left: 4px solid #dc3545;
        }
        
        .success {
            background-color: #d4edda;
            color: #155724;
            border-left: 4px solid #28a745;
        }
        
        .info {
            background-color: #d1ecf1;
            color: #0c5460;
            border-left: 4px solid #17a2b8;
        }
        
        .required {
            color: #dc3545;
            margin-left: 5px;
        }
        
        .info-text {
            font-size: 12px;
            color: #6c757d;
            margin-top: 5px;
        }
        
        /* Loader animation */
        .loader {
            display: none;
            width: 20px;
            height: 20px;
            border: 2px solid white;
            border-radius: 50%;
            border-top: 2px solid transparent;
            animation: spin 0.6s linear infinite;
            margin-left: 10px;
        }
        
        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
        
        .btn-submit:disabled {
            opacity: 0.6;
            cursor: not-allowed;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>📝 Ajouter un Semestre</h1>
            <p>Remplissez le formulaire pour ajouter un nouveau semestre</p>
        </div>
        
        <div class="content">
            <!-- Affichage des messages -->
            <c:if test="${not empty message}">
                <div class="message ${typeMessage}">
                    <c:choose>
                        <c:when test="${typeMessage == 'success'}">✅</c:when>
                        <c:when test="${typeMessage == 'error'}">❌</c:when>
                        <c:otherwise>ℹ️</c:otherwise>
                    </c:choose>
                    ${message}
                </div>
            </c:if>
            
            <form id="semestreForm" action="AjouterSemestreServlet" method="post">
                <div class="form-group">
                    <label for="idSem">
                        <i>🔢</i> ID du Semestre <span class="required">*</span>
                    </label>
                    <input type="number" 
                           id="idSem" 
                           name="idSem" 
                           required 
                           placeholder="Ex: 1, 2, 3..."
                           min="1"
                           autocomplete="off">
                    <div class="info-text">L'ID doit être unique et ne peut pas être modifié</div>
                </div>
                
                <div class="form-group">
                    <label for="libelleSemestre">
                        <i>📖</i> Libellé du Semestre <span class="required">*</span>
                    </label>
                    <input type="text" 
                           id="libelleSemestre" 
                           name="libelleSemestre" 
                           required 
                           placeholder="Ex: Semestre 1, Semestre 2..."
                           autocomplete="off">
                    <div class="info-text">Entrez le nom complet du semestre (minimum 3 caractères)</div>
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn-submit" id="submitBtn">
                        ✅ Enregistrer
                        <span class="loader"></span>
                    </button>
                    <a href="ListerSemestresServlet" class="btn-cancel">
                        ❌ Annuler
                    </a>
                </div>
            </form>
        </div>
    </div>
    
    <script>
        // Validation du formulaire côté client
        document.getElementById('semestreForm').addEventListener('submit', function(e) {
            const idSem = document.getElementById('idSem');
            const libelle = document.getElementById('libelleSemestre');
            const submitBtn = document.getElementById('submitBtn');
            
            let hasError = false;
            let errorMessage = '';
            
            // Validation ID
            if (!idSem.value || idSem.value <= 0) {
                errorMessage += '- L\'ID doit être un nombre positif\n';
                idSem.style.borderColor = '#dc3545';
                hasError = true;
            } else {
                idSem.style.borderColor = '#e0e0e0';
            }
            
            // Validation libellé
            if (!libelle.value.trim()) {
                errorMessage += '- Le libellé est obligatoire\n';
                libelle.style.borderColor = '#dc3545';
                hasError = true;
            } else if (libelle.value.trim().length < 3) {
                errorMessage += '- Le libellé doit contenir au moins 3 caractères\n';
                libelle.style.borderColor = '#dc3545';
                hasError = true;
            } else {
                libelle.style.borderColor = '#e0e0e0';
            }
            
            if (hasError) {
                e.preventDefault();
                alert('❌ Veuillez corriger les erreurs suivantes :\n\n' + errorMessage);
                return false;
            }
            
            // Désactiver le bouton et afficher le loader
            submitBtn.disabled = true;
            submitBtn.style.opacity = '0.7';
            document.querySelector('.loader').style.display = 'inline-block';
            
            return true;
        });
        
        // Réinitialiser le bouton si l'utilisateur revient en arrière
        window.addEventListener('pageshow', function() {
            const submitBtn = document.getElementById('submitBtn');
            if (submitBtn) {
                submitBtn.disabled = false;
                submitBtn.style.opacity = '1';
                const loader = document.querySelector('.loader');
                if (loader) {
                    loader.style.display = 'none';
                }
            }
        });
        
        // Effacer les messages après 5 secondes
        setTimeout(function() {
            const messageDiv = document.querySelector('.message');
            if (messageDiv) {
                messageDiv.style.opacity = '0';
                setTimeout(function() {
                    if (messageDiv) {
                        messageDiv.style.display = 'none';
                    }
                }, 500);
            }
        }, 5000);
        
        // Focus automatique sur le premier champ - CORRIGÉ
        document.addEventListener('DOMContentLoaded', function() {
            const idSemField = document.getElementById('idSem');
            if (idSemField) {
                idSemField.focus();
            }
        });
    </script>
</body>
</html>