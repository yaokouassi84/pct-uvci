<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Modifier le Semestre</title>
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
            max-width: 800px;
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
        
        /* Style pour l'affichage des détails */
        .details-section {
            background-color: #f8f9fa;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 25px;
        }
        
        .details-title {
            font-size: 18px;
            font-weight: 600;
            color: #333;
            margin-bottom: 15px;
            padding-bottom: 10px;
            border-bottom: 2px solid #667eea;
        }
        
        .detail-item {
            display: flex;
            padding: 10px 0;
            border-bottom: 1px solid #e0e0e0;
        }
        
        .detail-label {
            flex: 1;
            font-weight: 600;
            color: #555;
        }
        
        .detail-value {
            flex: 2;
            color: #333;
        }
        
        .detail-value .badge {
            background-color: #667eea;
            color: white;
            padding: 4px 8px;
            border-radius: 20px;
            font-size: 12px;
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
            background-color: #f8f9fa;
        }
        
        input[type="text"]:focus,
        input[type="number"]:focus {
            outline: none;
            border-color: #667eea;
            background-color: white;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        
        input:read-only {
            background-color: #e9ecef;
            cursor: not-allowed;
        }
        
        .form-actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }
        
        .btn-update {
            flex: 1;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 12px 20px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        
        .btn-update:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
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
        }
        
        .btn-cancel:hover {
            background-color: #5a6268;
        }
        
        .btn-delete {
            background-color: #dc3545;
            color: white;
            padding: 12px 20px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        
        .btn-delete:hover {
            background-color: #c82333;
        }
        
        .message {
            padding: 12px;
            margin-bottom: 20px;
            border-radius: 8px;
            text-align: center;
        }
        
        .error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        .success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .info {
            background-color: #d1ecf1;
            color: #0c5460;
            border: 1px solid #bee5eb;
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
        
        .separator {
            margin: 20px 0;
            text-align: center;
            position: relative;
        }
        
        .separator::before,
        .separator::after {
            content: '';
            position: absolute;
            top: 50%;
            width: 45%;
            height: 1px;
            background-color: #e0e0e0;
        }
        
        .separator::before {
            left: 0;
        }
        
        .separator::after {
            right: 0;
        }
        
        .separator span {
            background-color: white;
            padding: 0 10px;
            color: #999;
            font-size: 12px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>✏️ Modifier le Semestre</h1>
            <p>Consultez les détails et modifiez les informations</p>
        </div>
        
        <div class="content">
            <c:if test="${not empty message}">
                <div class="message ${typeMessage}">
                    ${message}
                </div>
            </c:if>
            
            <!-- Section Détails -->
            <div class="details-section">
                <div class="details-title">
                    📋 Détails du Semestre
                </div>
                
                <div class="detail-item">
                    <div class="detail-label">ID du Semestre :</div>
                    <div class="detail-value">
                        <span class="badge">${semestre.idSem}</span>
                    </div>
                </div>
                
                <div class="detail-item">
                    <div class="detail-label">Libellé actuel :</div>
                    <div class="detail-value">
                        <strong>${semestre.libelleSemestre}</strong>
                    </div>
                </div>
                
                <div class="detail-item">
                    <div class="detail-label">Statut :</div>
                    <div class="detail-value">
                        <span style="color: #28a745;">✓ Actif</span>
                    </div>
                </div>
            </div>
            
            <div class="separator">
                <span>FORMULAIRE DE MODIFICATION</span>
            </div>
            
            <!-- Formulaire de modification -->
            <form action="ModifierSemestreServlet" method="post">
                <input type="hidden" name="idSem" value="${semestre.idSem}">
                
                <div class="form-group">
                    <label for="idSem">
                        <i>🔢</i> ID du Semestre <span class="required">*</span>
                    </label>
                    <input type="number" 
                           id="idSem" 
                           name="idSemDisplay" 
                           value="${semestre.idSem}"
                           readonly
                           disabled>
                    <div class="info-text">⚠️ L'ID ne peut pas être modifié</div>
                </div>
                
                <div class="form-group">
                    <label for="libelleSemestre">
                        <i>📖</i> Libellé du Semestre <span class="required">*</span>
                    </label>
                    <input type="text" 
                           id="libelleSemestre" 
                           name="libelleSemestre" 
                           value="${semestre.libelleSemestre}"
                           required 
                           placeholder="Ex: Semestre 1, Semestre 2...">
                    <div class="info-text">Modifiez le nom du semestre si nécessaire</div>
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn-update">
                        💾 Mettre à jour
                    </button>
                    <a href="ListerSemestresServlet" class="btn-cancel">
                        ❌ Annuler
                    </a>
                    <a href="SupprimerSemestreServlet?id=${semestre.idSem}" 
                       class="btn-delete"
                       onclick="return confirm('Êtes-vous sûr de vouloir supprimer ce semestre ?')">
                        🗑️ Supprimer
                    </a>
                </div>
            </form>
        </div>
    </div>
    
    <script>
        // Validation du formulaire côté client
        document.querySelector('form').addEventListener('submit', function(e) {
            var libelle = document.getElementById('libelleSemestre').value.trim();
            
            if (libelle === '') {
                e.preventDefault();
                alert('Veuillez saisir un libellé pour le semestre');
                return false;
            }
            
            if (libelle.length < 3) {
                e.preventDefault();
                alert('Le libellé doit contenir au moins 3 caractères');
                return false;
            }
            
            return true;
        });
    </script>
</body>
</html>