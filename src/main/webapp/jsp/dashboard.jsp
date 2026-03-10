<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="dao.DashboardDAO" %>
<%@ page import="model.User" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="dao.ModuleDAO" %>

<%
User user = (User) session.getAttribute("user");
if(user == null){ response.sendRedirect("../jsp/login.jsp"); return; }

ModuleDAO moduleDAO = new ModuleDAO();
ResultSet modules = moduleDAO.getAllModules();

DashboardDAO dao = new DashboardDAO();
int users        = dao.countUsers();
int modulesCount = dao.countModules();
int topics       = dao.countTopics();
int replies      = dao.countReplies();
ResultSet latest = dao.latestTopics();

String userImg = (user.getImage() != null && !user.getImage().isEmpty()) ? user.getImage() : null;
String userAvatarUrl = userImg != null
  ? userImg.startsWith("http") ? userImg : request.getContextPath() + "/images/" + userImg
  : "https://ui-avatars.com/api/?name=" + java.net.URLEncoder.encode(user.getName(),"UTF-8") + "&background=1a56db&color=fff";
%>
<!DOCTYPE html>
<html>
<head>
<title>Dashboard - CDL Forum</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
<style>
/* Fix language switcher readability */
.lang-switcher {
  margin-top: auto;
  padding: 16px 8px 0;
  border-top: 1px solid rgba(255,255,255,.1);
  display: flex;
  flex-direction: column;
  gap: 6px;
}
.lang-switcher label {
  font-size: 12px;
  color: #94a3b8;
  text-transform: uppercase;
  letter-spacing: .5px;
  font-weight: 600;
}
.lang-switcher select {
  width: 100%;
  padding: 9px 12px;
  border-radius: 8px;
  border: 1px solid rgba(255,255,255,.2);
  background: rgba(255,255,255,.1);
  color: white;
  font-size: 14px;
  font-weight: 500;
  outline: none;
  cursor: pointer;
  appearance: none;
  -webkit-appearance: none;
  background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='12' height='12' viewBox='0 0 12 12'%3E%3Cpath fill='white' d='M6 8L1 3h10z'/%3E%3C/svg%3E");
  background-repeat: no-repeat;
  background-position: right 10px center;
  padding-right: 28px;
}
.lang-switcher select option {
  background: #1e293b;
  color: white;
}

/* dashboard flex layout */
.dash-wrapper { display: flex; }
</style>
</head>
<body>

<div class="dashboard">

  <!-- SIDEBAR -->
  <div class="sidebar">
    <div class="logo">CDL Forum</div>
    <ul>
      <li class="active"><a href="dashboard.jsp">🏠 <span data-i18n="nav.dashboard">Dashboard</span></a></li>
      <li><a href="profile.jsp">👤 <span data-i18n="nav.profile">My Profile</span></a></li>
      <li><a href="<%=request.getContextPath()%>/logout">🚪 <span data-i18n="nav.logout">Logout</span></a></li>
    </ul>
    <div class="lang-switcher">
      <label>🌐 <span data-i18n="lang.label">Language</span></label>
      <select id="lang-select" onchange="setLang(this.value)">
        <option value="en">🇬🇧 English</option>
        <option value="fr">🇫🇷 Français</option>
      </select>
    </div>
  </div>

  <!-- MAIN -->
  <div class="main">
    <div class="topbar">
      <h1>👋 <span data-i18n="dash.welcome">Welcome</span>, <%= user.getName() %></h1>
      <input type="text" data-i18n-ph="dash.search" placeholder="Search module...">
    </div>

    <!-- STATS -->
    <div class="stats">
      <div class="card">
        <h4 data-i18n="stat.students">Students</h4>
        <p><%= users %></p>
      </div>
      <div class="card">
        <h3 data-i18n="stat.topics">Topics</h3>
        <p><%= topics %></p>
      </div>
      <div class="card">
        <h3 data-i18n="stat.modules">Modules</h3>
        <p><%=modulesCount%></p>
      </div>
      <div class="card">
        <h4 data-i18n="stat.replies">Total Replies</h4>
        <p><%= replies %></p>
      </div>
    </div>

    <div class="dash-wrapper">
      <div style="flex:1">

        <!-- MODULES -->
        <h2 class="section-title">📚 <span data-i18n="nav.modules">Modules</span></h2>
        <div class="modules">
        <%
        ModuleDAO moduleDAO2 = new ModuleDAO();
        ResultSet modules2 = moduleDAO2.getAllModules();
        while(modules2.next()){
          int moduleId = modules2.getInt("id");
          int topicCount = dao.countTopicsByModule(moduleId);
        %>
          <a href="module.jsp?module_id=<%=moduleId%>" class="module-card">
            <h3><%=modules2.getString("name")%></h3>
            <p><%=topicCount%> <span data-i18n="stat.topics">Topics</span></p>
          </a>
        <% } %>
        </div>

        <!-- LATEST DISCUSSIONS -->
        <h2 class="section-title">💬 <span data-i18n="dash.latest">Latest Discussions</span></h2>
        <table>
          <tr>
            <th data-i18n="th.topic">Topic</th>
            <th data-i18n="th.module">Module</th>
            <th data-i18n="th.author">Author</th>
          </tr>
          <%
          while(latest != null && latest.next()){
          %>
          <tr>
            <td><a href="module.jsp?module_id=<%=latest.getInt("id")%>"><%=latest.getString("title")%></a></td>
            <td><%=latest.getString("module")%></td>
            <td><%=latest.getString("name")%></td>
          </tr>
          <% } %>
        </table>

      </div>

      <!-- RIGHT PANEL -->
      <div class="right">
        <div class="profile">
          <img src="<%=userAvatarUrl%>" class="user-avatar"
               onerror="this.src='https://ui-avatars.com/api/?name=<%=java.net.URLEncoder.encode(user.getName(),"UTF-8")%>&background=1a56db&color=fff'">
          <strong style="font-size:15px;margin-top:6px"><%= user.getName() %></strong>
          <span style="font-size:12px;color:var(--text-muted)"><%= user.getEmail() %></span>
          <a href="profile.jsp"><button class="edit-profile-btn" data-i18n="dash.editprofile">Edit Profile</button></a>
        </div>

        <div class="guide-box">
          <h3>📘 <span data-i18n="guide.title">Quick Guide</span></h3>
          <ul>
            <li data-i18n="guide.1">📚 Choose a module to see discussions</li>
            <li data-i18n="guide.2">💬 Open a topic to read replies</li>
            <li data-i18n="guide.3">✏ Post a question to start a discussion</li>
            <li data-i18n="guide.4">🗑 You can edit or delete your own topics</li>
          </ul>
        </div>
      </div>
    </div>

  </div><!-- .main -->
</div><!-- .dashboard -->

<footer class="footer">© 2026 CDL Forum — Computer Development Learning | EST</footer>

<script>
const i18n={
  en:{
    "nav.dashboard":"Dashboard","nav.profile":"My Profile","nav.logout":"Logout",
    "lang.label":"Language",
    "dash.welcome":"Welcome","dash.search":"Search module...",
    "stat.students":"Students","stat.topics":"Topics","stat.modules":"Modules","stat.replies":"Total Replies",
    "nav.modules":"Modules",
    "dash.latest":"Latest Discussions",
    "th.topic":"Topic","th.module":"Module","th.author":"Author",
    "dash.editprofile":"Edit Profile",
    "guide.title":"Quick Guide",
    "guide.1":"📚 Choose a module to see discussions",
    "guide.2":"💬 Open a topic to read replies",
    "guide.3":"✏ Post a question to start a discussion",
    "guide.4":"🗑 You can edit or delete your own topics"
  },
  fr:{
    "nav.dashboard":"Tableau de bord","nav.profile":"Mon Profil","nav.logout":"Déconnexion",
    "lang.label":"Langue",
    "dash.welcome":"Bienvenue","dash.search":"Rechercher un module...",
    "stat.students":"Étudiants","stat.topics":"Sujets","stat.modules":"Modules","stat.replies":"Total Réponses",
    "nav.modules":"Modules",
    "dash.latest":"Dernières Discussions",
    "th.topic":"Sujet","th.module":"Module","th.author":"Auteur",
    "dash.editprofile":"Modifier le Profil",
    "guide.title":"Guide Rapide",
    "guide.1":"📚 Choisissez un module pour voir les discussions",
    "guide.2":"💬 Ouvrez un sujet pour lire les réponses",
    "guide.3":"✏ Postez une question pour démarrer une discussion",
    "guide.4":"🗑 Vous pouvez modifier ou supprimer vos propres sujets"
  }
};
function setLang(lang){
  localStorage.setItem('cdl_lang',lang);
  document.querySelectorAll('[data-i18n]').forEach(el=>{
    const k=el.getAttribute('data-i18n');
    if(i18n[lang]&&i18n[lang][k]) el.textContent=i18n[lang][k];
  });
  const ph = document.querySelector('[data-i18n-ph]');
  if(ph && i18n[lang]['dash.search']) ph.placeholder = i18n[lang]['dash.search'];
}
(function(){
  const s=localStorage.getItem('cdl_lang')||'en';
  document.getElementById('lang-select').value=s;
  setLang(s);
})();
</script>
</body>
</html>
