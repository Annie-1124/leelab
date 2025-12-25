<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>大當家後台 - 會員管理</title>
    <link rel="stylesheet" href="assets/css/style-starter.css">
    <style>
        .admin-box { background: #fff; border-radius: 10px; padding: 20px; margin-top: 30px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
    </style>
</head>
<body style="background-color: #f4f7f6;">

<%
    // 安全檢查：如果不是管理員，就踢回首頁
    if(!"admin".equals(session.getAttribute("role"))) {
        response.sendRedirect("index.jsp");
        return; 
    }
%>

<div class="container">
    <div class="admin-box">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2>👥 江湖成員名單 (管理後台)</h2>
            <a href="admin.jsp" class="btn btn-outline-primary">回審核中心</a>
        </div>

        <table class="table table-striped table-hover">
            <thead class="thead-dark">
                <tr>
                    <th>帳號 (ID)</th>
                    <th>江湖暱稱 (Name)</th>
                    <th>密碼 (Password)</th>
                    <th>操作</th>
                </tr>
            </thead>
            <tbody>
                <%
                    // 從大黑板取出名冊
                    List<Map<String, String>> users = (List<Map<String, String>>) application.getAttribute("userList");
                    
                    if (users == null || users.isEmpty()) {
                        out.println("<tr><td colspan='4' class='text-center'>目前還沒有新大俠加入。</td></tr>");
                    } else {
                        for (int i = 0; i < users.size(); i++) {
                            Map<String, String> u = users.get(i);
                %>
                    <tr>
                        <td><%= u.get("id") %></td>
                        <td><%= u.get("name") %></td>
                        <td><code><%= u.get("pwd") %></code></td>
                        <td>
                            <a href="deleteUser.jsp?id=<%= i %>" class="btn btn-danger btn-sm" onclick="return confirm('確定要廢除這位大俠的武功（刪除帳號）嗎？')">刪除</a>
                        </td>
                    </tr>
                <% 
                        }
                    } 
                %>
            </tbody>
        </table>
        <div class="mt-3">
            <a href="index.jsp" class="btn btn-secondary">回論壇首頁</a>
        </div>
    </div>
</div>

</body>
</html>