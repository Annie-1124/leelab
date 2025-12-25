<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%
    // 不管有沒有登入，直接把這個人的抽屜（Session）清空
    session.invalidate();
    
    // 直接送他回首頁
    response.sendRedirect("index.jsp");
%>