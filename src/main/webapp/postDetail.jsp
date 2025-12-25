<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%
    // 1. 取得網址參數
    String idStr = request.getParameter("id");      
    String sub = request.getParameter("sub");      
    
    // 2. 從 Application Scope 抓取貼文
    List<Map<String, String>> posts = (List<Map<String, String>>) application.getAttribute("allPosts");
    
    Map<String, String> post = null;
    if (idStr != null && posts != null) {
        try {
            int id = Integer.parseInt(idStr);
            if (id >= 0 && id < posts.size()) {
                post = posts.get(id);
            }
        } catch (Exception e) {}
    }

    if (post == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= post.get("title") %></title>
    <link rel="stylesheet" href="assets/css/style-starter.css">
    <style>
        .sub-nav-card { cursor: pointer; transition: 0.3s; border: 1px solid #eee; border-radius: 10px; background: #fff; text-decoration: none !important; color: #333; display: block; height: 100%; }
        .sub-nav-card:hover { transform: translateY(-3px); box-shadow: 0 5px 15px rgba(0,0,0,0.1); border-color: #007bff; }
        .sub-nav-card.active { background: #007bff; color: #fff; border-color: #007bff; }
        
        .guide-body { background: #fff; border-radius: 15px; padding: 40px; box-shadow: 0 5px 20px rgba(0,0,0,0.05); min-height: 400px; }
        
        /* 核心修改：優化文字與圖片顯示 */
        .content-text { 
            line-height: 1.8; 
            font-size: 1.1rem; 
            color: #444; 
            word-wrap: break-word; /* 替換掉 pre-wrap */
        }

        /* 讓攻略裡面的圖片自動縮放且置中 */
        .content-text img {
            max-width: 100%;
            height: auto;
            display: block;
            margin: 25px auto; /* 圖片上下留白並置中 */
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            border: 2px solid #f0f0f0;
        }
    </style>
</head>
<body style="background-color: #f4f7f6;">

    <nav class="navbar navbar-dark bg-dark mb-4 shadow-sm">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">🐉 逆水寒論壇</a>
        </div>
    </nav>

    <div class="container">
        <div class="mb-4">
            <h1 class="font-weight-bold"><%= post.get("title") %></h1>
            <p class="text-muted">作者：<%= post.get("author") %> | 分類：<%= post.get("tag") %></p>
        </div>

        <hr>

        <% if ("副本".equals(post.get("tag"))) { %>
            <h5 class="mb-3 font-weight-bold">⚔️ 選擇副本細項：</h5>
            <div class="row mb-5">
                <% 
                    String[] subs = {"江湖風雨事", "絕鋒秘境", "雀隱重樓", "世外尋隱", "天機迷城"};
                    for(String s : subs) {
                        boolean isActive = s.equals(sub);
                %>
                <div class="col">
                    <a href="postDetail.jsp?id=<%=idStr%>&sub=<%=s%>" class="sub-nav-card p-3 text-center <%= isActive ? "active" : "" %>">
                        <div class="font-weight-bold"><%= s %></div>
                    </a>
                </div>
                <% } %>
            </div>
        <% } %>

        <div class="guide-body">
            <% if (sub != null) { %>
                <h2 class="mb-4 font-weight-bold text-primary"><%= sub %> 攻略內容</h2>
                <div class="content-text">
                    <%-- 這裡會解析 index.jsp 傳來的 <img> 標籤 --%>
                    <%= post.get(sub) != null ? post.get(sub) : "暫無細項內容。" %>
                </div>
            <% } else { %>
                <h3 class="mb-4 font-weight-bold">文章簡介</h3>
                <div class="content-text">
                    <%= post.get("content") %>
                </div>
                <% if ("副本".equals(post.get("tag"))) { %>
                    <div class="alert alert-info mt-4">
                        💡 <strong>江湖提示：</strong>請點擊上方的副本名稱，查看具體的機制與圖片。
                    </div>
                <% } %>
            <% } %>
        </div>

        <div class="text-center mt-5 mb-5">
            <a href="index.jsp" class="btn btn-outline-secondary px-5">返回列表</a>
        </div>
    </div>
</body>
</html>