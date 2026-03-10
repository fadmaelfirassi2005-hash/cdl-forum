<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en" id="html-root">
<head>
<title>CDL Forum</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>

<header class="navbar">
  <div class="logo">CDL Forum</div>
  <nav class="nav-links">
    <a href="#" data-i18n="nav.contact">Contact</a>
    <div class="language">
      🌐
      <select id="lang-select" onchange="setLang(this.value)">
        <option value="en">English</option>
        <option value="fr">Français</option>
      </select>
    </div>
    <a href="jsp/login.jsp" class="btn-main" data-i18n="nav.signin">Sign in</a>
  </nav>
</header>

<section class="hero">
  <div class="hero-text">
    <h1><span data-i18n="hero.learn">Learn</span> <span data-i18n="hero.together"> together with CDL students</span></h1>
    <p data-i18n="hero.desc">CDL Forum is a discussion platform for students of the Computer Development License program at Ibn Zohr University.</p>
    <ul>
      <li data-i18n="hero.li1">Ask questions about modules</li>
      <li data-i18n="hero.li2">Share solutions and explanations</li>
      <li data-i18n="hero.li3">Collaborate with classmates</li>
    </ul>
    <div class="buttons">
      <a href="jsp/login.jsp" class="btn-main" data-i18n="hero.join">Join the Forum</a>
      <a href="jsp/login.jsp" class="btn-outline" data-i18n="hero.ask">Ask a Question</a>
    </div>
  </div>
  <div class="hero-image">
    <div class="shape"></div>
    <img src="https://images.unsplash.com/photo-1543269865-cbf427effbad?w=800" alt="Students">
  </div>
</section>

<script>
const i18n = {
  en: {
    "nav.contact":"Contact","nav.signin":"Sign in",
    "hero.learn":"Learn","hero.together":" together with CDL students",
    "hero.desc":"CDL Forum is a discussion platform for students of the Computer Development License program at Ibn Zohr University.",
    "hero.li1":"Ask questions about modules","hero.li2":"Share solutions and explanations","hero.li3":"Collaborate with classmates",
    "hero.join":"Join the Forum","hero.ask":"Ask a Question"
  },
  fr: {
    "nav.contact":"Contact","nav.signin":"Se connecter",
    "hero.learn":"Apprenez","hero.together":" ensemble avec les étudiants CDL",
    "hero.desc":"CDL Forum est une plateforme de discussion pour les étudiants de la Licence Développement Informatique de l'Université Ibn Zohr.",
    "hero.li1":"Posez des questions sur les modules","hero.li2":"Partagez des solutions et explications","hero.li3":"Collaborez avec vos camarades",
    "hero.join":"Rejoindre le Forum","hero.ask":"Poser une Question"
  }
};
function setLang(lang){
  localStorage.setItem('cdl_lang', lang);
  document.querySelectorAll('[data-i18n]').forEach(el=>{
    const key = el.getAttribute('data-i18n');
    if(i18n[lang][key]) el.textContent = i18n[lang][key];
  });
}
(function(){
  const saved = localStorage.getItem('cdl_lang') || 'en';
  document.getElementById('lang-select').value = saved;
  setLang(saved);
})();
</script>
</body>
</html>
