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
        
        .badge-role {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            background: #8b5cf6;
            color: white;
        }
        
        .actions {
            display: flex;
            gap: 8px;
        }
        
        .btn-action {
            padding: 6px 12px;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s;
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
        
        .avatar-cell {
            width: 50px;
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
        
        @media (max-width: 768px) {
            .container { padding: 15px; }
            .actions { flex-direction: column; }
            .btn-action { text-align: center; }
            .table-wrapper { overflow-x: auto; }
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
    
    <a href="${pageContext.request.contextPath}/create-user" class="btn-add">
        <i class="bi bi-person-plus-fill"></i> Ajouter un enseignant
    </a>
    
    <c:if test="${not empty erreur}">
        <div class="alert alert-danger">${erreur}</div>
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
                            <th>Email</th>
                            <th>Description</th>
                            <th>Rôle</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="e" items="${enseignants}">
                            <tr>
                                <td style="width: 60px;">#${e.idUtil}</td>
                                <td>
                                    <div class="d-flex align-items-center gap-2">
                                        <div class="avatar-circle">
                                            ${fn:substring(e.prenom, 0, 1)}${fn:substring(e.nom, 0, 1)}
                                        </div>
                                        <strong>${e.nom} ${e.prenom}</strong>
                                    </div>
                                </td>
                                <td>${e.email}</td>
                                <td>${not empty e.description ? e.description : '-'}</td>
                                <td>
                                    <span class="badge-role">
                                        <i class="bi bi-mortarboard-fill"></i> ${e.role}
                                    </span>
                                </td>
                                <td class="actions">
                                    <a href="${pageContext.request.contextPath}/details-enseignant?id=${e.idUtil}" 
                                       class="btn-action btn-details">
                                        <i class="bi bi-eye"></i> Détails
                                    </a>
                                    <a href="${pageContext.request.contextPath}/modifier-enseignant?id=${e.idUtil}" 
                                       class="btn-action btn-edit">
                                        <i class="bi bi-pencil"></i> Modifier
                                    </a>
                                    <a href="${pageContext.request.contextPath}/supprimer-enseignant?id=${e.idUtil}" 
                                       class="btn-action btn-delete"
                                       onclick="return confirm('Supprimer ${e.nom} ${e.prenom} ?')">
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