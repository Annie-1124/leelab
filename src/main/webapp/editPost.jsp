<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>修改攻略 - 逆水寒管理後台</title>
    <link rel="stylesheet" href="assets/css/style-starter.css">
</head>
<body style="background-color: #f4f7f6;">

<%
    // 安全檢查：只有管理員能進來修改
    if(!"admin".equals(session.getAttribute("role"))) {
        response.sendRedirect("index.jsp");
        return;
    }

    // 1. 抓取要修改的文章編號
    int id = Integer.parseInt(request.getParameter("id"));
    List<Map<String, String>> posts = (List<Map<String, String>>) application.getAttribute("allPosts");
    
    // 2. 抓出舊的資料
    Map<String, String> post = posts.get(id);
%>

<div class="container mt-5">
    <div class="card p-4 shadow">
        <h2>編輯文章內容</h2>
        <hr>
        <form action="updatePost.jsp" method="post">
            <input type="hidden" name="postId" value="<%= id %>">

            <div class="form-group mb-3">
                <label>分類標籤：</label>
                <select name="tag" class="form-control">
                    <option value="副本" <%= "副本".equals(post.get("tag")) ? "selected" : "" %>>副本攻略</option>
                    <option value="職業" <%= "職業".equals(post.get("tag")) ? "selected" : "" %>>職業攻略</option>
                    <option value="閒趣" <%= "閒趣".equals(post.get("tag")) ? "selected" : "" %>>閒趣攻略</option>
                </select>
            </div>

            <div class="form-group mb-3">
                <label>文章標題：</label>
                <input type="text" name="title" class="form-control" value="<%= post.get("title") %>" required>
            </div>

            <div class="form-group mb-3">
                <label>攻略內容：</label>
                <textarea name="content" class="form-control" rows="8" required><%= post.get("content") %></textarea>
            </div>

            <div class="mt-4">
                <button type="submit" class="btn btn-warning">儲存修改</button>
                <a href="index.jsp" class="btn btn-secondary">取消並返回</a>
            </div>
        </form>
    </div>
</div>

</body>
</html>