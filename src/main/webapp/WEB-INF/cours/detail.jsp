<form action="${pageContext.request.contextPath}/update-cours"
      method="post">

    <input type="hidden"
           name="idCrs"
           value="${cours.idCrs}">

    <input type="number"
           name="nbreHeuresBase"
           value="${cours.nbreHeuresBase}">

    <input type="number"
           name="nombreCrct"
           value="${cours.nombreCrct}">

    <input type="number"
           name="volumeHoraire"
           value="${cours.volumeHoraire}">

    <input type="number"
           name="idSpec"
           value="${cours.specialite.idSpec}">

    <input type="number"
           name="idSem"
           value="${cours.semestre.idSem}">

    <input type="number"
           name="idEns"
           value="${cours.enseignant.idEns}">

    <button type="submit">
        Modifier
    </button>

</form>