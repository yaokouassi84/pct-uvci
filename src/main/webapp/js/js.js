// ACTIVE MENU

const links = document.querySelectorAll(".menu a");

links.forEach(link => {

    link.addEventListener("click", function(){

        links.forEach(l => l.classList.remove("active"));

        this.classList.add("active");

    });

});

// LOGOUT

const logoutBtn = document.getElementById("logoutBtn");

logoutBtn.addEventListener("click", function(e){

    e.preventDefault();

    const confirmation = confirm(
        "Voulez-vous vraiment vous déconnecter ?"
    );

    if(confirmation){

        window.location.href = "login.html";

    }

});

document.addEventListener("DOMContentLoaded", function(){

    const dropdown =
        document.querySelector(".dropdown-menu-custom");

    const toggle =
        document.querySelector(".dropdown-toggle-custom");

    toggle.addEventListener("click", function(e){

        e.preventDefault();

        dropdown.classList.toggle("active");

    });

});