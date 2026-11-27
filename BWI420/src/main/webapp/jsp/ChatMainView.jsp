<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="de.hwg_lu.bwi420.ChatEntry" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>BWI420 Chatroom</title>
<link rel="stylesheet" href="../css/Chat.css">

<script>
function scanChat() {
	

	let chat = document.querySelector(".chatBox");
	
    let text = chat.innerHTML;

    if (text.includes("Bomb") || text.includes("bomb")) {

    	  alert("Alarm! Verdächtiges Wort gefunden!");
    
    	  chat.innerHTML = "Chat wurde geschlossen wegen Bombenalarm";
    	  chat.classList.add("alarm");
    	  
    }
}
</script>

</head>

<body>


<jsp:useBean id="chatBean"
             class="de.hwg_lu.bwi420.ChatBean"
             scope="session" />

<h1>Willkommen im BWI420-Chatroom Tell & Shout </h1>

    
    <div class="avatarBereich">
    
    <span> 
     Aktueller Nickname:
     
     <jsp:getProperty name="chatBean" property="nickname" />
     
     </span>

    
<img src="../img/${chatBean.avatar}" alt="Avatar">

</div>


<div class="chatBox">
    <% for (ChatEntry entry : chatBean.getChatEntries()) { %>
        <p>
        
    <%= entry.getDateTime() %>
    <%= entry.getNickname() %>
    
   <% if (entry.isLoud()) { %>
    <b><%= entry.getText() %></b>
<% } else { %>
    <%= entry.getText() %>
<% } %>

        </p>
    <% } %>
</div>

<form action="ChatApp1.jsp" method="post"> <%--form allows users to type a message and choose whether to shout or make it loud. --%>
    Dein Beitrag:
    <input type="text" name="beitrag">
    <button type="submit">Tell it</button>

    shout: <input type="checkbox" name="shout">
    loud: <input type="checkbox" name="loud">
    
    <button type="submit" name="aktion" value="nickname">anderer Nickname</button>

  
    <button type="submit" name="aktion" value="speichern">speichere Chat in DB</button>
    
    
    <button type="submit" name="aktion" value="statistik">Statistik</button>
    
    
   
    <button type="button" onclick="scanChat()">Scan Chat</button>

</form>


</body>
</html>