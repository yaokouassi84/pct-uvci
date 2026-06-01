<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="fr">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Liste des Filières</title>

<!-- Bootstrap -->

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Bootstrap Icons -->

<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>
body {
	background: #f4f7fc;
	font-family: 'Segoe UI', sans-serif;
	margin: 0;
}

/* NAVBAR */
.navbar-custom {
	background: linear-gradient(90deg, #0f172a, #1e293b);
	box-shadow: 0 4px 18px rgba(0, 0, 0, .12);
	padding: 12px 20px;
}

.navbar-brand {
	color: white !important;
	font-weight: 700;
	font-size: 20px;
}

.navbar-custom .nav-link {
	color: #e2e8f0 !important;
	padding: 10px 16px;
	border-radius: 10px;
	transition: .3s;
	font-weight: 500;
}

.navbar-custom .nav-link:hover {
	background: rgba(255, 255, 255, .08);
	color: #38bdf8 !important;
}

/* PAGE */
.page-container {
	padding: 35px 20px;
}

/* RETOUR */
.btn-retour {
	border-radius: 12px;
}

/* HEADER */
.page-header {
	background: linear-gradient(135deg, #2563eb, #1d4ed8);
	color: white;
	border-radius: 25px;
	padding: 30px;
	margin-bottom: 30px;
	box-shadow: 0 10px 25px rgba(37, 99, 235, .18);
}

.page-header h2 {
	margin: 0;
	font-weight: 700;
}

/* CARD */
.card-custom {
	border: none;
	border-radius: 25px;
	overflow: hidden;
	background: white;
	box-shadow: 0 10px 25px rgba(15, 23, 42, .06);
}

/* TABLE */
.table {
	margin: 0;
}

.table thead th {
	background: #eff6ff;
	color: #1e3a8a;
	border: none;
	font-weight: 600;
}

.table tbody tr {
	transition: .2s;
}

.table tbody tr:hover {
	background: #f8fafc;
}

.table td {
	vertical-align: middle;
}

/* BUTTONS */
.btn {
	border-radius: 12px;
	font-weight: 500;
}

.btn-add {
	box-shadow: 0 5px 15px rgba(34, 197, 94, .18);
}

.btn-warning {
	color: white;
}

.btn-warning:hover {
	color: white;
}
</style>

</head>

<body>

	<!-- NAVBAR -->
	<%@ include file="../../../navbar.jsp" %>

	

	<!-- CONTENU -->

	<div class="container page-container">

		<!-- RETOUR -->

		
		<!-- HEADER -->

		<div class="page-header">

			<div
				class="d-flex justify-content-between align-items-center flex-wrap">

				<div>

					<h2>

						<i class="bi bi-building"></i> Gestion des Filières

					</h2>

					<p class="mb-0 mt-2">Liste complète des filières enregistrées</p>

				</div>

				<a href="${pageContext.request.contextPath}/filiere-form"
					class="btn btn-light btn-add"> <i class="bi bi-plus-circle"></i>
					Nouvelle Filière

				</a>

			</div>

		</div>

		<!-- TABLE CARD -->

		<div class="card card-custom">

			<div class="card-body p-4">

				<div class="table-responsive">

					<table class="table table-hover align-middle">

						<thead>

							<tr>

								<th>ID</th>
								<th>Libellé</th>
								<th width="250">Actions</th>

							</tr>

						</thead>

						<tbody>

							<c:choose>

								<c:when test="${not empty listeFilieres}">

									<c:forEach var="f" items="${listeFilieres}">

										<tr>

											<td><strong> #${f.idFiliere} </strong></td>

											<td>${f.libelleFiliere}</td>

											<td><a
												href="${pageContext.request.contextPath}/edit-filiere?id=${f.idFiliere}"
												class="btn btn-warning btn-sm"> <i
													class="bi bi-pencil-square"></i> Modifier
											</a> <a
												href="${pageContext.request.contextPath}/delete-filiere?id=${f.idFiliere}"
												class="btn btn-danger btn-sm"
												onclick="return confirm('Supprimer cette filière ?')"> <i
													class="bi bi-trash"></i> Supprimer
											</a></td>

										</tr>

									</c:forEach>

								</c:when>

								<c:otherwise>

									<tr>

										<td colspan="3" class="text-center text-muted py-5"><i
											class="bi bi-inbox fs-1"></i> <br> <br> Aucune
											filière trouvée</td>

									</tr>

								</c:otherwise>

							</c:choose>

						</tbody>

					</table>

				</div>

			</div>

		</div>

	</div>

	<!-- Bootstrap JS -->
<%@ include file="../../../footer.jsp" %>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>