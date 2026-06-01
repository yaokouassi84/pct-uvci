<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modifier Département - PCT</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #0b0f1a 0%, #1a1f2e 100%);
            min-height: 100vh;
            padding: 30px;
        }
        
        .container {
            max-width: 700px;
            margin: 0 auto;
        }
        
        .card {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
            animation: fadeIn 0.5s ease-out;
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
        
        .card-header {
            background: linear-gradient(135deg, #f59e0b, #d97706);
            color: white;
            padding: 30px;
            text-align: center;
        }
        
        .card-header h1 {
            font-size: 28px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
        }
        
        .card-header p {
            margin-top: 10px;
            opacity: 0.9;
        }
        
        .card-body {
            padding: 35px;
        }
        
        .form-group {
            margin-bottom: 25px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #374151;
        }
        
        label i {
            margin-right: 8px;
            color: #f59e0b;
        }
        
        input[type="text"],
        textarea {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e5e7eb;
            border-radius: 12px;
            font-size: 14px;
            transition: all 0.3s;
            outline: none;
        }
        
        input:focus,
        textarea:focus {
            border-color: #f59e0b;
            box-shadow: 0 0 0 3px rgba(245, 158, 11, 0.1);
        }
        
        input[readonly] {
            background: #f3f4f6;
            cursor: not-allowed;
        }
        
        textarea {
            resize: vertical;
            min-height: 100px;
        }
        
        .required {
            color: #ef4444;
            margin-left: 4px;
        }
        
        .info-text {
            font-size: 12px;
            color: #6b7280;
            margin-top: 5px;
        }
        
        .form-actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }
        
        .btn-update {
            flex: 1;
            background: linear-gradient(135deg, #f59e0b, #d97706);
            color: white;
            padding: 14px;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .btn-update:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(245, 158, 11, 0.3);
        }
        
        .btn-cancel {
            flex: 1;
            background: #6b7280;
            color: white;
            padding: 14px;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            text-align: center;
            transition: all 0.3s;
        }
        
        .btn-cancel:hover {
            background: #4b5563;
        }
        
        .alert {
            padding: 15px;
            border-radius: 12px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .alert-danger {
            background: #fef2f2;
            color: #dc2626;
            border-left: 4px solid #dc2626;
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
            width: 35%;
            height: 1px;
            background: #e5e7eb;
        }
        
        .separator::before { left: 0; }
        .separator::after { right: 0; }
        
        .separator span {
            background: white;
            padding: 0 15px;
            color: #9ca3af;
            font-size: 12px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="card">
            <div class="card-header">
                <h1>
                    <span>✏️</span>
                    Modifier le département
                </h1>
                <p>Modifiez les informations du département</p>
            </div>
            
            <div class="card-body">
                
                <c:if test="${not empty erreur}">
                    <div class="alert alert-danger">
                        <span>⚠️</span>
                        <span>${erreur}</span>
                    </div>
                </c:if>
                
                <!-- Formulaire de modification -->
                <form action="${pageContext.request.contextPath}/modifier-departement" method="post">
                    
                    <input type="hidden" name="idDep" value="${departement.idDep}">
                    
                    <div class="form-group">
                        <label>
                            <i>🔢</i> ID du département
                        </label>
                        <input type="text" 
                               value="${departement.idDep}"
                               readonly>
                        <div class="info-text">⚠️ L'ID ne peut pas être modifié</div>
                    </div>
                    
                    <div class="form-group">
                        <label>
                            <i>📛</i> Nom du département <span class="required">*</span>
                        </label>
                        <input type="text" 
                               name="nom" 
                               value="${departement.nom}"
                               required>
                    </div>
                    
                    <div class="form-group">
                        <label>
                            <i>📝</i> Description
                        </label>
                        <textarea name="description">${departement.description}</textarea>
                        <div class="info-text">Description facultative</div>
                    </div>
                    
                    <div class="form-actions">
                        <button type="submit" class="btn-update">
                            💾 Mettre à jour
                        </button>
                        <a href="${pageContext.request.contextPath}/liste-departements" class="btn-cancel">
                            ❌ Annuler
                        </a>
                    </div>
                    
                </form>
            </div>
        </div>
    </div>
</body>
</html>