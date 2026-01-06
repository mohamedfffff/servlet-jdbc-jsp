package com.example;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class TaskServlet extends HttpServlet{
    private TaskDAO taskDAO = new TaskDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Task newTask = new Task(request.getParameter("title"), request.getParameter("description"));
        taskDAO.addTask(newTask);
        response.sendRedirect("tasks");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("complete".equals(action)) {
            int id = Integer.valueOf(request.getParameter("id"));
            taskDAO.completeTask(id);
            response.sendRedirect("tasks");

        } else if ("delete".equals(action)) {
            int id = Integer.valueOf(request.getParameter("id"));
            taskDAO.deleteTask(id);
            response.sendRedirect("tasks");
        } else {
            List<Task> taskList = taskDAO.getAllTasks();
            request.setAttribute("taskList", taskList);
            RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/views/task-list.jsp");
            dispatcher.forward(request, response);
        }
    }

}
