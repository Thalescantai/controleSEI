document.addEventListener("DOMContentLoaded", function () {
    const menuToggle = document.getElementById("menu-toggle");
    const sidebar = document.getElementById("sidebar-menu");
  
    menuToggle.addEventListener("click", function () {
      sidebar.style.left = "0";
    });
  
    document.querySelector(".close-btn").addEventListener("click", function () {
      sidebar.style.left = "-250px";
    });
  });
  