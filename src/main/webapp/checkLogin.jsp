<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.util.*" %>
<%
    request.setCharacterEncoding("utf-8");
    String id = request.getParameter("uId");
    String pwd = request.getParameter("uPwd");

    // 管理員帳號判定
    if ("admin".equals(id) && "1234".equals(pwd)) {
        session.setAttribute("accessId", "最高管理員");
        session.setAttribute("role", "admin");
        response.sendRedirect("index.jsp");
    } else {
        // 一般會員判定
        List<Map<String, String>> userList = (List<Map<String, String>>) application.getAttribute("userList");
        boolean found = false;
        String name = "";

        if (userList != null) {
            for (Map<String, String> u : userList) {
                if (u.get("id").equals(id) && u.get("pwd").equals(pwd)) {
                    found = true;
                    name = u.get("name");
                    break;
                }
            }
        }

        if (found) {
            session.setAttribute("accessId", name);
            session.setAttribute("role", "user");
            response.sendRedirect("index.jsp");
        } else {
            out.println("<script>alert('登入失敗！請檢查帳號密碼。'); history.back();</script>");
        }
    }
%>