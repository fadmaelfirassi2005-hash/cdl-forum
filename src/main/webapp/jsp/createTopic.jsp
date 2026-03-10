<%

int moduleId = Integer.parseInt(request.getParameter("module_id"));

%>

<form action="../CreateTopicServlet" method="post">

<input type="hidden" name="module_id" value="<%=moduleId%>">

<input type="text" name="title" placeholder="Ask your question..." required>

<button type="submit">Post</button>

</form>