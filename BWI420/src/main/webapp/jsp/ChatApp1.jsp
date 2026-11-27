<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="de.hwg_lu.bwi420.ChatEntry" %>
        <%@ page import="java.sql.*" %>
<%@ page import="de.hwg_lu.bwi.jdbc.PostgreSQLAccess" %>
        <%@ page import="java.util.HashSet" %>
        
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<jsp:useBean id="chatBean"
    class="de.hwg_lu.bwi420.ChatBean"
    scope="session" />
    <%
%>
    
    <%--Below your existing <jsp:setProperty> lines and above <jsp:forward>, add: --%>
    
    <%
    
String beitrag = request.getParameter("beitrag");
String shout = request.getParameter("shout");
String loud = request.getParameter("loud");


if (beitrag != null && !beitrag.trim().isEmpty()) {

    if (shout != null) {
        beitrag = beitrag.toUpperCase();
    }

    ChatEntry entry = new ChatEntry(
        chatBean.getNickname(),
        beitrag,
        loud != null
    );

    chatBean.getChatEntries().add(entry);
}
%>

<%
if (request.getParameter("nickname") != null) {
    chatBean.setNickname(request.getParameter("nickname"));
}

if (request.getParameter("avatar") != null) {
    chatBean.setAvatar(request.getParameter("avatar"));
}
%>
<% if ("nickname".equals(request.getParameter("aktion"))) { %>

    <jsp:forward page="ChatNicknameView.jsp" />



<% } else if ("speichern".equals(request.getParameter("aktion"))) { %>

   <%
   Connection con = new PostgreSQLAccess().getConnection();
String sql = "INSERT INTO entry (nickname, text, loud) VALUES (?, ?, ?)";
PreparedStatement prep = con.prepareStatement(sql);

for (ChatEntry entry : chatBean.getChatEntries()) {

    prep.setString(1, entry.getNickname());
    prep.setString(2, entry.getText());
    prep.setBoolean(3, entry.isLoud());

    prep.executeUpdate();
}
prep.close();
con.close();
%>
    <jsp:forward page="ChatMainView.jsp" />

<% } else if ("statistik".equals(request.getParameter("aktion"))) { %>

    <%
    
    
    
    HashSet<String> teilnehmer = new HashSet<String>();
    for (ChatEntry entry : chatBean.getChatEntries()) {
        teilnehmer.add(entry.getNickname());
    }

    System.out.println("Anzahl Teilnehmer: " + teilnehmer.size());
    %>

    <jsp:forward page="ChatMainView.jsp" />
    
<% } else { %>

    <jsp:forward page="ChatMainView.jsp" />

<% } %>



</body>
</html>