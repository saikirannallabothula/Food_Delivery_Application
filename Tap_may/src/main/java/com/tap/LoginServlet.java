package com.tap;

import java.io.IOException;
import java.io.PrintWriter;

import com.raju.DAOImpl.UserDAOImpl;
import com.raju.model.User;
import com.raju.DAOImpl.RestaurantDAOImpl;
import com.raju.model.Restaurant;

import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/callingServlet")
public class LoginServlet extends HttpServlet {

    int count = 3;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        UserDAOImpl udi = new UserDAOImpl();
        PrintWriter out = resp.getWriter();
        resp.setContentType("text/html");

        User user = udi.getUser(username);

        if (user == null) {
            out.println("❌ No user found with that name. Please check your details.");
            RequestDispatcher requestDispatcher = req.getRequestDispatcher("Login.html");
            requestDispatcher.include(req, resp);
            return;
        }

        String pwd = user.getPassword();

        if (pwd.equals(password)) {
            // ✅ 1. Create session
            HttpSession session = req.getSession();
            session.setAttribute("user", user);
			session.setAttribute("callingloginservlet", user);
			session.setAttribute("username", username);

            // ✅ 2. Load restaurant data for home.jsp
            RestaurantDAOImpl restaurantDAO = new RestaurantDAOImpl();
            List<Restaurant> allRestaurants = restaurantDAO.getAllRestaurants();
            req.setAttribute("allRestaurants", allRestaurants);

            // ✅ 3. Forward to home.jsp
            String redirect = req.getParameter("redirect");

            if (redirect != null && redirect.equals("home")) {
                req.getRequestDispatcher("home.jsp").forward(req, resp);
            } else {
                resp.sendRedirect("home.jsp");
            }

        } else if (count > 0) {
            out.println("⚠️ Invalid Password. You have " + count + " attempts left.");
            count--;
            RequestDispatcher requestDispatcher = req.getRequestDispatcher("userLogin.html");
            requestDispatcher.include(req, resp);
        } else {
            out.println("🚫 Attempts Over. Please contact Admin.");
        }
    }
}
