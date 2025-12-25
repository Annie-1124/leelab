<%@page contentType="text/html; charset=UTF-8"%>
<%@page import="java.sql.*"%>
<jsp:useBean id="objDBConfig" scope="session" class="hitstd.group.tool.database.DBConfig" />

<%
    request.setCharacterEncoding("UTF-8");

    String id = request.getParameter("memberId");
    String pwd = request.getParameter("memberPwd");

    if (id != null && pwd != null) {
        Class.forName("net.ucanaccess.jdbc.UcanaccessDriver");
        Connection con = DriverManager.getConnection("jdbc:ucanaccess://" + objDBConfig.FilePath() + ";");
        Statement smt = con.createStatement();

        String sql = "SELECT * FROM leelab WHERE memberId='" + id + "' AND memberPwd='" + pwd + "'";
        ResultSet rs = smt.executeQuery(sql);

        if (rs.next()) {
            session.setAttribute("accessId", id);
            response.sendRedirect("index.jsp");
        } else {
            response.sendRedirect("login.jsp?status=loginerror");
        }
    }
%>
