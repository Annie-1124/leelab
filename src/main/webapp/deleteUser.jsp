<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.util.*" %>
<%
    // 1. 抓取要刪除的編號
    String idStr = request.getParameter("id");
    if (idStr != null) {
        int id = Integer.parseInt(idStr);
        java.util.List<java.util.Map<String, String>> users = (java.util.List<java.util.Map<String, String>>) application.getAttribute("userList");
        
        // 2. 從名冊中移除
        if (users != null && id < users.size()) {
            users.remove(id);
        }
    }
    // 3. 刪完後跳回名單頁
    response.sendRedirect("manage_users.jsp");
%>