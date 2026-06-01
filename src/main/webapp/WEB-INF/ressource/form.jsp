<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ajouter une ressource</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        body {
            background: linear-gradient(135deg, #0f172a, #1e293b);
            font-family: 'Segoe UI', sans-serif;
            min-height: 100vh;
            padding: 40px;
        }
        .form-container {
            max-width: 700px;
            margin: auto;
            background: white;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.3);
        }
        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #1e293b;
        }
        .form-label {
            font-weight: 600;
        }
        .btn-save {
            background: linear-gradient(135deg, #10b981, #059669);
            width: 100%;
            padding: 12px;
            font-weight: bold;
            border: none;
        }
        .btn-save:hover {
            transform: translateY(-2px);
        }
        .btn-back {
            margin-bottom: 20px;
        }
        .alert {
            border-radius: 12px;
        }
        .radio-group {
            display: flex;
            gap: 20px;
            margin-bottom: 15px;
        }
        .radio-group label {
            font-weight: normal;
            cursor: pointer;
        }
        .new-field {
            display: none;
            margin-top: 10px;
        }
        .new-field.show {
            display: block;
        }
        hr {
            margin: 20px 0;
        }
    </style>
</head>
<body>

<div class="form-container">
    <a href="${pageContext.request.contextPath}/liste-ressources" class="btn btn-outline-secondary btn-back">
        <i class="bi bi-arrow-left"></i> Retour
    </a>
    
    <h2><i class="bi bi-file-earmark-plus"></i> Ajouter une ressource</h2>
    
    <c:if test="${not empty erreur}">
        <div class="alert alert-danger">${erreur}</div>
    </c:if>
    
    <form action="${pageContext.request.contextPath}/AjouterRessourceServlet" method="post">
        
        <!-- Niveau Compétence -->
        <div class="mb-3">
            <label class="form-label"><i class="bi bi-star"></i> Niveau Compétence</label>
            <select name="niveauCompetence" class="form-select" required>
                <option value="">-- Sélectionner --</option>
                <option value="Débutant">🌟 Débutant</option>
                <option value="Intermédiaire">📚 Intermédiaire</option>
                <option value="Avancé">🎓 Avancé</option>
                <option value="Expert">🏆 Expert</option>
            </select>
        </div>
        
        <!-- Date Création -->
        <div class="mb-3">
            <label class="form-label"><i class="bi bi-calendar-plus"></i> Date de création</label>
            <input type="date" name="dateCreation" class="form-control" required>
        </div>
        
        <!-- Date Mise à jour -->
        <div class="mb-3">
            <label class="form-label"><i class="bi bi-calendar-check"></i> Date de mise à jour</label>
            <input type="date" name="dateMaj" class="form-control">
        </div>
        
        <hr>
        
        <!-- TYPE DE RESSOURCE -->
        <h5><i class="bi bi-tag"></i> Type de ressource</h5>
        <div class="radio-group">
            <label>
                <input type="radio" name="typeOption" value="existing" checked onchange="toggleTypeField()"> 
                Sélectionner existant
            </label>
            <label>
                <input type="radio" name="typeOption" value="new" onchange="toggleTypeField()"> 
                Créer nouveau
            </label>
        </div>
        
        <!-- Sélection type existant -->
        <div id="existingTypeDiv" class="mb-3">
            <select name="idType" class="form-select">
                <option value="">-- Sélectionner un type --</option>
                <c:forEach var="type" items="${types}">
                    <option value="${type.idTypRess}">${type.libelle}</option>
                </c:forEach>
            </select>
        </div>
        
        <!-- Nouveau type -->
        <div id="newTypeDiv" class="mb-3 new-field">
            <input type="text" name="nouveauType" class="form-control" placeholder="Nouveau type de ressource (ex: PDF, Vidéo...)">
        </div>
        
        <hr>
        
        <!-- SÉQUENCE -->
        <h5><i class="bi bi-diagram-3"></i> Séquence</h5>
        <div class="radio-group">
            <label>
                <input type="radio" name="seqOption" value="existing" checked onchange="toggleSeqField()"> 
                Sélectionner existante
            </label>
            <label>
                <input type="radio" name="seqOption" value="new" onchange="toggleSeqField()"> 
                Créer nouvelle
            </label>
        </div>
        
        <!-- Sélection séquence existante -->
        <div id="existingSeqDiv" class="mb-3">
            <select name="idSeq" class="form-select">
                <option value="">-- Sélectionner une séquence --</option>
                <c:forEach var="seq" items="${sequences}">
                    <option value="${seq.idSeq}">${seq.titreSequence}</option>
                </c:forEach>
            </select>
        </div>
        
        <!-- Nouvelle séquence -->
        <div id="newSeqDiv" class="mb-3 new-field">
            <input type="text" name="nouvelleSequence" class="form-control" placeholder="Titre de la nouvelle séquence">
            <textarea name="descriptionSequence" class="form-control mt-2" rows="2" placeholder="Description (optionnel)"></textarea>
        </div>
        
        <button type="submit" class="btn btn-success btn-save mt-3">
            <i class="bi bi-check-circle"></i> Enregistrer
        </button>
        
    </form>
</div>

<script>
    function toggleTypeField() {
        const option = document.querySelector('input[name="typeOption"]:checked').value;
        const existingDiv = document.getElementById('existingTypeDiv');
        const newDiv = document.getElementById('newTypeDiv');
        
        if (option === 'existing') {
            existingDiv.style.display = 'block';
            newDiv.style.display = 'none';
        } else {
            existingDiv.style.display = 'none';
            newDiv.style.display = 'block';
        }
    }
    
    function toggleSeqField() {
        const option = document.querySelector('input[name="seqOption"]:checked').value;
        const existingDiv = document.getElementById('existingSeqDiv');
        const newDiv = document.getElementById('newSeqDiv');
        
        if (option === 'existing') {
            existingDiv.style.display = 'block';
            newDiv.style.display = 'none';
        } else {
            existingDiv.style.display = 'none';
            newDiv.style.display = 'block';
        }
    }
    
    // Initialiser l'affichage
    toggleTypeField();
    toggleSeqField();
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>