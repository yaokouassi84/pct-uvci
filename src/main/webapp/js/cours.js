document
.getElementById("coursForm")
.addEventListener("submit", function(e){

    let heures =
        document.getElementsByName(
            "nbreHeuresBase")[0].value;

    if(heures <= 0){

        alert(
            "Le nombre d'heures doit être supérieur à 0");

        e.preventDefault();
    }
});