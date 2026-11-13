window.addEventListener("message", function(event) {
    const data = event.data;
    if (data.action === "open") {
        document.getElementById("veh-img").src = data.vehiculo.imagen;
        document.getElementById("veh-name").textContent = data.vehiculo.nombre;
        document.getElementById("veh-desc").textContent = data.vehiculo.descripcion;
        document.querySelector(".header-title").textContent = data.vehiculo.nombre_server.nombre;
        document.querySelector(".header-subtitle").textContent = data.vehiculo.nombre_server.informacion;

        document.getElementById("speed-value").textContent = data.vehiculo.prestaciones.velocidad;
        document.getElementById("accel-value").textContent = data.vehiculo.prestaciones.aceleracion;
        document.getElementById("fuel-value").textContent = data.vehiculo.prestaciones.consumo;

        document.body.style.display = "block";
        lucide.createIcons(); 

        const openAudio = document.getElementById('open-sound');
        if (openAudio) {
            openAudio.volume = 0.3;
            openAudio.currentTime = 0;
            openAudio.play();
        }
    } else if (data.action === "close") {
        document.body.style.display = "none";
    }
});


document.getElementById("btn-reclamar").addEventListener("click", function() {
    fetch(`https://${GetParentResourceName()}/recogerVehiculo`, {
        method: "POST"
    });
});

document.getElementById("btn-cancelar").addEventListener("click", function() {
    fetch(`https://${GetParentResourceName()}/cerrarMenu`, {
        method: "POST"
    });
    document.body.style.display = "none";
});

document.querySelectorAll(".btn").forEach(button => {
    button.addEventListener("mouseenter", () => {
        const audio = document.getElementById('hover-sound');
        if (audio) {
            audio.currentTime = 0;
            audio.play();
        }
    });
});

