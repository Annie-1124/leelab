<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ page import="java.util.*" %>
<%
    // 1. 抓取從 addPost.jsp 傳過來的資料
    request.setCharacterEncoding("utf-8"); // 防止存進去變亂碼
    String author = request.getParameter("author");
    String title = request.getParameter("title");
    String tag = request.getParameter("tag");
    String content = request.getParameter("content");
    String status = "0"; // 預設 0 代表「待審核」

    // 2. 把這些資料捆成一包「小紙條」 (使用 Map)
    Map<String, String> newPost = new HashMap<>();
    newPost.put("author", author);
    newPost.put("title", title);
    newPost.put("tag", tag);
    newPost.put("content", content);
    newPost.put("status", status);

    // 3. 把小紙條貼到「大黑板」(Application) 上
    List<Map<String, String>> allPosts = (List<Map<String, String>>) application.getAttribute("allPosts");
    
    // 如果黑板是空的，就先準備一個架子 (ArrayList)
    if (allPosts == null) {
        allPosts = new ArrayList<>();
    }
    
    allPosts.add(newPost); // 增加這篇新貼文
    application.setAttribute("allPosts", allPosts); // 掛回黑板

    // 4. 告訴玩家成功了，送他回首頁
    out.println("<script>alert('發布成功！請等待管理員審核。'); location.href='index.jsp';</script>");
%>