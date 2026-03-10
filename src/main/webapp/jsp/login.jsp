<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Login - CDL Forum</title>
<link rel="stylesheet" href="../css/style.css">
</head>
<body>

<header class="navbar">
  <div class="logo">CDL Forum</div>
  <nav class="nav-links">
    <a href="../index.jsp" data-i18n="nav.home">Home</a>
    <a href="#" data-i18n="nav.contact">Contact</a>
    <div class="language">🌐
      <select id="lang-select" onchange="setLang(this.value)">
        <option value="en">English</option>
        <option value="fr">Français</option>
      </select>
    </div>
  </nav>
</header>

<section class="login-page">
  <div class="auth-box">
    <div class="login-icon">👩‍💻</div>
    <h2 data-i18n="login.title">Sign In</h2>
    <p class="auth-subtitle" data-i18n="login.sub">Welcome back! Please enter your details.</p>

    <% String error = (String) request.getAttribute("error"); %>
    <% if(error != null){ %>
      <p style="color:#ef4444;text-align:center;font-size:13px;margin-bottom:12px;"><%=error%></p>
    <% } %>

    <form action="<%=request.getContextPath()%>/loginUser" method="post">
      <label data-i18n="login.email">Email</label>
      <input type="email" name="email" placeholder="you@example.com" required>
      <label data-i18n="login.pwd">Password</label>
      <input type="password" name="password" placeholder="••••••••" required>
      <button type="submit" class="btn-main" data-i18n="login.btn">Login</button>
    </form>

    <p class="register-link">
      <span data-i18n="login.noacc">Don't have an account? </span>
      <a href="register.jsp" data-i18n="login.create">Create account</a>
    </p>
  </div>
</section>

<script>
const i18n = {
  en:{"nav.home":"Home","nav.contact":"Contact","login.title":"Sign In","login.sub":"Welcome back! Please enter your details.","login.email":"Email","login.pwd":"Password","login.btn":"Login","login.noacc":"Don't have an account? ","login.create":"Create account"},
  fr:{"nav.home":"Accueil","nav.contact":"Contact","login.title":"Connexion","login.sub":"Bon retour ! Veuillez saisir vos informations.","login.email":"Email","login.pwd":"Mot de passe","login.btn":"Se connecter","login.noacc":"Pas encore de compte ? ","login.create":"Créer un compte"}
};
function setLang(lang){localStorage.setItem('cdl_lang',lang);document.querySelectorAll('[data-i18n]').forEach(el=>{const k=el.getAttribute('data-i18n');if(i18n[lang][k])el.textContent=i18n[lang][k];});}
(function(){const s=localStorage.getItem('cdl_lang')||'en';document.getElementById('lang-select').value=s;setLang(s);})();
</script>
</body>
</html>
