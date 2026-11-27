<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head> 
<meta charset="UTF-8">
<title>BWI420 Chatroom</title>
<link rel="stylesheet" href="../css/Chat.css">
</head>

<body>

<h1> Betreten Sie den BWI420-Chatroom</h1>

<p>Wählen Sie einen Nickname und einen Avatar </p>

<form action="ChatApp1.jsp" method="post">

        <label for="nickname">Nickname:</label>

        <input type="text"
               id="nickname"
               name="nickname"
               value="Prince Charming">
               
               <p>Avatar:</p>
               
<div class="avatarListe"> <%--div because he ask us to put all theses in a div, and class also, which we created in the css --%>

<input type="radio" name="avatar"
       value="avatar1.jpeg" checked> <%--checked because he said one avatar should be already selected at the begining --%>
<img src="../img/avatar1.jpeg" class="avatarIcon">

<input type="radio" name="avatar"
       value="avatar2.jpeg">
<img src="../img/avatar2.jpeg" class="avatarIcon">

<input type="radio" name="avatar"
       value="avatar3.jpeg">
<img src="../img/avatar3.jpeg" class="avatarIcon">

<input type="radio" name="avatar"
       value="avatar4.jpg">
<img src="../img/avatar4.jpg" class="avatarIcon">

</div>

<br><br>

<input type="submit" value="Zum Chat">
    </form>
    
    <p> Powered by
    <a href="https://www.hwg-lu.de">HWG Lu</a>.
</p>

</body>
</html>