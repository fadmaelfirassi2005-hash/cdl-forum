<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="dao.DBConnection" %>
<%@ page import="model.User" %>

<%
User user = (User) session.getAttribute("user");
if(user == null){ response.sendRedirect("login.jsp"); return; }

int moduleId = Integer.parseInt(request.getParameter("module_id"));
Connection con = DBConnection.getConnection();

String moduleName = "";
PreparedStatement mps = con.prepareStatement("SELECT name FROM modules WHERE id=?");
mps.setInt(1, moduleId);
ResultSet module = mps.executeQuery();
if(module.next()) moduleName = module.getString("name");

int totalReplies = 0;
PreparedStatement crps = con.prepareStatement(
  "SELECT COUNT(*) FROM replies r JOIN topics t ON r.topic_id=t.id WHERE t.module_id=?"
);
crps.setInt(1, moduleId);
ResultSet crrs = crps.executeQuery();
if(crrs.next()) totalReplies = crrs.getInt(1);

PreparedStatement ps = con.prepareStatement(
  "SELECT t.id, t.title, u.name, u.image, u.id AS uid, t.created_at " +
  "FROM topics t JOIN users u ON t.user_id=u.id " +
  "WHERE t.module_id=? ORDER BY t.id DESC"
);
ps.setInt(1, moduleId);
ResultSet topics = ps.executeQuery();

// Current user avatar
String userImg = (user.getImage() != null && !user.getImage().isEmpty()) ? user.getImage() : null;
String userAvatarUrl = userImg != null
  ? (userImg.startsWith("http") ? userImg : request.getContextPath() + "/images/" + userImg)
  : "https://ui-avatars.com/api/?name=" + java.net.URLEncoder.encode(user.getName(),"UTF-8") + "&background=1a56db&color=fff";
%>
<!DOCTYPE html>
<html>
<head>
<title><%=moduleName%> - CDL Forum</title>
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">
<style>
.post-owner-actions{display:flex;gap:6px;margin-left:auto}
.btn-edit,.btn-delete{padding:4px 12px;border-radius:6px;font-size:12px;font-weight:600;border:none;cursor:pointer;transition:background .2s}
.btn-edit{background:#e8f0fe;color:#1a56db}.btn-edit:hover{background:#c7d7fc}
.btn-delete{background:#fff0f0;color:#ef4444}.btn-delete:hover{background:#fecaca}
.modal-overlay{display:none;position:fixed;inset:0;background:rgba(0,0,0,.45);z-index:999;align-items:center;justify-content:center}
.modal-overlay.open{display:flex}
.modal{background:white;border-radius:16px;padding:32px;width:500px;box-shadow:0 20px 60px rgba(0,0,0,.2);animation:fadeInUp .2s ease}
.modal h3{font-family:var(--font-head);font-size:18px;margin-bottom:20px}
.modal input{width:100%;padding:12px 14px;border:1.5px solid var(--border);border-radius:8px;font-size:14px;font-family:var(--font);color:var(--text);background:var(--bg);outline:none;margin-bottom:16px;box-sizing:border-box}
.modal input:focus{border-color:var(--primary);background:white}
.modal-actions{display:flex;gap:10px;justify-content:flex-end}
.btn-cancel{padding:10px 20px;border-radius:8px;font-size:14px;font-weight:600;background:var(--bg);color:var(--text-muted);border:1.5px solid var(--border);cursor:pointer}
.btn-save{padding:10px 24px;border-radius:8px;font-size:14px;font-weight:600;background:var(--primary);color:white;border:none;cursor:pointer}
.btn-save:hover{background:var(--primary-dark)}
.reply-count-badge{display:inline-flex;align-items:center;gap:4px;background:var(--primary-light);color:var(--primary);font-size:12px;font-weight:600;padding:2px 8px;border-radius:99px}
.module-stats{display:flex;gap:20px;margin-top:10px}
.module-stat{font-size:13px;opacity:.85;display:flex;align-items:center;gap:5px}
.reply{position:relative;display:flex;align-items:center;gap:10px}
.reply-content{flex:1}
.reply-actions{display:flex;gap:4px;flex-shrink:0}
.reply-actions .btn-edit,.reply-actions .btn-delete{padding:3px 8px;font-size:11px}
</style>
</head>
<body>

<div class="forum-layout">

  <!-- SIDEBAR -->
  <div class="sidebar">
    <div class="logo">CDL Forum</div>
    <ul>
      <li><a href="dashboard.jsp">🏠 <span data-i18n="nav.dashboard">Dashboard</span></a></li>
      <li><a href="profile.jsp">👤 <span data-i18n="nav.profile">My Profile</span></a></li>
      <li class="active"><a href="dashboard.jsp">📚 <span data-i18n="nav.modules">Modules</span></a></li>
      <li><a href="<%=request.getContextPath()%>/logout">🚪 <span data-i18n="nav.logout">Logout</span></a></li>
    </ul>
    <div class="lang-switcher">
      <span style="color:#94a3b8;font-size:13px;">🌐 <span data-i18n="lang.label">Language</span></span>
      <select id="lang-select" onchange="setLang(this.value)">
        <option value="en">English</option>
        <option value="fr">Français</option>
      </select>
    </div>
  </div>

  <!-- FORUM FEED -->
  <div class="forum-main">

    <div class="module-header">
      <h2><%=moduleName%></h2>
      <p data-i18n="mod.subtitle">Community discussion — ask questions, share answers</p>
      <div class="module-stats">
        <span class="module-stat">💬 <%=totalReplies%> <span data-i18n="mod.replies">replies in this module</span></span>
      </div>
    </div>

    <!-- ASK BOX -->
    <div class="ask-box">
      <img src="<%=userAvatarUrl%>" class="ask-avatar"
           onerror="this.src='https://ui-avatars.com/api/?name=<%=java.net.URLEncoder.encode(user.getName(),"UTF-8")%>&background=1a56db&color=fff'">
      <form action="<%=request.getContextPath()%>/CreateTopicServlet" method="post">
        <input type="hidden" name="module_id" value="<%=moduleId%>">
        <input type="text" name="title" data-i18n-ph="ask.ph" placeholder="Ask a question about this module..." required>
        <button type="submit" data-i18n="ask.btn">Post</button>
      </form>
    </div>

    <!-- POSTS -->
    <%
    boolean hasPosts = false;
    while(topics.next()){
      hasPosts = true;
      int    topicId = topics.getInt("id");
      String tTitle  = topics.getString("title");
      String tName   = topics.getString("name");
      String tImg    = topics.getString("image");
      int    tOwner  = topics.getInt("uid");
      String tTime   = "";
      try { tTime = topics.getString("created_at"); } catch(Exception e){}

      String tAvatarUrl = (tImg != null && !tImg.isEmpty())
        ? (tImg.startsWith("http") ? tImg : request.getContextPath() + "/images/" + tImg)
        : "https://ui-avatars.com/api/?name=" + java.net.URLEncoder.encode(tName,"UTF-8") + "&background=1a56db&color=fff";

      // Fetch replies with user_id for ownership check
      PreparedStatement prs = con.prepareStatement(
        "SELECT r.id AS rid, r.message, r.user_id AS ruid, u.name AS uname, u.image AS uimg " +
        "FROM replies r JOIN users u ON r.user_id=u.id WHERE r.topic_id=? ORDER BY r.id ASC"
      );
      prs.setInt(1, topicId);
      ResultSet replies = prs.executeQuery();

      StringBuilder repliesHtml = new StringBuilder();
      int replyCount = 0;
      while(replies.next()){
        replyCount++;
        String rName   = replies.getString("uname");
        String rImg    = replies.getString("uimg");
        String rMsg    = replies.getString("message");
        int    rId     = replies.getInt("rid");
        int    rUid    = replies.getInt("ruid");
        boolean rOwner = (rUid == user.getId());

        String rAvatar = (rImg != null && !rImg.isEmpty())
          ? (rImg.startsWith("http") ? rImg : request.getContextPath() + "/images/" + rImg)
          : "https://ui-avatars.com/api/?name=" + java.net.URLEncoder.encode(rName,"UTF-8") + "&background=e2e8f0&color=1e293b";

        String escapedMsg = rMsg.replace("'","\\'").replace("\"","&quot;");

        repliesHtml.append("<div class='reply' id='reply-").append(rId).append("'>")
          .append("<img src='").append(rAvatar).append("'")
          .append(" onerror=\"this.src='https://ui-avatars.com/api/?name=")
          .append(java.net.URLEncoder.encode(rName,"UTF-8"))
          .append("&background=e2e8f0&color=1e293b'\">")
          .append("<div class='reply-content'>")
          .append("<div class='reply-author'>").append(rName).append("</div>")
          .append("<p>").append(rMsg).append("</p>")
          .append("</div>");

        if(rOwner){
          repliesHtml.append("<div class='reply-actions'>")
            .append("<button class='btn-edit' onclick=\"openEditReply(").append(rId).append(",'").append(escapedMsg).append("')\">✏️</button>")
            .append("<form action='").append(request.getContextPath()).append("/DeleteReplyServlet' method='post' style='display:inline'")
            .append(" onsubmit=\"return confirm('Delete this reply?')\">")
            .append("<input type='hidden' name='reply_id' value='").append(rId).append("'>")
            .append("<input type='hidden' name='module_id' value='").append(moduleId).append("'>")
            .append("<button type='submit' class='btn-delete'>🗑️</button>")
            .append("</form></div>");
        }
        repliesHtml.append("</div>");
      }

      boolean isOwner = (tOwner == user.getId());
    %>

    <div class="post" id="post-<%=topicId%>">
      <div class="post-body">
        <div class="post-header">
          <img src="<%=tAvatarUrl%>" class="avatar"
               onerror="this.src='https://ui-avatars.com/api/?name=<%=java.net.URLEncoder.encode(tName,"UTF-8")%>&background=1a56db&color=fff'">
          <div class="post-meta">
            <div class="author-name"><%=tName%></div>
            <div class="post-time"><%=tTime != null && !tTime.isEmpty() ? tTime : "Recently"%></div>
          </div>
          <% if(isOwner){ %>
          <div class="post-owner-actions">
            <button class="btn-edit" onclick="openEdit(<%=topicId%>,'<%=tTitle.replace("'","\\'")%>')">✏️ <span data-i18n="act.edit">Edit</span></button>
            <form action="<%=request.getContextPath()%>/DeleteTopicServlet" method="post" style="display:inline"
                  onsubmit="return confirm('Delete this question and all its replies?')">
              <input type="hidden" name="topic_id" value="<%=topicId%>">
              <input type="hidden" name="module_id" value="<%=moduleId%>">
              <button type="submit" class="btn-delete">🗑️ <span data-i18n="act.delete">Delete</span></button>
            </form>
          </div>
          <% } %>
        </div>
        <div class="post-title"><%=tTitle%></div>
      </div>

      <div class="post-actions">
        <button class="action-btn like-btn" onclick="toggleLike(this)">
          👍 <span data-i18n="action.like">Like</span>
        </button>
        <button class="action-btn" onclick="toggleReplies(<%=topicId%>)">
          💬 <span data-i18n="action.replies">Replies</span>
          <span class="reply-count-badge" id="badge-<%=topicId%>"><%=replyCount%></span>
        </button>
        <button class="action-btn" onclick="focusReply(<%=topicId%>)">
          ↩️ <span data-i18n="action.reply">Reply</span>
        </button>
      </div>

      <div class="replies-section" id="replies-<%=topicId%>"
           style="display:<%=replyCount>0?"flex":"none"%>;flex-direction:column;gap:8px;">
        <%=repliesHtml.toString()%>
      </div>

      <div class="reply-box">
        <img src="<%=userAvatarUrl%>"
             onerror="this.src='https://ui-avatars.com/api/?name=<%=java.net.URLEncoder.encode(user.getName(),"UTF-8")%>&background=1a56db&color=fff'">
        <form action="<%=request.getContextPath()%>/AddReplyServlet" method="post">
          <input type="hidden" name="topic_id" value="<%=topicId%>">
          <input type="hidden" name="module_id" value="<%=moduleId%>">
          <input type="text" name="message" id="reply-input-<%=topicId%>"
                 data-i18n-ph="reply.ph" placeholder="Write a reply..." required>
          <button type="submit" data-i18n="action.reply">Reply</button>
        </form>
      </div>
    </div>

    <%
    } // end while topics
    if(!hasPosts){ %>
    <div style="text-align:center;padding:60px 20px;color:var(--text-muted)">
      <div style="font-size:48px;margin-bottom:12px">💬</div>
      <p data-i18n="mod.empty">No questions yet. Be the first to ask!</p>
    </div>
    <% } %>

  </div><!-- .forum-main -->
</div><!-- .forum-layout -->

<!-- Edit Topic Modal -->
<div class="modal-overlay" id="editModal">
  <div class="modal">
    <h3 data-i18n="modal.edit">Edit Question</h3>
    <form action="<%=request.getContextPath()%>/EditTopicServlet" method="post">
      <input type="hidden" name="topic_id" id="edit-topic-id">
      <input type="hidden" name="module_id" value="<%=moduleId%>">
      <input type="text" name="title" id="edit-title" required>
      <div class="modal-actions">
        <button type="button" class="btn-cancel" onclick="closeEdit()" data-i18n="modal.cancel">Cancel</button>
        <button type="submit" class="btn-save" data-i18n="modal.save">Save</button>
      </div>
    </form>
  </div>
</div>

<!-- Edit Reply Modal -->
<div class="modal-overlay" id="editReplyModal">
  <div class="modal">
    <h3 data-i18n="modal.editreply">Edit Reply</h3>
    <form action="<%=request.getContextPath()%>/EditReplyServlet" method="post">
      <input type="hidden" name="reply_id" id="edit-reply-id">
      <input type="hidden" name="module_id" value="<%=moduleId%>">
      <input type="text" name="message" id="edit-reply-msg" required>
      <div class="modal-actions">
        <button type="button" class="btn-cancel" onclick="closeEditReply()" data-i18n="modal.cancel">Cancel</button>
        <button type="submit" class="btn-save" data-i18n="modal.save">Save</button>
      </div>
    </form>
  </div>
</div>

<footer class="footer">© 2026 CDL Forum — Computer Development Learning | EST</footer>

<script>
function toggleLike(btn){ btn.classList.toggle('liked'); }
function toggleReplies(id){ const el=document.getElementById('replies-'+id); if(el) el.style.display=el.style.display==='none'?'flex':'none'; }
function focusReply(id){ const inp=document.getElementById('reply-input-'+id); if(inp){inp.scrollIntoView({behavior:'smooth',block:'center'});inp.focus();} }
function openEdit(topicId,title){ document.getElementById('edit-topic-id').value=topicId; document.getElementById('edit-title').value=title; document.getElementById('editModal').classList.add('open'); }
function closeEdit(){ document.getElementById('editModal').classList.remove('open'); }
function openEditReply(rId,msg){ document.getElementById('edit-reply-id').value=rId; document.getElementById('edit-reply-msg').value=msg; document.getElementById('editReplyModal').classList.add('open'); }
function closeEditReply(){ document.getElementById('editReplyModal').classList.remove('open'); }
document.getElementById('editModal').addEventListener('click',function(e){if(e.target===this)closeEdit();});
document.getElementById('editReplyModal').addEventListener('click',function(e){if(e.target===this)closeEditReply();});

const i18n={
  en:{"nav.dashboard":"Dashboard","nav.profile":"My Profile","nav.modules":"Modules","nav.logout":"Logout","lang.label":"Language","mod.subtitle":"Community discussion — ask questions, share answers","mod.replies":"replies in this module","ask.ph":"Ask a question about this module...","ask.btn":"Post","action.like":"Like","action.replies":"Replies","action.reply":"Reply","reply.ph":"Write a reply...","act.edit":"Edit","act.delete":"Delete","modal.edit":"Edit Question","modal.editreply":"Edit Reply","modal.cancel":"Cancel","modal.save":"Save","mod.empty":"No questions yet. Be the first to ask!"},
  fr:{"nav.dashboard":"Tableau de bord","nav.profile":"Mon Profil","nav.modules":"Modules","nav.logout":"Déconnexion","lang.label":"Langue","mod.subtitle":"Discussion communautaire — posez des questions, partagez des réponses","mod.replies":"réponses dans ce module","ask.ph":"Posez une question sur ce module...","ask.btn":"Publier","action.like":"J'aime","action.replies":"Réponses","action.reply":"Répondre","reply.ph":"Écrire une réponse...","act.edit":"Modifier","act.delete":"Supprimer","modal.edit":"Modifier la Question","modal.editreply":"Modifier la Réponse","modal.cancel":"Annuler","modal.save":"Enregistrer","mod.empty":"Aucune question pour l'instant. Soyez le premier !"}
};
function setLang(lang){localStorage.setItem('cdl_lang',lang);document.querySelectorAll('[data-i18n]').forEach(el=>{const k=el.getAttribute('data-i18n');if(i18n[lang]&&i18n[lang][k])el.textContent=i18n[lang][k];});document.querySelectorAll('[data-i18n-ph]').forEach(el=>{const k=el.getAttribute('data-i18n-ph');if(i18n[lang]&&i18n[lang][k])el.placeholder=i18n[lang][k];});}
(function(){const s=localStorage.getItem('cdl_lang')||'en';document.getElementById('lang-select').value=s;setLang(s);})();
</script>
</body>
</html>
