<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false"%>
<!-- NE PAS METTRE DE TAGLIB c ICI -->

<nav class="navbar navbar-expand-lg navbar-dark shadow-sm" style="background:linear-gradient(90deg,#0f172a,#1e293b);">
    <div class="container-fluid px-4">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/accueil-sec">
            <i class="bi bi-mortarboard-fill"></i>
            PCT - RESPONSABLE
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarMenu">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarMenu">
            <ul class="navbar-nav ms-auto align-items-lg-center">
                
                <!-- ACCUEIL -->
                <li class="nav-item">
                    <a class="nav-link px-3" href="${pageContext.request.contextPath}/accueil-sec">
                        <i class="bi bi-house-door-fill"></i> Accueil
                    </a>
                </li>
                
                <!-- UTILISATEURS (DROPDOWN) -->
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle px-3" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="bi bi-people-fill"></i> Utilisateurs
                    </a>
                    <ul class="dropdown-menu">
                        <li>
                            <a class="dropdown-item" href="${pageContext.request.contextPath}/liste-user">
                                <i class="bi bi-list-ul"></i> Tous les utilisateurs
                            </a>
                        </li>
                        <li><hr class="dropdown-divider"></li>
                        <li>
                            <a class="dropdown-item" href="${pageContext.request.contextPath}/liste-ens-sec">
                                <i class="bi bi-person-workspace"></i> Enseignants
                            </a>
                        </li>
                        <li>
                            <a class="dropdown-item" href="${pageContext.request.contextPath}/liste-secretaires">
                                <i class="bi bi-person-workspace"></i> Secrétaires
                            </a>
                        </li>
                        <%-- <li>
                            <a class="dropdown-item" href="${pageContext.request.contextPath}/liste-enseignants">
                                <i class="bi bi-mortarboard-fill"></i> Enseignants
                            </a>
                        </li> --%>
                        <li>
                            <a class="dropdown-item" href="${pageContext.request.contextPath}/liste-responsables">
                                <i class="bi bi-diagram-3-fill"></i> Responsables
                            </a>
                        </li>
                    </ul>
                </li>
                
                <!-- COURS (DROPDOWN) -->
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle px-3" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="bi bi-book-fill"></i> Cours
                    </a>
                    <ul class="dropdown-menu">
                        <li>
                            <a class="dropdown-item" href="${pageContext.request.contextPath}/ressource-nav">
                                <i class="bi bi-folder2-open"></i> Ressources
                            </a>
                        </li>
                        <li>
                            <a class="dropdown-item" href="${pageContext.request.contextPath}/type-ressource-nav">
                                <i class="bi bi-tags"></i> Type de Ressource
                            </a>
                        </li>
                        <li><hr class="dropdown-divider"></li>
                        <li>
                            <a class="dropdown-item" href="${pageContext.request.contextPath}/liste-cours">
                                <i class="bi bi-list-ul"></i> Tous les cours
                            </a>
                        </li>
                    </ul>
                </li>
                
                <!-- ACTIVITÉ (DROPDOWN) -->
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle px-3" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="bi bi-grid-fill"></i> Activité
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/filier-secretaire"><i class="bi bi-building"></i> Filières</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/specialite-nav"><i class="bi bi-diagram-3"></i> Spécialités</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/ListerSemestresServlet"><i class="bi bi-calendar3"></i> Semestres</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/annee-nav"><i class="bi bi-calendar-event"></i> Année académique</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/liste-departements"><i class="bi bi-building"></i> Départements</a></li>
                    </ul>
                </li>
                
                <!-- DÉCONNEXION -->
                <li class="nav-item ms-lg-2">
                    <a class="btn btn-danger rounded-pill px-3" href="${pageContext.request.contextPath}/logout">
                        <i class="bi bi-box-arrow-right"></i> Déconnexion
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>