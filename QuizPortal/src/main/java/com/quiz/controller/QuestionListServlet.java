package com.quiz.controller;

import java.io.IOException;
import java.util.List;

import com.quiz.dao.QuestionDAO;
import com.quiz.model.Admin;
import com.quiz.model.Question;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Servlet implementation class QuestionListServlet
 */
@WebServlet("/QuestionListServlet")
public class QuestionListServlet extends HttpServlet
{
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        Admin admin = session != null ? (Admin) session.getAttribute("admin") : null;
        if (admin == null) {
            response.sendRedirect(request.getContextPath() + "/Admin/AdminLogin.jsp");
            return;
        }

        String loadError = null;
        List<Question> questionList = java.util.Collections.emptyList();

        try {
            QuestionDAO dao = new QuestionDAO();
            questionList = dao.getAllQuestions();
        } catch (Exception ex) {
            loadError = "Unable to load questions. Check database connection and schema.";
            getServletContext().log("Failed to fetch questions", ex);
        }

        request.setAttribute("questionList", questionList);
        request.setAttribute("loadError", loadError);

        RequestDispatcher dispatcher = request.getRequestDispatcher("Admin/QuestionList.jsp");
        dispatcher.forward(request, response);
    }
}
