<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.example.Task" %>
<html>
<head>
    <title>Task Manager</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; padding-top: 50px; }
        .container { max-width: 800px; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
        .completed-task { text-decoration: line-through; color: #6c757d; }
    </style>
</head>
<body>

<div class="container">
    <h2 class="text-center mb-4">📝 Task Manager</h2>

    <div class="card mb-4">
        <div class="card-body">
            <h5 class="card-title">Add New Task</h5>
            <form action="tasks" method="post" class="row g-2">
                <div class="col-md-5">
                    <input type="text" name="title" class="form-control" placeholder="Task Title" required>
                </div>
                <div class="col-md-5">
                    <input type="text" name="description" class="form-control" placeholder="Description">
                </div>
                <div class="col-md-2">
                    <button type="submit" class="btn btn-primary w-100">Add</button>
                </div>
            </form>
        </div>
    </div>

    <% List<Task> taskList = (List<Task>) request.getAttribute("taskList"); %>

    <h4>Pending Tasks</h4>
    <table class="table table-hover mb-5">
        <thead class="table-light">
            <tr>
                <th>Title</th>
                <th>Description</th>
                <th class="text-end">Actions</th>
            </tr>
        </thead>
        <tbody>
        <% if (taskList != null) { 
            for (Task task : taskList) { 
                if (!task.isCompleted()) { %>
            <tr>
                <td><a href="tasks?action=edit&id=<%= task.getId() %>" class="fw-bold text-decoration-none"><%= task.getTitle() %></a></td>
                <td><%= task.getDescription() %></td>
                <td class="text-end">
                    <a href="tasks?action=complete&id=<%= task.getId() %>" class="btn btn-sm btn-success">✓ Done</a>
                    <a href="tasks?action=delete&id=<%= task.getId() %>" class="btn btn-sm btn-outline-danger" onclick="return confirm('Delete?')">Delete</a>
                </td>
            </tr>
        <% } } } %>
        </tbody>
    </table>

    <h4>Completed</h4>
    <table class="table table-sm">
        <tbody>
        <% if (taskList != null) { 
            for (Task task : taskList) { 
                if (task.isCompleted()) { %>
            <tr>
                <td class="completed-task" style="width: 30%"><%= task.getTitle() %></td>
                <td class="text-muted small"><%= task.getDescription() %></td>
                <td class="text-end">
                    <a href="tasks?action=delete&id=<%= task.getId() %>" class="text-danger text-decoration-none small">Remove</a>
                </td>
            </tr>
        <% } } } %>
        </tbody>
    </table>
</div>

</body>
</html>