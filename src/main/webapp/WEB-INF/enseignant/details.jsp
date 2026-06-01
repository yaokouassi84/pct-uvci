<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Détails Enseignant - PCT</title>
    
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
        
        .details-container {
            max-width: 900px;
            margin: auto;
        }
        
        .details-card {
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
        
        .avatar-large {
            width: 100px;
            height: 100px;
            background: linear-gradient(135deg, #10b981, #059669);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            font-size: 42px;
            font-weight: bold;
            color: white;
            border: 4px solid rgba(255,255,255,0.3);
        }
        
        .card-body-custom {
            padding: 35px;
        }
        
        .info-section {
            margin-bottom: 25px;
        }
        
        .info-label {
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: #6c757d;
            margin-bottom: 5px;
        }
        
        .info-value {
            font-size: 18px;
            font-weight: 600;
            color: #1e293b;
            padding: 10px 0;
            border-bottom: 2px solid #e2e8f0;
        }
        
        .badge-grade {
            display: inline-block;
            padding: 8px 20px;
            border-radius: 30px;
            font-weight: 600;
            font-size: 14px;
        }
        
        .grade-DOCTEUR { background: #8b5cf6; color: white; }
        .grade-MAITRE_CONFERENCE { background: #3b82f6; color: white; }
        .grade-PROFESSEUR { background: #dc2626; color: white; }
        .grade-ASSISTANT { background: #10b981; color: white; }
        .grade-VACATAIRE { background: #f59e0b; color: white; }
        
        .badge-statut {
            display: inline-block;
            padding: 8px 20px;
            border-radius: 30px;
            font-weight: 600;
            font-size: 14px;
        }
        
        .statut-ACTIF { background: #10b981; color: white; }
        .statut-INACTIF { background: #ef4444; color: white; }
        .statut-CONGE { background: #f59e0b; color: white; }
        
        .action-buttons {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            justify-content: center;
            flex-wrap: wrap;
        }
        
        .btn-action {
            padding: 12px 25px;
            border-radius: 12px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.3s;
        }
        
        .btn-edit {
            background: #3b82f6;
            color: white;
        }
        
        .btn-edit:hover {
            background: #2563eb;
            transform: translateY(-2px);
            color: white;
        }
        
        .btn-delete {
            background: #ef4444;
            color: white;
        }
        
        .btn-delete:hover {
            background: #dc2626;
            transform: translateY(-2px);
            color: white;
        }
        
        .btn-back {
            border-radius: 12px;
            padding: 10px 20px;
        }
        
        .separator {
            margin: 25px 0;
            text-align: center;
            position: relative;
        }
        
        .separator::before,
        .separator::after {
            content: '';
            position: absolute;
            top: 50%;
            width: 40%;
            height: 1px;
            background: #e2e8f0;
        }
        
        .separator::before { left: 0; }
        .separator::after { right: 0; }
        
        .separator span {
            background: white;
            padding: 0 15px;
            color: #94a3b8;
            font-size: 13px;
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
        
        .details-card {
            animation: fadeIn 0.5s ease-out;
        }
    </style>
</head>
<body>

<%@ include file="../../../navbar.jsp" %>

<div class="page-container">
    <div class="details-container">
        
        <div class="mb-3">
            <a href="${pageContext.request.contextPath}/liste-enseignants" class="btn btn-outline-primary btn-back">
                <i class="bi bi-arrow-left-circle-fill"></i> Retour à la liste
            </a>
        </div>
        
        <div class="details-card">
            <div class="card-header-custom">
                <div class="avatar-large">
                    <c:choose>
                        <c:when test="${not empty enseignant.pnom and not empty enseignant.nom}">
                            ${fn:substring(enseignant.pnom, 0, 1)}${fn:substring(enseignant.nom, 0, 1)}
                        </c:when>
                        <c:otherwise>
                            <i class="bi bi-person-fill"></i>
                        </c:otherwise>
                    </c:choose>
                </div>
                <h2><i class="bi bi-person-badge"></i> ${enseignant.nom} ${enseignant.pnom}</h2>
                <p>Informations complètes de l'enseignant</p>
            </div>
            
            <div class="card-body-custom">
                
                <div class="row">
                    <div class="col-md-6">
                        <div class="info-section">
                            <div class="info-label">
                                <i class="bi bi-hash"></i> ID ENSEIGNANT
                            </div>
                            <div class="info-value">
                                #${enseignant.idEns}
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-md-6">
                        <div class="info-section">
                            <div class="info-label">
                                <i class="bi bi-telephone"></i> TÉLÉPHONE
                            </div>
                            <div class="info-value">
                                <i class="bi bi-phone"></i> ${enseignant.tel}
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="row">
                    <div class="col-md-6">
                        <div class="info-section">
                            <div class="info-label">
                                <i class="bi bi-clock-history"></i> TAUX HORAIRE
                            </div>
                            <div class="info-value">
                                <strong>${enseignant.txHoraire} FCFA</strong> / heure
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-md-6">
                        <div class="info-section">
                            <div class="info-label">
                                <i class="bi bi-building"></i> DÉPARTEMENT
                            </div>
                            <div class="info-value">
                                <c:choose>
                                    <c:when test="${not empty enseignant.departement}">
                                        <i class="bi bi-building"></i> ${enseignant.departement.nom}
                                    </c:when>
                                    <c:otherwise>
                                        <span class="text-muted">— Non assigné —</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="separator">
                    <span>INFORMATIONS PROFESSIONNELLES</span>
                </div>
                
                <div class="row">
                    <div class="col-md-6">
                        <div class="info-section">
                            <div class="info-label">
                                <i class="bi bi-star"></i> GRADE
                            </div>
                            <div class="info-value">
                                <span class="badge-grade grade-${enseignant.grade}">
                                    <c:choose>
                                        <c:when test="${enseignant.grade == 'DOCTEUR'}">🎓 Docteur</c:when>
                                        <c:when test="${enseignant.grade == 'MAITRE_CONFERENCE'}">📖 Maître de Conférence</c:when>
                                        <c:when test="${enseignant.grade == 'PROFESSEUR'}">👨‍🏫 Professeur</c:when>
                                        <c:when test="${enseignant.grade == 'ASSISTANT'}">👨‍🎓 Assistant</c:when>
                                        <c:when test="${enseignant.grade == 'VACATAIRE'}">📅 Vacataire</c:when>
                                        <c:otherwise>${enseignant.grade}</c:otherwise>
                                    </c:choose>
                                </span>
                            </div>
                        </div>
                    </div>
                    
                    <div class="col-md-6">
                        <div class="info-section">
                            <div class="info-label">
                                <i class="bi bi-toggle-on"></i> STATUT
                            </div>
                            <div class="info-value">
                                <span class="badge-statut statut-${enseignant.statut}">
                                    <c:choose>
                                        <c:when test="${enseignant.statut == 'ACTIF'}">🟢 Actif</c:when>
                                        <c:when test="${enseignant.statut == 'INACTIF'}">🔴 Inactif</c:when>
                                        <c:when test="${enseignant.statut == 'CONGE'}">🟡 Congé</c:when>
                                        <c:otherwise>${enseignant.statut}</c:otherwise>
                                    </c:choose>
                                </span>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="separator">
                    <span>COMPTE UTILISATEUR ASSOCIÉ</span>
                </div>
                
                <div class="row">
                    <div class="col-md-12">
                        <div class="info-section">
                            <div class="info-label">
                                <i class="bi bi-person-circle"></i> UTILISATEUR
                            </div>
                            <div class="info-value">
                                <div class="d-flex align-items-center gap-3 flex-wrap">
                                    <div>
                                        <i class="bi bi-person-fill text-secondary"></i>
                                        <strong>${enseignant.utilisateur.nom} ${enseignant.utilisateur.prenom}</strong>
                                    </div>
                                    <div>
                                        <i class="bi bi-envelope-fill text-secondary"></i>
                                        ${enseignant.utilisateur.email}
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <!-- BOUTONS D'ACTIONS -->
                <div class="action-buttons">
                    <a href="${pageContext.request.contextPath}/update-enseignant?id=${enseignant.idEns}" 
                       class="btn-action btn-edit">
                        <i class="bi bi-pencil-square"></i> Modifier
                    </a>
                    <a href="${pageContext.request.contextPath}/delete-enseignant?id=${enseignant.idEns}" 
                       class="btn-action btn-delete"
                       onclick="return confirm('⚠️ Confirmation de suppression\n\nÊtes-vous sûr de vouloir supprimer l\'enseignant ${enseignant.nom} ${enseignant.pnom} ?\n\nCette action est irréversible.')">
                        <i class="bi bi-trash-fill"></i> Supprimer
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="../../../footer.jsp" %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>