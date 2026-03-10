<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Register - CDL Forum</title>
<link rel="stylesheet" href="../css/style.css">
</head>
<body>

<header class="navbar">
  <div class="logo">CDL Forum</div>
  <nav class="nav-links">
    <a href="../index.jsp" data-i18n="nav.home">Home</a>
    <div class="language">🌐
      <select id="lang-select" onchange="setLang(this.value)">
        <option value="en">English</option>
        <option value="fr">Français</option>
      </select>
    </div>
    <a href="login.jsp" data-i18n="nav.login">Login</a>
  </nav>
</header>

<section class="register-page">
  <div class="register-card">
    <h2 data-i18n="reg.title">Create Account</h2>
    <p class="auth-subtitle" data-i18n="reg.sub">Join the CDL student community</p>

    <form action="<%=request.getContextPath()%>/registerUser" method="post" enctype="multipart/form-data">

      <div class="profile-upload">
        <img id="preview" src="https://ui-avatars.com/api/?name=CDL&background=1a56db&color=fff" alt="Preview">
        <input type="file" name="profileImage" accept="image/*" onchange="previewImg(this)">
      </div>

      <div class="row">
        <div class="input-group">
          <label data-i18n="reg.name">Full Name</label>
          <input type="text" name="name" placeholder="Ahmed Benali" required>
        </div>
        <div class="input-group">
          <label data-i18n="reg.email">Email</label>
          <input type="email" name="email" placeholder="you@example.com" required>
        </div>
      </div>

      <label data-i18n="reg.pwd">Password</label>
      <input type="password" name="password" placeholder="••••••••" required>

      <label data-i18n="reg.about">About (optional)</label>
      <textarea name="about" placeholder="Tell us about yourself..."></textarea>

      <button type="submit" class="create-btn" data-i18n="reg.btn">Create Account</button>
    </form>

    <p class="login-link">
      <span data-i18n="reg.hasacc">Already have an account? </span>
      <a href="login.jsp" data-i18n="reg.login">Sign in</a>
    </p>
  </div>
</section>

<script>
function previewImg(input){if(input.files&&input.files[0]){const r=new FileReader();r.onload=e=>document.getElementById('preview').src=e.target.result;r.readAsDataURL(input.files[0]);}}
const i18n={
  en:{"nav.home":"Home","nav.login":"Login","reg.title":"Create Account","reg.sub":"Join the CDL student community","reg.name":"Full Name","reg.email":"Email","reg.pwd":"Password","reg.about":"About (optional)","reg.btn":"Create Account","reg.hasacc":"Already have an account? ","reg.login":"Sign in"},
  fr:{"nav.home":"Accueil","nav.login":"Connexion","reg.title":"Créer un Compte","reg.sub":"Rejoignez la communauté CDL","reg.name":"Nom Complet","reg.email":"Email","reg.pwd":"Mot de passe","reg.about":"À propos (optionnel)","reg.btn":"Créer le Compte","reg.hasacc":"Déjà un compte ? ","reg.login":"Se connecter"}
};
function setLang(lang){localStorage.setItem('cdl_lang',lang);document.querySelectorAll('[data-i18n]').forEach(el=>{const k=el.getAttribute('data-i18n');if(i18n[lang][k])el.textContent=i18n[lang][k];});}
(function(){const s=localStorage.getItem('cdl_lang')||'en';document.getElementById('lang-select').value=s;setLang(s);})();
</script>
</body>
</html>
