package com.tap.Servlets;

import java.io.IOException;
import com.tap.DAOImp.UserDAOImpl;
import com.tap.Model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/callingUserLogin")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        HttpSession session = req.getSession();
        UserDAOImpl userDao = new UserDAOImpl();

        User loggedUser = userDao.getUserByEmail(email);

        if (loggedUser == null) {
            req.setAttribute("userFound", "User is not found!");
            req.getRequestDispatcher("auth/userLogin.jsp").forward(req, res);
            return;
        }

        if (!password.equals(loggedUser.getPassword())) {
            req.setAttribute("passwordError", "Invalid password!");
            req.getRequestDispatcher("auth/userLogin.jsp").forward(req, res);
            return;
        }

        session.setAttribute("user", loggedUser);
        res.sendRedirect("index.jsp");
    }
}
