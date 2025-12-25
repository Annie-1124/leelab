<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.util.*" %>
<%
    // 1. 安全檢查：只有管理員能刪除
    if(!"admin".equals(session.getAttribute("role"))) {
        response.sendRedirect("index.jsp");
        return;
    }

    // 2. 抓取要刪除的文章編號 (ID)
    String idStr = request.getParameter("id");
    if (idStr != null) {
        int id = Integer.parseInt(idStr);
        List<Map<String, String>> posts = (List<Map<String, String>>) application.getAttribute("allPosts");
        
        // 3. 從大黑板的名單中移除這篇文章
        if (posts != null && id < posts.size()) {
            posts.remove(id);
        }
    }

    // 4. 刪除完後，自動跳回首頁
    response.sendRedirect("index.jsp");
%>