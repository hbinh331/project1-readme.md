<nav class="navbar bg-body-tertiary shadow-sm mb-4">
    <div class="container">
        <a class="navbar-brand fw-bold" href="/index.php">README.md</a>
        <button id="theme-btn" class="btn btn-outline-secondary btn-sm">Sáng / Tối</button>
        <script>
            document.getElementById("theme-btn").addEventListener("click", function(){
                const html = document.documentElement;
                const newTheme = html.dataset.bsTheme === "dark" ? "light" : "dark";
                html.dataset.bsTheme = newTheme;
                localStorage.setItem("theme", newTheme);
            });
        </script>
    </div>
</nav>
