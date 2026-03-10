<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="model.User" %>
<%
User user = (User) session.getAttribute("user");
if(user == null){ response.sendRedirect("login.jsp"); return; }
String img = user.getImage();
if(img == null || img.isEmpty()) img = "default.png";
String imgSrc = img.startsWith("http") ? img : request.getContextPath() + "/images/" + img;
%>
<!DOCTYPE html>
<html>
<head>
<title>My Profile - CDL Forum</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
</head>
<body>
<div class="dashboard">
  <div class="sidebar">
    <div class="logo">CDL Forum</div>
    <ul>
      <li><a href="dashboard.jsp">🏠 <span data-i18n="nav.dashboard">Dashboard</span></a></li>
      <li class="active"><a href="profile.jsp">👤 <span data-i18n="nav.profile">My Profile</span></a></li>
      <li><a href="dashboard.jsp">📚 <span data-i18n="nav.modules">Modules</span></a></li>
      <li><a href="<%=request.getContextPath()%>/logout">🚪 <span data-i18n="nav.logout">Logout</span></a></li>
    </ul>
    <div class="lang-switcher">
      🌐 <select id="lang-select" onchange="setLang(this.value)">
        <option value="en">English</option>
        <option value="fr">Français</option>
      </select>
    </div>
  </div>
  <div class="main">
    <div class="profile-card">
      <h1 data-i18n="prof.title">Edit Profile</h1>
      <form action="<%=request.getContextPath()%>/updateProfile" method="post" enctype="multipart/form-data">
        <div class="profile-image">
          <img id="preview" src="<%=imgSrc%>" class="avatar-big"
               onerror="this.src='https://ui-avatars.com/api/?name=<%=user.getName()%>&background=1a56db&color=fff'">
          <input type="file" name="profileImage" accept="image/*" onchange="previewImg(this)">
        </div>
        <label data-i18n="prof.name">Name</label>
        <input type="text" name="name" value="<%=user.getName()%>" required>
        <label data-i18n="prof.email">Email</label>
        <input type="email" name="email" value="<%=user.getEmail()%>" required>
        <label data-i18n="prof.pwd">Password</label>
        <input type="password" name="password" placeholder="New password (leave blank to keep)">
        <button type="submit" class="update-btn" data-i18n="prof.btn">Update Profile</button>
      </form>
    </div>
  </div>
</div>
<footer class="footer">© 2026 CDL Forum — Computer Development Learning | EST</footer>
<script>
function previewImg(input){if(input.files&&input.files[0]){const r=new FileReader();r.onload=e=>document.getElementById('preview').src=e.target.result;r.readAsDataURL(input.files[0]);}}
const i18n={
  en:{"nav.dashboard":"Dashboard","nav.profile":"My Profile","nav.modules":"Modules","nav.logout":"Logout","prof.title":"Edit Profile","prof.name":"Name","prof.email":"Email","prof.pwd":"Password","prof.btn":"Update Profile"},
  fr:{"nav.dashboard":"Tableau de bord","nav.profile":"Mon Profil","nav.modules":"Modules","nav.logout":"Déconnexion","prof.title":"Modifier le Profil","prof.name":"Nom","prof.email":"Email","prof.pwd":"Mot de passe","prof.btn":"Mettre à jour le Profil"}
};
function setLang(lang){localStorage.setItem('cdl_lang',lang);document.querySelectorAll('[data-i18n]').forEach(el=>{const k=el.getAttribute('data-i18n');if(i18n[lang][k])el.textContent=i18n[lang][k];});}
(function(){const s=localStorage.getItem('cdl_lang')||'en';document.getElementById('lang-select').value=s;setLang(s);})();
</script>
</body>
</html>
