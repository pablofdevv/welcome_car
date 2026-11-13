// Bridge NUI callbacks (ES5 compatible)
(function () {
  function post(resource, cb) {
    try {
      if (window.fetch) {
        var url = "https://" + GetParentResourceName() + "/" + resource;
        fetch(url, { method: "POST", headers: { "Content-Type": "application/json" }, body: "{}" })
          .then(function(){ if (cb) cb(); })
          .catch(function(){ if (cb) cb(); });
      } else if (typeof $ !== "undefined" && $.post) {
        $.post("https://" + GetParentResourceName() + "/" + resource, JSON.stringify({}));
        if (cb) cb();
      }
    } catch (e) {
      if (cb) cb();
    }
  }

  function hideUI() {
    try { document.body.style.display = "none"; } catch(e) {}
  }

  document.addEventListener("DOMContentLoaded", function () {
    var claim = document.getElementById("btn-reclamar");
    var cancel = document.getElementById("btn-cancelar");
    if (claim) {
      claim.addEventListener("click", function () {
        post("reclamar", hideUI);
      });
    }
    if (cancel) {
      cancel.addEventListener("click", function () {
        post("cancelar", hideUI);
      });
    }
  });
})();