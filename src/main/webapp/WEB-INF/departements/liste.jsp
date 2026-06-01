<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions"%>
<!DOCTYPE html>
<html lang="fr">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Liste des départements - PCT</title>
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
	max-width: 1200px;
	margin: 0 auto;
}

/* HEADER */
.header {
	background: white;
	border-radius: 20px;
	padding: 25px 30px;
	margin-bottom: 30px;
	display: flex;
	justify-content: space-between;
	align-items: center;
	flex-wrap: wrap;
	gap: 20px;
	box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
}

.header h1 {
	display: flex;
	align-items: center;
	gap: 12px;
	color: #1f2937;
}

.header h1 i {
	font-size: 32px;
}

.stats {
	background: #10b981;
	color: white;
	padding: 10px 20px;
	border-radius: 50px;
	font-weight: bold;
}

.stats span {
	font-size: 24px;
	font-weight: bold;
}

/* BOUTON AJOUTER */
.btn-add {
	display: inline-flex;
	align-items: center;
	gap: 10px;
	background: linear-gradient(135deg, #10b981, #059669);
	color: white;
	padding: 12px 25px;
	border-radius: 12px;
	text-decoration: none;
	font-weight: bold;
	margin-bottom: 25px;
	transition: all 0.3s;
}

.btn-add:hover {
	transform: translateY(-2px);
	box-shadow: 0 10px 20px rgba(16, 185, 129, 0.3);
}

/* TABLEAU */
.table-wrapper {
	background: white;
	border-radius: 20px;
	overflow: hidden;
	box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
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
}

tr:hover {
	background: #f9fafb;
}

.id-badge {
	background: #10b981;
	color: white;
	padding: 5px 12px;
	border-radius: 20px;
	font-size: 12px;
	font-weight: bold;
	display: inline-block;
}

.description-text {
	max-width: 300px;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
	color: #6b7280;
	font-size: 13px;
}

/* BOUTONS ACTIONS */
.actions {
	display: flex;
	gap: 8px;
}

.btn-edit {
	background: #3b82f6;
	color: white;
	padding: 6px 12px;
	border-radius: 8px;
	text-decoration: none;
	font-size: 12px;
	transition: all 0.3s;
}

.btn-edit:hover {
	background: #2563eb;
}

.btn-delete {
	background: #ef4444;
	color: white;
	padding: 6px 12px;
	border-radius: 8px;
	text-decoration: none;
	font-size: 12px;
	transition: all 0.3s;
}

.btn-delete:hover {
	background: #dc2626;
}

/* EMPTY STATE */
.empty-state {
	text-align: center;
	padding: 60px;
	color: #6b7280;
}

.empty-state i {
	font-size: 60px;
	margin-bottom: 15px;
	display: block;
}

/* FOOTER */
.footer {
	text-align: center;
	margin-top: 30px;
	color: rgba(255, 255, 255, 0.5);
	font-size: 13px;
}

@media ( max-width : 768px) {
	.actions {
		flex-direction: column;
	}
	.description-text {
		max-width: 150px;
	}
}
</style>
</head>
<body>
	<div class="container">

		<!-- HEADER -->
		<div class="header">
			<h1>
				<span>🏢</span> Départements
			</h1>
			<div class="stats">
				📊 Total : <span>${fn:length(liste)}</span>
			</div>
		</div>

		<!-- BOUTON AJOUTER -->
		<a href="${pageContext.request.contextPath}/ajouter-departement"
			class="btn-add"> <span>➕</span> Créer un département
		</a>

		<!-- TABLEAU -->
		<div class="table-wrapper">
			<c:choose>
				<c:when test="${empty liste}">
					<div class="empty-state">
						<i>📭</i>
						<h3>Aucun département</h3>
						<p>Cliquez sur "Créer un département" pour commencer</p>
					</div>
				</c:when>

				<c:otherwise>
					<table>
						<thead>
							<tr>
								<th>ID</th>
								<th>Nom</th>
								<th>Description</th>
								<th>Actions</th>
							</tr>
						</thead>
						<tbody>
							<c:forEach var="d" items="${liste}">
								<tr>
									<td style="width: 80px;"><span class="id-badge">#${d.idDep}</span>
									</td>
									<td style="width: 200px;"><strong>${d.nom}</strong></td>
									<td>
										<div class="description-text">${not empty d.description ? d.description : '—'}
										</div>
									</td>
									<td style="width: 150px;">
										<div class="actions">
											<!-- BOUTONS MODIFIER ET SUPPRIMER -->
											<div class="actions">
												<a
													href="${pageContext.request.contextPath}/modifier-departement?id=${d.idDep}"
													class="btn-edit"> ✏️ Modifier </a> <a
													href="${pageContext.request.contextPath}/supprimer-departement?id=${d.idDep}"
													class="btn-delete"
													onclick="return confirm('Supprimer le département ${d.nom} ?')">
													🗑️ Supprimer </a>
											</div>
									</td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
				</c:otherwise>
			</c:choose>
		</div>

		<div class="footer">
			<p>© 2024 PCT - Plateforme de Gestion des Cours</p>
		</div>

	</div>
</body>
</html>