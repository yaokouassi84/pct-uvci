<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestion des Semestres</title>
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
            max-width: 1400px;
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
            padding: 25px 30px;
        }
        
        .header h1 {
            font-size: 28px;
            margin-bottom: 5px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .header p {
            opacity: 0.9;
            font-size: 14px;
        }
        
        .content {
            padding: 30px;
        }
        
        .btn-ajouter {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
            color: white;
            padding: 12px 24px;
            margin-bottom: 25px;
            text-decoration: none;
            border-radius: 8px;
            transition: all 0.3s;
            border: none;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
        }
        
        .btn-ajouter:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(40,167,69,0.3);
        }
        
        .table-wrapper {
            overflow-x: auto;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
        }
        
        th {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 15px;
            text-align: left;
            font-weight: 600;
            font-size: 14px;
        }
        
        td {
            border-bottom: 1px solid #e0e0e0;
            padding: 15px;
            vertical-align: middle;
        }
        
        tr:last-child td {
            border-bottom: none;
        }
        
        tr:hover {
            background-color: #f8f9ff;
            transition: background-color 0.3s;
        }
        
        .actions {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }
        
        .btn-modifier {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            background-color: #2196F3;
            color: white;
            padding: 6px 12px;
            text-decoration: none;
            border-radius: 5px;
            transition: all 0.3s;
            font-size: 12px;
            font-weight: 500;
        }
        
        .btn-modifier:hover {
            background-color: #0b7dda;
            transform: translateY(-1px);
            box-shadow: 0 2px 5px rgba(33,150,243,0.3);
        }
        
        .btn-editer {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            background-color: #FF9800;
            color: white;
            padding: 6px 12px;
            text-decoration: none;
            border-radius: 5px;
            transition: all 0.3s;
            font-size: 12px;
            font-weight: 500;
        }
        
        .btn-editer:hover {
            background-color: #e68900;
            transform: translateY(-1px);
            box-shadow: 0 2px 5px rgba(255,152,0,0.3);
        }
        
        .btn-details {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            background-color: #17a2b8;
            color: white;
            padding: 6px 12px;
            text-decoration: none;
            border-radius: 5px;
            transition: all 0.3s;
            font-size: 12px;
            font-weight: 500;
        }
        
        .btn-details:hover {
            background-color: #138496;
            transform: translateY(-1px);
            box-shadow: 0 2px 5px rgba(23,162,184,0.3);
        }
        
        .btn-supprimer {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            background-color: #dc3545;
            color: white;
            padding: 6px 12px;
            text-decoration: none;
            border-radius: 5px;
            transition: all 0.3s;
            font-size: 12px;
            font-weight: 500;
            cursor: pointer;
        }
        
        .btn-supprimer:hover {
            background-color: #c82333;
            transform: translateY(-1px);
            box-shadow: 0 2px 5px rgba(220,53,69,0.3);
        }
        
        .id-badge {
            background-color: #667eea;
            color: white;
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            display: inline-block;
        }
        
        .message {
            padding: 15px 20px;
            margin-bottom: 25px;
            border-radius: 8px;
            display: flex;
            align-items: center;
            gap: 10px;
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
        
        .succes, .success {
            background-color: #d4edda;
            color: #155724;
            border-left: 4px solid #28a745;
        }
        
        .erreur, .error {
            background-color: #f8d7da;
            color: #721c24;
            border-left: 4px solid #dc3545;
        }
        
        .info {
            background-color: #d1ecf1;
            color: #0c5460;
            border-left: 4px solid #17a2b8;
        }
        
        .empty-row {
            text-align: center;
            padding: 60px 20px;
        }
        
        .empty-icon {
            font-size: 48px;
            margin-bottom: 15px;
            opacity: 0.5;
        }
        
        .footer {
            background-color: #f8f9fa;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 10px;
            border-top: 1px solid #e0e0e0;
            font-size: 13px;
            color: #666;
        }
        
        .stats {
            display: flex;
            gap: 20px;
        }
        
        .stat-item {
            display: flex;
            align-items: center;
            gap: 5px;
        }
        
        .stat-number {
            font-weight: 700;
            color: #667eea;
            font-size: 16px;
        }
        
        /* Animation pour les lignes */
        tbody tr {
            animation: fadeInRow 0.3s ease-out;
            animation-fill-mode: both;
        }
        
        @keyframes fadeInRow {
            from {
                opacity: 0;
                transform: translateX(-10px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }
        
        /* Délai progressif pour chaque ligne */
        tbody tr:nth-child(1) { animation-delay: 0.05s; }
        tbody tr:nth-child(2) { animation-delay: 0.10s; }
        tbody tr:nth-child(3) { animation-delay: 0.15s; }
        tbody tr:nth-child(4) { animation-delay: 0.20s; }
        tbody tr:nth-child(5) { animation-delay: 0.25s; }
        tbody tr:nth-child(6) { animation-delay: 0.30s; }
        tbody tr:nth-child(7) { animation-delay: 0.35s; }
        tbody tr:nth-child(8) { animation-delay: 0.40s; }
        tbody tr:nth-child(9) { animation-delay: 0.45s; }
        tbody tr:nth-child(10) { animation-delay: 0.50s; }
        
        /* Tooltip personnalisé */
        [title] {
            position: relative;
        }
        
        @media (max-width: 768px) {
            .content {
                padding: 20px;
            }
            
            .actions {
                flex-direction: column;
                gap: 5px;
            }
            
            .btn-modifier, .btn-editer, .btn-details, .btn-supprimer {
                justify-content: center;
            }
            
            th, td {
                padding: 10px;
            }
            
            .footer {
                flex-direction: column;
                text-align: center;
            }
            
            .stats {
                justify-content: center;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>
                <span>📚</span> Gestion des Semestres
            </h1>
            <p>Gérez efficacement tous les semestres de votre établissement</p>
        </div>
        
        <div class="content">
            <c:if test="${not empty message}">
                <div class="message ${typeMessage}">
                    <span>
                        <c:choose>
                            <c:when test="${typeMessage == 'succes' or typeMessage == 'success'}">✅</c:when>
                            <c:when test="${typeMessage == 'erreur' or typeMessage == 'error'}">❌</c:when>
                            <c:otherwise>ℹ️</c:otherwise>
                        </c:choose>
                    </span>
                    <span>${message}</span>
                </div>
                
                <!-- Auto-hide message after 5 seconds -->
                <script>
                    setTimeout(function() {
                        const msg = document.querySelector('.message');
                        if (msg) {
                            msg.style.opacity = '0';
                            setTimeout(function() {
                                if (msg) msg.style.display = 'none';
                            }, 500);
                        }
                    }, 5000);
                </script>
            </c:if>
            
            <a href="form-semestre" class="btn-ajouter">
                <span>➕</span> Ajouter un semestre
            </a>
            
            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>ID</th>
                            <th>Libellé du Semestre</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty semestres}">
                                <tr>
                                    <td colspan="4" class="empty-row">
                                        <div class="empty-icon">📭</div>
                                        <div>Aucun semestre trouvé</div>
                                        <small>Cliquez sur "Ajouter un semestre" pour commencer</small>
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach items="${semestres}" var="semestre" varStatus="status">
                                    <tr>
                                        <td style="width: 50px;">${status.count}</td>
                                        <td style="width: 80px;">
                                            <span class="id-badge">${semestre.idSem}</span>
                                        </td>
                                        <td>
                                            <strong>${semestre.libelleSemestre}</strong>
                                        </td>
                                        <td style="width: 380px;">
                                            <div class="actions">
                                                <a href="ModifierSemestreServlet?id=${semestre.idSem}" 
                                                   class="btn-modifier"
                                                   title="Modifier le semestre">
                                                    ✏️ Modifier
                                                </a>
                                                
                                                
                                                
                                                
                                                
                                                <a href="SupprimerSemestreServlet?id=${semestre.idSem}" 
                                                   class="btn-supprimer"
                                                   title="Supprimer le semestre"
                                                   onclick="return confirmSuppression('${semestre.libelleSemestre}')">
                                                    🗑️ Supprimer
                                                </a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
        
        <div class="footer">
            <div class="stats">
                <div class="stat-item">
                    <span>📊</span>
                    <span>Total semestres :</span>
                    <span class="stat-number">${fn:length(semestres)}</span>
                </div>
                <div class="stat-item">
                    <span>🟢</span>
                    <span>Actifs :</span>
                    <span class="stat-number">${fn:length(semestres)}</span>
                </div>
            </div>
            <div>
                <small>© 2024 - Gestion des Semestres | Dernière mise à jour</small>
            </div>
        </div>
    </div>
    
    <script>
    // Fonction de confirmation pour la suppression
    function confirmSuppression(libelle) {
        return confirm("⚠️ Confirmation de suppression\n\nÊtes-vous sûr de vouloir supprimer le semestre \"" + libelle + "\" ?\n\nCette action est irréversible.");
    }
    
    // Animation simple au chargement
    document.addEventListener('DOMContentLoaded', function() {
        console.log('📚 Page de gestion des semestres chargée avec succès');
        console.log('Nombre de semestres affichés : ${fn:length(semestres)}');
    });
    </script>
</body>
</html>