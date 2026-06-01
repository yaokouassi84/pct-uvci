<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des utilisateurs - PCT</title>
    
    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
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
            display: flex;
            flex-direction: column;
        }
        
        /* CONTENEUR PRINCIPAL */
        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 30px;
            flex: 1;
        }
        
        /* HEADER */
        .header {
            background: linear-gradient(135deg, #111827, #1f2937);
            color: white;
            padding: 30px;
            border-radius: 20px;
            margin-bottom: 30px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
        }
        
        .header h1 {
            font-size: 28px;
            display: flex;
            align-items: center;
            gap: 12px;
        }
        
        .header h1 i {
            font-size: 32px;
            color: #10b981;
        }
        
        .header-stats {
            background: rgba(255,255,255,0.1);
            padding: 12px 24px;
            border-radius: 50px;
            font-size: 16px;
        }
        
        .header-stats span {
            font-weight: bold;
            color: #10b981;
            font-size: 24px;
        }
        
        /* BOUTON AJOUTER */
        .btn-add {
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
            padding: 12px 28px;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s ease;
            margin-bottom: 25px;
        }
        
        .btn-add:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(16, 185, 129, 0.3);
        }
        
        /* GRILLE UTILISATEURS */
        .users-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 25px;
            margin-bottom: 30px;
        }
        
        /* CARTE UTILISATEUR */
        .user-card {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            transition: all 0.3s ease;
            animation: fadeIn 0.5s ease-out;
        }
        
        .user-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
        }
        
        /* EN-TÊTE CARTE */
        .card-header {
            background: linear-gradient(135deg, #1f2937, #111827);
            color: white;
            padding: 20px;
            text-align: center;
        }
        
        .avatar {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #10b981, #059669);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
            font-size: 36px;
            font-weight: bold;
            border: 4px solid white;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }
        
        .role-badge {
            display: inline-block;
            padding: 6px 16px;
            border-radius: 50px;
            font-size: 12px;
            font-weight: bold;
            margin-top: 10px;
        }
        
        .role-ADMIN { background: #dc2626; color: white; }
        .role-ENSEIGNANT { background: #10b981; color: white; }
        .role-RESPONSABLE { background: #f59e0b; color: white; }
        .role-SECRETAIRE { background: #8b5cf6; color: white; }
        
        /* CORPS CARTE */
        .card-body {
            padding: 20px;
        }
        
        .user-info {
            margin-bottom: 15px;
        }
        
        .info-row {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 10px 0;
            border-bottom: 1px solid #e5e7eb;
        }
        
        .info-row i {
            width: 24px;
            color: #6b7280;
            font-size: 18px;
        }
        
        .info-row span:last-child {
            color: #374151;
            font-size: 14px;
            word-break: break-all;
        }
        
        .description {
            background: #f9fafb;
            padding: 12px;
            border-radius: 12px;
            margin-top: 15px;
            font-size: 13px;
            color: #6b7280;
            line-height: 1.5;
        }
        
        /* BOUTONS ACTIONS */
        .card-actions {
            display: flex;
            gap: 10px;
            padding: 15px 20px 20px;
            border-top: 1px solid #e5e7eb;
            background: #f9fafb;
        }
        
        .btn-action {
            flex: 1;
            padding: 10px;
            border: none;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            text-align: center;
            transition: all 0.3s;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
        }
        
        .btn-edit {
            background: #3b82f6;
            color: white;
        }
        
        .btn-edit:hover {
            background: #2563eb;
            transform: translateY(-2px);
        }
        
        .btn-details {
            background: #8b5cf6;
            color: white;
        }
        
        .btn-details:hover {
            background: #7c3aed;
            transform: translateY(-2px);
        }
        
        .btn-delete {
            background: #ef4444;
            color: white;
        }
        
        .btn-delete:hover {
            background: #dc2626;
            transform: translateY(-2px);
        }
        
        /* MESSAGE VIDE */
        .empty-state {
            text-align: center;
            padding: 80px 20px;
            background: white;
            border-radius: 20px;
        }
        
        .empty-state i {
            font-size: 80px;
            color: #d1d5db;
            margin-bottom: 20px;
        }
        
        .empty-state h3 {
            color: #374151;
            margin-bottom: 10px;
        }
        
        .empty-state p {
            color: #6b7280;
        }
        
        /* ALERTES */
        .alert {
            padding: 15px 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 12px;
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
        
        /* ANIMATIONS */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        
        /* RESPONSIVE */
        @media (max-width: 768px) {
            .container {
                padding: 15px;
            }
            
            .users-grid {
                grid-template-columns: 1fr;
            }
            
            .header {
                flex-direction: column;
                text-align: center;
            }
            
            .card-actions {
                flex-wrap: wrap;
            }
            
            .btn-action {
                flex: none;
                width: 100%;
            }
        }
    </style>
</head>
<body>

<!-- Inclusion de la navbar -->
<%@ include file="../../../navbar.jsp" %>

<div class="container">
    
    <!-- HEADER -->
    <div class="header">
        <h1>
            <i>👥</i>
            Gestion des utilisateurs
        </h1>
        <div class="header-stats">
            Total : <span>${fn:length(utilisateurs)}</span> utilisateur(s)
        </div>
    </div>
    
    <!-- BOUTON AJOUTER -->
    <a href="${pageContext.request.contextPath}/create-user" class="btn-add">
        <i>➕</i> Ajouter un utilisateur
    </a>
    
    <!-- MESSAGES -->
    <c:if test="${not empty erreur}">
        <div class="alert alert-danger">
            <i>⚠️</i> ${erreur}
        </div>
    </c:if>
    
    <c:if test="${not empty success}">
        <div class="alert alert-success">
            <i>✅</i> ${success}
        </div>
    </c:if>
    
    <!-- GRILLE UTILISATEURS -->
    <c:choose>
        <c:when test="${empty utilisateurs}">
            <div class="empty-state">
                <i>📭</i>
                <h3>Aucun utilisateur trouvé</h3>
                <p>Cliquez sur "Ajouter un utilisateur" pour commencer</p>
            </div>
        </c:when>
        
        <c:otherwise>
            <div class="users-grid">
                <c:forEach items="${utilisateurs}" var="user">
                    <div class="user-card">
                        
                        <div class="card-header">
                            <div class="avatar">
                                ${fn:substring(user.prenom, 0, 1)}${fn:substring(user.nom, 0, 1)}
                            </div>
                            <h3>${user.prenom} ${user.nom}</h3>
                            <span class="role-badge role-${user.role}">
                                <c:choose>
                                    <c:when test="${user.role == 'ADMIN'}">👑 ADMINISTRATEUR</c:when>
                                    <c:when test="${user.role == 'ENSEIGNANT'}">📚 ENSEIGNANT</c:when>
                                    <c:when test="${user.role == 'RESPONSABLE'}">📊 RESPONSABLE</c:when>
                                    <c:when test="${user.role == 'SECRETAIRE'}">📝 SECRÉTAIRE</c:when>
                                    <c:otherwise>${user.role}</c:otherwise>
                                </c:choose>
                            </span>
                        </div>
                        
                        <div class="card-body">
                            <div class="user-info">
                                <div class="info-row">
                                    <i>📧</i>
                                    <span>${user.email}</span>
                                </div>
                                <div class="info-row">
                                    <i>🆔</i>
                                    <span>ID: #${user.idUtil}</span>
                                </div>
                            </div>
                            
                            <c:if test="${not empty user.description}">
                                <div class="description">
                                    <i>📝</i> ${user.description}
                                </div>
                            </c:if>
                        </div>
                        
                        <div class="card-actions">
                            <a href="${pageContext.request.contextPath}/edit-user?id=${user.idUtil}" 
                               class="btn-action btn-edit">
                                ✏️ Modifier
                            </a>
                            <a href="${pageContext.request.contextPath}/details-user?id=${user.idUtil}" 
                               class="btn-action btn-details">
                                🔍 Détails
                            </a>
                            <a href="${pageContext.request.contextPath}/delete-user?id=${user.idUtil}" 
                               class="btn-action btn-delete"
                               onclick="return confirm('⚠️ Supprimer ${user.prenom} ${user.nom} ?')">
                                🗑️ Supprimer
                            </a>
                        </div>
                        
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<!-- Inclusion du footer -->
<%@ include file="../../../footer.jsp" %>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const cards = document.querySelectorAll('.user-card');
        cards.forEach((card, index) => {
            card.style.animation = `fadeIn 0.4s ease-out ${index * 0.05}s`;
            card.style.animationFillMode = 'both';
        });
    });
    
    setTimeout(function() {
        const alerts = document.querySelectorAll('.alert');
        alerts.forEach(alert => {
            alert.style.opacity = '0';
            setTimeout(() => alert.style.display = 'none', 500);
        });
    }, 5000);
</script>

</body>
</html>