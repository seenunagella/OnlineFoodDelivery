<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.tap.Model.*,com.tap.DAOImp.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Reset Password</title>

  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; font-family: Poppins, sans-serif; }
    body {
      background: #f6f7f9; height: 100vh;
      display: flex; justify-content: center; align-items: center;
    }
    .container {
      width: 380px; background: #fff; padding: 35px 25px;
      border-radius: 12px; text-align: center;
      box-shadow: 0px 6px 20px rgba(0,0,0,0.15);
    }
    h2 { color: #ff5722; margin-bottom: 20px; }
    input {
      width: 100%; padding: 12px; border-radius: 8px;
      border: 2px solid #ddd; margin-bottom: 18px;
      font-size: 0.95rem; transition: 0.3s;
    }
    input:focus {
      border-color: #ff5722; outline: none;
      box-shadow: 0 0 6px rgba(255,87,34,0.3);
    }
    button {
      width: 100%; padding: 12px; background: #ff5722;
      color: #fff; border: none; border-radius: 8px;
      font-size: 1rem; cursor: pointer; font-weight: 600;
    }
    button:hover { background: #e64a19; }
  </style>
</head>
<body>

<%
String newpswd = request.getParameter("newpswd");
String confirmpswd = request.getParameter("confirmpswd");

if (newpswd != null && confirmpswd != null) {

    if (newpswd.equals(confirmpswd)) {
        User user = (User) session.getAttribute("user");

        if (user != null) {
            user.setPassword(newpswd);
            UserDAOImpl userimpl = new UserDAOImpl();
            userimpl.updateUser(user);
            session.setAttribute("user", user);
%>
            <script>alert("Password updated successfully! Please log in.");</script>
            <script>window.location.href="userLogin.jsp";</script>
<%
            return;
        }

    } else {
%>
        <script>alert("❌ Passwords do not match!");
   	 window.location.href="resetPassword.jsp";</script>
        
<%
    }
}
%>

  <div class="container">
    <h2>Create New Password</h2>

    <form method="post">
      <input type="password" placeholder="New Password" name="newpswd" required>
      <input type="password" placeholder="Confirm Password" name="confirmpswd" required>

      <button type="submit">
        Reset Password
      </button>
    </form>
  </div>

</body>
</html>
