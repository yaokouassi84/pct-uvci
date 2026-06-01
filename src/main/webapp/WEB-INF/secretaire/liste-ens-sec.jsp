<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des Enseignants - PCT</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            background: linear-gradient(135deg, #0b0f1a 0%, #1a1f2e 100%);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        
        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 30px;
            flex: 1;
        }
        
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
        
        .btn-add {
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
            padding: 12px 28px;
            border-radius: 12px;
            font-size: 16px;
            font-weight: bold;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s ease;
            margin-bottom: 25px;
            border: none;
        }
        
        .btn-add:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(16, 185, 129, 0.3);
            color: white;
        }
        
        .table-wrapper {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
        }
        
        th {
            background: linear-gradient(135deg, #1f2937, #111827);
            color: white;
            padding: 15px;
            text-align: left;
            font-weight: 600;
        }
        
        td {
            padding: 15px;
            border-bottom: 1px solid #e5e7eb;
            vertical-align: middle;
        }
        
        tr:hover {
            background: #f8fafc;
        }
        
        .badge-grade {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .grade-DOCTEUR { background: #8b5cf6; color: white; }
        .grade-MAITRE_CONFERENCE { background: #3b82f6; color: white; }
        .grade-PROFESSEUR { background: #dc2626; color: white; }
        .grade-ASSISTANT { background: #10b981; color: white; }
        .grade-VACATAIRE { background: #f59e0b; color: white; }
        
        .badge-statut {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .statut-ACTIF { background: #10b981; color: white; }
        .statut-INACTIF { background: #ef4444; color: white; }
        .statut-CONGE { background: #f59e0b; color: white; }
        
        .actions {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }
        
        .btn-action {
            padding: 6px 12px;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }
        
        .btn-details { background: #8b5cf6; color: white; }
        .btn-details:hover { background: #7c3aed; transform: translateY(-2px); color: white; }
        
        .btn-edit { background: #3b82f6; color: white; }
        .btn-edit:hover { background: #2563eb; transform: translateY(-2px); color: white; }
        
        .btn-delete { background: #ef4444; color: white; }
        .btn-delete:hover { background: #dc2626; transform: translateY(-2px); color: white; }
        
        .empty-state {
            text-align: center;
            padding: 60px;
            background: white;
            border-radius: 20px;
        }
        
        .empty-state i {
            font-size: 60px;
            color: #d1d5db;
            margin-bottom: 15px;
        }
        
        .avatar-circle {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, #10b981, #059669);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
            font-size: 16px;
        }
        
        .alert {
            border-radius: 12px;
            padding: 15px 20px;
            margin-bottom: 20px;
        }
        
        .alert-danger {
            background: #fef2f2;
            color: #dc2626;
            border-left: 4px solid #dc2626;
        }
        
        @media (max-width: 768px) {
            .container { padding: 15px; }
            .actions { flex-direction: column; }
            .btn-action { text-align: center; justify-content: center; }
            .table-wrapper { overflow-x: auto; }
            th, td { white-space: nowrap; }
        }
    </style>
</head>
<body>

<%@ include file="navbar.jsp" %>

<div class="container">
    
    <div class="header">
        <h1>
            <i class="bi bi-mortarboard-fill"></i>
            Liste des Enseignants
        </h1>
        <div class="header-stats">
            Total : <span>${fn:length(enseignants)}</span> enseignant(s)
        </div>
    </div>
    
    <a href="${pageContext.request.contextPath}/ajouter-enseignant" class="btn-add">
        <i class="bi bi-person-plus-fill"></i> Ajouter un enseignant
    </a>
    
    <c:if test="${not empty erreur}">
        <div class="alert alert-danger">
            <i class="bi bi-exclamation-triangle-fill me-2"></i> ${erreur}
        </div>
    </c:if>
    
    <c:if test="${not empty sessionScope.successMessage}">
        <div class="alert alert-success">
            <i class="bi bi-check-circle-fill me-2"></i> ${sessionScope.successMessage}
            <% session.removeAttribute("successMessage"); %>
        </div>
    </c:if>
    
    <c:choose>
        <c:when test="${empty enseignants}">
            <div class="empty-state">
                <i class="bi bi-inbox"></i>
                <h3>Aucun enseignant trouvé</h3>
                <p>Cliquez sur "Ajouter un enseignant" pour commencer</p>
            </div>
        </c:when>
        
        <c:otherwise>
            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Nom complet</th>
                            <th>Téléphone</th>
                            <th>Taux Horaire</th>
                            <th>Grade</th>
                            <th>Statut</th>
                            <th>Département</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="e" items="${enseignants}">
                            <tr>
                                <td style="width: 60px;">#${e.idEns}</td>
                                <td>
                                    <div class="d-flex align-items-center gap-2">
                                        <div class="avatar-circle">
                                            ${fn:substring(e.pnom, 0, 1)}${fn:substring(e.nom, 0, 1)}
                                        </div>
                                        <strong>${e.nom} ${e.pnom}</strong>
                                    </div>
                                </td>
                                <td>${e.tel != null ? e.tel : '-'}</td>
                                <td>${e.txHoraire != null ? e.txHoraire : '-'} FCFA</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${not empty e.grade}">
                                            <span class="badge-grade grade-${e.grade}">
                                                <c:choose>
                                                    <c:when test="${e.grade == 'DOCTEUR'}">🎓 Docteur</c:when>
                                                    <c:when test="${e.grade == 'MAITRE_CONFERENCE'}">📖 Maître de Conf.</c:when>
                                                    <c:when test="${e.grade == 'PROFESSEUR'}">👨‍🏫 Professeur</c:when>
                                                    <c:when test="${e.grade == 'ASSISTANT'}">👨‍🎓 Assistant</c:when>
                                                    <c:when test="${e.grade == 'VACATAIRE'}">📅 Vacataire</c:when>
                                                    <c:otherwise>${e.grade}</c:otherwise>
                                                </c:choose>
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-muted">—</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${not empty e.statut}">
                                            <span class="badge-statut statut-${e.statut}">
                                                <c:choose>
                                                    <c:when test="${e.statut == 'ACTIF'}">🟢 Actif</c:when>
                                                    <c:when test="${e.statut == 'INACTIF'}">🔴 Inactif</c:when>
                                                    <c:when test="${e.statut == 'CONGE'}">🟡 Congé</c:when>
                                                    <c:otherwise>${e.statut}</c:otherwise>
                                                </c:choose>
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-muted">—</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${not empty e.departement}">
                                            <i class="bi bi-building"></i> ${e.departement.nom}
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-muted">—</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="actions">
                                    <a href="${pageContext.request.contextPath}/details-enseignant?id=${e.idEns}" 
                                       class="btn-action btn-details">
                                        <i class="bi bi-eye"></i> Voir
                                    </a>
                                    <a href="${pageContext.request.contextPath}/update-enseignant?id=${e.idEns}" 
                                       class="btn-action btn-edit">
                                        <i class="bi bi-pencil"></i> Modifier
                                    </a>
                                    <a href="${pageContext.request.contextPath}/delete-enseignant?id=${e.idEns}" 
                                       class="btn-action btn-delete"
                                       onclick="return confirm('Supprimer ${e.nom} ${e.pnom} ?')">
                                        <i class="bi bi-trash"></i> Supprimer
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="footer.jsp" %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>