<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%@ page import="com.tap.Model.*,com.tap.DAOImp.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Forgot Password | Foodie Express</title>
  <link rel="icon" href="https://cdn-icons-png.flaticon.com/512/857/857681.png">
  <style>
    /* ---------- Base ---------- */
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
      font-family: "Poppins", sans-serif;
    }

    body {
      background: linear-gradient(135deg, #ff7043, #ff5722);
      height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    /* ---------- Card ---------- */
    .container {
      background: #fff;
      width: 380px;
      padding: 2.5rem 2rem;
      border-radius: 15px;
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
      text-align: center;
    }

    .container h2 {
      color: #ff5722;
      font-size: 1.6rem;
      margin-bottom: 0.5rem;
    }

    .container p {
      color: #555;
      font-size: 0.9rem;
      margin-bottom: 1.5rem;
    }

    /* ---------- Input ---------- */
    .input-box {
      margin-bottom: 1.2rem;
      text-align: left;
    }

    .input-box label {
      display: block;
      font-weight: 600;
      color: #444;
      margin-bottom: 0.4rem;
    }

    .input-box input {
      width: 100%;
      padding: 10px 12px;
      border: 2px solid #ddd;
      border-radius: 8px;
      font-size: 0.95rem;
      transition: 0.3s;
    }

    .input-box input:focus {
      border-color: #ff5722;
      outline: none;
      box-shadow: 0 0 5px rgba(255, 87, 34, 0.3);
    }

    /* ---------- Button ---------- */
    .btn {
      background: #ff5722;
      color: #fff;
      border: none;
      width: 100%;
      padding: 12px;
      border-radius: 8px;
      font-size: 1rem;
      cursor: pointer;
      font-weight: 600;
      transition: background 0.3s;
    }

    .btn:hover {
      background: #e64a19;
    }

    /* ---------- Links ---------- */
    .links {
      margin-top: 1.5rem;
      font-size: 0.9rem;
    }

    .links a {
      color: #ff5722;
      text-decoration: none;
      font-weight: 600;
    }

    .links a:hover {
      text-decoration: underline;
    }

    /* ---------- Responsive ---------- */
    @media (max-width: 420px) {
      .container {
        width: 90%;
        padding: 2rem 1.5rem;
      }
    }
  </style>
</head>
<body>

<%String email = request.getParameter("email");
 if(email !=null)
 {
	 UserDAOImpl userimpl = new UserDAOImpl();
	 User user = userimpl.getUserByEmail(email);
	 if(user != null)
	 {
		 session.setAttribute("user", user);
		 response.sendRedirect("resetPassword.jsp");
		 return;
	 }
	  else {
	 %>
	 <script type="text/javascript">alert("user is not found");
	 window.location.href="forgotPassword.jsp";</script>
	 <%} 
 }%>
  <div class="container">
    <h2>Forgot Password?</h2>
    <p>Enter your registered email address to reset your password.</p>
    <form method="post">
      <div class="input-box">
        <label for="email">Email Address</label>
        <input type="email" id="email" name="email" placeholder="Enter your email" required>
      </div>
      <button type="submit" class="btn">Send Reset Link</button>
    </form>
    <div class="links">
      <p>Remember your password? <a href="userLogin.jsp">Login here</a></p>
    </div>
  </div>

</body>
</html>
