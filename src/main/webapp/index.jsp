<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%
    // 1. 初始化資料與大黑板 (Application Scope)
    List<Map<String, String>> posts = (List<Map<String, String>>) application.getAttribute("allPosts");

    // 如果是空的，重新建立預設內容 (包含副本五大細項)
    if (posts == null) {
        posts = new ArrayList<Map<String, String>>();
        
        // --- 預設副本攻略 ---
        Map<String, String> p1 = new HashMap<String, String>();
        p1.put("tag", "副本");
        p1.put("author", "官方主編");
        p1.put("title", "【全副本】2025 逆水寒副本機制總匯");
        p1.put("content", "本篇包含江湖風雨事、天機迷城等五大副本細項說明。");
        p1.put("status", "1"); // 已審核

        // 寫入 postDetail.jsp 需要的副本細項
        p1.put("江湖風雨事", "江湖風雨事攻略：重點在於日常歷練...<br>" +
       "<img src='/leelab/assets/images/a1.png' style='max-width:100%; border-radius:10px;'>");
        p1.put("絕鋒秘境", "【絕鋒秘境】江湖風雨事進階版，注意高層 BOSS 的狂暴時間。<br>" +
        "<img src='/leelab/assets/images/a5.png' style='max-width:100%; border-radius:10px;'>");
        p1.put("雀隱重樓", "【雀隱重樓】。<br>" +
                "<img src='/leelab/assets/images/a2.png' style='max-width:100%; border-radius:10px;'>");
        p1.put("世外尋隱", "【世外尋隱】。<br>" +
                "<img src='/leelab/assets/images/a3.png' style='max-width:100%; border-radius:10px;'>");
        p1.put("天機迷城", "【天機迷城】攻略內容：<br>" +
        	    "<img src='/leelab/assets/images/a4-1.png' style='max-width:100%; border-radius:10px;'>" + 
        	    "<br>" + 
        	    "<img src='/leelab/assets/images/a4-2.png' style='max-width:100%; border-radius:10px;'>");        
        posts.add(p1);

        // --- 預設閒趣攻略 ---
        Map<String, String> p2 = new HashMap<String, String>();
        p2.put("tag", "閒趣");
        p2.put("author", "混江湖傳奇");
        p2.put("title", "【閒趣】混江湖高分技巧分享");
        p2.put("content", "想拿SSS評價？開局天賦選擇是關鍵，多積累人脈與體魄。");
        p2.put("status", "1");
        posts.add(p2);

        application.setAttribute("allPosts", posts);
    }

    // 取得分類篩選參數
    String filterTag = request.getParameter("tag");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>逆水寒攻略分享論壇</title>
    <link rel="stylesheet" href="assets/css/style-starter.css">
    <style>
        .post-card { transition: 0.3s; border-radius: 15px; border: none; box-shadow: 0 2px 10px rgba(0,0,0,0.05); }
        .post-card:hover { transform: translateY(-5px); box-shadow: 0 5px 20px rgba(0,0,0,0.1); }
        .official-banner { max-height: 300px; width: 100%; object-fit: contain; border-radius: 12px; }
    </style>
</head>
<body style="background-color: #f8f9fa;">

    <nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">🐉 逆水寒論壇</a>
            <div class="navbar-nav ml-auto">
                <% if(session.getAttribute("accessId") == null) { %>
                    <a href="login.jsp" class="btn btn-outline-light btn-sm">大俠登入</a>
                <% } else { %>
                    <a href="addPost.jsp" class="btn btn-success btn-sm mr-2">+ 我要投稿</a>
                    <span class="text-white align-self-center mr-3">歡迎，<%= session.getAttribute("accessId") %></span>
                    
                    <%-- 管理員專屬：管理後台連結 --%>
                    <% if("admin".equals(session.getAttribute("role"))) { %>
                        <a href="admin.jsp" class="btn btn-info btn-sm mr-2">管理後台</a>
                    <% } %>
                    
                    <a href="logout.jsp" class="btn btn-danger btn-sm">登出</a>
                <% } %>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <a href="https://www.swordofjustice.com/zh-cht/index.html" target="_blank">
            <img src="assets/images/official_banner.png" class="official-banner shadow" alt="官方網站">
        </a>
    </div>

    <div class="container mt-5">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3 class="font-weight-bold">江湖攻略列表</h3>
            <div class="btn-group">
                <a href="index.jsp" class="btn btn-outline-secondary btn-sm <%= filterTag == null ? "active" : "" %>">全部</a>
                <a href="index.jsp?tag=副本" class="btn btn-outline-secondary btn-sm <%= "副本".equals(filterTag) ? "active" : "" %>">副本</a>
                <a href="index.jsp?tag=閒趣" class="btn btn-outline-secondary btn-sm <%= "閒趣".equals(filterTag) ? "active" : "" %>">閒趣</a>
                <a href="index.jsp?tag=職業" class="btn btn-outline-secondary btn-sm <%= "職業".equals(filterTag) ? "active" : "" %>">職業</a>
                
            </div>
        </div>

        <div class="row">
            <%
                for (int i = 0; i < posts.size(); i++) {
                    Map<String, String> p = posts.get(i);
                    // 顯示條件：已審核(status=1) 且 符合分類(或全部)
                    if ("1".equals(p.get("status")) && (filterTag == null || p.get("tag").equals(filterTag))) {
            %>
                <div class="col-md-6 mb-4">
                    <div class="card post-card p-4 h-100 d-flex flex-column">
                        <div>
                            <span class="badge badge-primary mb-2"><%= p.get("tag") %></span>
                            <h4 class="font-weight-bold"><%= p.get("title") %></h4>
                            <p class="text-muted"><%= p.get("content") %></p>
                        </div>
                        
                        <div class="mt-auto pt-3 d-flex justify-content-between align-items-center border-top">
                            <small class="text-muted">👤 作者：<%= p.get("author") %></small>
                            <a href="postDetail.jsp?id=<%=i%>" class="btn btn-primary btn-sm">查看攻略細項</a>
                        </div>

                        <%-- 管理員專屬：修改與刪除功能 --%>
                        <% if("admin".equals(session.getAttribute("role"))) { %>
                            <div class="mt-2 text-right">
                                <a href="editPost.jsp?id=<%=i%>" class="text-warning small mr-2">修改</a>
                                <a href="deletePost.jsp?id=<%=i%>" class="text-danger small" onclick="return confirm('確定要刪除嗎？')">刪除</a>
                            </div>
                        <% } %>
                    </div>
                </div>
            <%      }
                } %>
        </div>
    </div>

    <footer class="bg-dark text-white text-center py-4 mt-5">
        <p class="mb-0 small text-white-50">© 2025 逆水寒攻略分享社區 | 課程練習專案</p>
    </footer>

</body>
</html>