<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.util.*" %>
<%
    request.setCharacterEncoding("utf-8");
    String id = request.getParameter("uId");
    String pwd = request.getParameter("uPwd");
    String name = request.getParameter("uName");

    List<Map<String, String>> userList = (List<Map<String, String>>) application.getAttribute("userList");
    if (userList == null) userList = new ArrayList<>();

    Map<String, String> user = new HashMap<>();
    user.put("id", id);
    user.put("pwd", pwd);
    user.put("name", name);
    userList.add(user);

    application.setAttribute("userList", userList);
    out.println("<script>alert('註冊成功！請登入。'); location.href='login.jsp';</script>");
%>