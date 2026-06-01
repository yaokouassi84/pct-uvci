<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Administration PCT</title>
    
    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            background: #f4f7fc;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        
        /* ========== NAVBAR STYLES ========== */
        .navbar-custom {
            background: linear-gradient(90deg, #0f172a, #1e293b);
            padding: 15px 30px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        
        .navbar-brand {
            font-size: 24px;
            font-weight: bold;
            color: white !important;
        }
        
        .navbar-brand i {
            color: #10b981;
            margin-right: 10px;
        }
        
        .nav-link {
            color: rgba(255,255,255,0.8) !important;
            font-weight: 500;
            padding: 10px 20px !important;
            border-radius: 10px;
            transition: all 0.3s;
        }
        
        .nav-link:hover {
            color: white !important;
            background: rgba(255,255,255,0.1);
        }
        
        .nav-link i {
            margin-right: 8px;
        }
        
        .dropdown-menu {
            background: white;
            border: none;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            margin-top: 10px;
        }
        
        .dropdown-item {
            padding: 10px 20px;
            border-radius: 8px;
            transition: all 0.3s;
        }
        
        .dropdown-item:hover {
            background: #f0fdf4;
            color: #10b981;
        }
        
        .dropdown-item i {
            margin-right: 10px;
            width: 20px;
        }
        
        .btn-logout {
            background: #dc2626;
            color: white !important;
            border-radius: 10px;
            padding: 8px 20px !important;
        }
        
        .btn-logout:hover {
            background: #b91c1c;
            transform: translateY(-2px);
        }
        
        /* ========== MAIN CONTENT ========== */
        .main-content {
            padding: 30px;
            flex: 1;
        }
        
        /* ========== HEADER ========== */
        .dashboard-header {
            background: white;
            border-radius: 20px;
            padding: 25px 30px;
            margin-bottom: 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }
        
        .dashboard-header h1 {
            font-size: 28px;
            color: #1f2937;
            margin-bottom: 5px;
        }
        
        .dashboard-header p {
            color: #6b7280;
            margin: 0;
        }
        
        /* ========== STATS CARDS ========== */
        .stat-card {
            background: white;
            border-radius: 20px;
            padding: 25px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transition: transform 0.3s;
        }
        
        .stat-card:hover {
            transform: translateY(-5px);
        }
        
        .stat-icon {
            width: 70px;
            height: 70px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
            font-size: 30px;
            color: white;
        }
        
        .bg-green { background: linear-gradient(135deg, #10b981, #059669); }
        .bg-blue { background: linear-gradient(135deg, #3b82f6, #2563eb); }
        .bg-orange { background: linear-gradient(135deg, #f59e0b, #d97706); }
        .bg-purple { background: linear-gradient(135deg, #8b5cf6, #7c3aed); }
        
        .stat-number {
            font-size: 32px;
            font-weight: bold;
            color: #1f2937;
        }
        
        .stat-text {
            color: #6b7280;
            font-size: 14px;
            margin-top: 5px;
        }
        
        /* ========== TABLE SECTION ========== */
        .table-box {
            background: white;
            border-radius: 20px;
            padding: 25px;
            margin-top: 20px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        
        .table-box h2 {
            font-size: 20px;
            color: #1f2937;
            margin: 0;
        }
        
        .table {
            margin-bottom: 0;
        }
        
        .table thead th {
            background: #f8fafc;
            border-bottom: 2px solid #e2e8f0;
            color: #475569;
            font-weight: 600;
            padding: 15px;
        }
        
        .table tbody td {
            padding: 15px;
            vertical-align: middle;
        }
        
        .badge-success {
            background: #10b981;
            color: white;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
        }
        
        .badge-warning {
            background: #f59e0b;
            color: white;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
        }
        
        .btn-sm {
            padding: 5px 10px;
            margin: 0 3px;
            border-radius: 8px;
        }
        
        /* ========== FOOTER STYLES ========== */
        .footer-custom {
            background: linear-gradient(90deg, #0f172a, #1e293b);
            color: rgba(255,255,255,0.6);
            padding: 20px 0;
            margin-top: 30px;
            font-size: 13px;
        }
        
        .footer-custom p {
            margin: 0;
        }
        
        .footer-custom i {
            margin-right: 5px;
            color: #10b981;
        }
        
        /* ========== RESPONSIVE ========== */
        @media (max-width: 768px) {
            .navbar-custom {
                padding: 10px 15px;
            }
            
            .navbar-brand {
                font-size: 18px;
            }
            
            .main-content {
                padding: 15px;
            }
            
            .stat-number {
                font-size: 24px;
            }
            
            .table-box {
                padding: 15px;
                overflow-x: auto;
            }
        }
    </style>
</head>
<body>

<!-- Inclusion de la navbar -->
<%@ include file="navbar.jsp" %>

<!-- ========== MAIN CONTENT ========== -->
<div class="main-content">
    
    <!-- HEADER -->
    <div class="dashboard-header">
        <div class="d-flex justify-content-between align-items-center flex-wrap">
            <div>
                <h1>
                    <i class="bi bi-speedometer2" style="color: #10b981;"></i>
                    Tableau de Bord
                </h1>
                <p>Gestion administrative PCT - UVCI</p>
            </div>
            <div>
                <a href="${pageContext.request.contextPath}/create-user" class="btn btn-success">
                    <i class="bi bi-plus-circle"></i> Nouvel utilisateur
                </a>
            </div>
        </div>
    </div>
    
    <!-- STATISTIQUES -->
    <div class="row g-4">
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon bg-green">
                    <i class="bi bi-person-fill"></i>
                </div>
                <div class="stat-number">
                    <c:choose>
                        <c:when test="${not empty nbEnseignants}">${nbEnseignants}</c:when>
                        <c:otherwise>0</c:otherwise>
                    </c:choose>
                </div>
                <div class="stat-text">Enseignants</div>
            </div>
        </div>
        
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon bg-blue">
                    <i class="bi bi-book-half"></i>
                </div>
                <div class="stat-number">
                    <c:choose>
                        <c:when test="${not empty nbCours}">${nbCours}</c:when>
                        <c:otherwise>0</c:otherwise>
                    </c:choose>
                </div>
                <div class="stat-text">Cours actifs</div>
            </div>
        </div>
        
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon bg-orange">
                    <i class="bi bi-people-fill"></i>
                </div>
                <div class="stat-number">
                    <c:choose>
                        <c:when test="${not empty nbUtilisateurs}">${nbUtilisateurs}</c:when>
                        <c:otherwise>0</c:otherwise>
                    </c:choose>
                </div>
                <div class="stat-text">Utilisateurs</div>
            </div>
        </div>
        
        <div class="col-md-3">
            <div class="stat-card">
                <div class="stat-icon bg-purple">
                    <i class="bi bi-calendar-event"></i>
                </div>
                <div class="stat-number">
                    <c:choose>
                        <c:when test="${not empty nbActivites}">${nbActivites}</c:when>
                        <c:otherwise>0</c:otherwise>
                    </c:choose>
                </div>
                <div class="stat-text">Activités</div>
            </div>
        </div>
    </div>
    
    <!-- TABLEAU DERNIERS UTILISATEURS -->
    <div class="table-box">
        <div class="d-flex justify-content-between align-items-center mb-4 flex-wrap">
            <h2>
                <i class="bi bi-clock-history"></i> Derniers utilisateurs
            </h2>
            <a href="${pageContext.request.contextPath}/liste-user" class="btn btn-primary">
                Voir tout <i class="bi bi-arrow-right"></i>
            </a>
        </div>
        
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead>
                    <tr>
                        <th>Nom</th>
                        <th>Email</th>
                        <th>Rôle</th>
                        <th>Statut</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${not empty utilisateurs}">
                            <c:forEach var="u" items="${utilisateurs}">
                                <tr>
                                    <td><strong>${u.nom} ${u.prenom}</strong></td>
                                    <td>${u.email}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${u.role == 'ADMIN'}">👑 Admin</c:when>
                                            <c:when test="${u.role == 'ENSEIGNANT'}">📚 Enseignant</c:when>
                                            <c:when test="${u.role == 'SECRETAIRE'}">📝 Secrétaire</c:when>
                                            <c:otherwise>👤 ${u.role}</c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <span class="badge-success">Actif</span>
                                    </td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/edit-user?id=${u.idUtil}" 
                                           class="btn btn-sm btn-primary">
                                            <i class="bi bi-pencil"></i>
                                        </a>
                                        <a href="${pageContext.request.contextPath}/delete-user?id=${u.idUtil}" 
                                           class="btn btn-sm btn-danger"
                                           onclick="return confirm('Supprimer ${u.nom} ${u.prenom} ?')">
                                            <i class="bi bi-trash"></i>
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <tr>
                                <td colspan="5" class="text-center py-4">
                                    <i class="bi bi-inbox" style="font-size: 40px; color: #ccc;"></i>
                                    <p class="mt-2">Aucun utilisateur trouvé</p>
                                 </td>
                            </tr>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Inclusion du footer -->
<%@ include file="footer.jsp" %>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>