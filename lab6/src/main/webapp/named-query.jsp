<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Khai thác NamedQuery</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 30px; }
        .form-section { background-color: #fdfdfd; border: 1px dashed #ccc; padding: 15px; margin-bottom: 20px; border-radius: 4px; }
        .input-style { padding: 5px; width: 220px; border: 1px solid #ff9933; margin-right: 10px; }
        .btn-style { padding: 5px 15px; cursor: pointer; }
        .month-box { margin-right: 15px; display: inline-block; font-size: 16px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #333; padding: 10px; text-align: left; }
        th { background-color: #4f81bd; color: white; }
        tr:nth-child(even) { background-color: #dce6f1; }
        .error { color: red; font-style: italic; }
    </style>
</head>
<body>

    <div class="form-section">
        <p><strong>1. Tìm các video được yêu thích có title chứa từ khóa:</strong></p>
        <form action="${pageContext.request.contextPath}/named-query-search" method="GET">
            <input type="hidden" name="type" value="keyword"/>
            <input type="text" name="keyword" class="input-style" placeholder="Keyword?" value="${param.keyword}"/>
            <button type="submit" class="btn-style">Search</button>
        </form>
    </div>

    <div class="form-section">
        <p><strong>2. Tìm các video yêu thích theo người sử dụng:</strong></p>
        <form action="${pageContext.request.contextPath}/named-query-search" method="GET">
            <input type="hidden" name="type" value="user"/>
            <input type="text" name="username" class="input-style" placeholder="Username?" value="${param.username}"/>
            <button type="submit" class="btn-style">Search</button>
        </form>
    </div>

    <div class="form-section">
        <p><strong>3. Tìm những video được thích trong khoảng thời gian:</strong></p>
        <form action="${pageContext.request.contextPath}/named-query-search" method="GET">
            <input type="hidden" name="type" value="range"/>
            <input type="date" name="fromDate" class="input-style" value="${param.fromDate}"/>
            <input type="date" name="toDate" class="input-style" value="${param.toDate}"/>
            <button type="submit" class="btn-style">Search</button>
        </form>
    </div>

    <div class="form-section">
        <p><strong>4. Tìm những video được thích trong các tháng (chọn danh sách tháng):</strong></p>
        <form action="${pageContext.request.contextPath}/named-query-search" method="GET">
            <input type="hidden" name="type" value="months"/>
            <c:forEach var="m" begin="1" end="12">
                <label class="month-box">
                    <input type="checkbox" name="month" value="${m}"/> ${m}
                </label>
            </c:forEach>
            <button type="submit" class="btn-style" style="margin-left: 10px;">Search</button>
        </form>
    </div>

    <c:if test="${not empty message}">
        <p class="error">${message}</p>
    </c:if>

    <table>
        <thead>
            <tr>
                <th>Id</th>
                <th>Title</th>
                <th>Views</th>
                <th>Active</th>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${not empty videos}">
                    <c:forEach var="v" items="${videos}">
                        <tr>
                            <td>${v.id}</td>
                            <td>${v.title}</td>
                            <td>${v.views}</td>
                            <td>${v.active ? 'Đang hoạt động' : 'Ngưng hoạt động'}</td>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <tr>
                        <td colspan="4" style="text-align: center; color: gray;">Chưa có dữ liệu hiển thị hoặc không tìm thấy bản ghi phù hợp.</td>
                    </tr>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>

    <div class="form-section">
        <p><strong>5. Tìm những người sử dụng thích video (nhập video id):</strong></p>
        <form action="${pageContext.request.contextPath}/named-query-search" method="GET">
            <input type="hidden" name="type" value="usersByVideo"/>
            <input type="text" name="videoId" class="input-style" placeholder="Video Id?" value="${param.videoId}"/>
            <button type="submit" class="btn-style">Search</button>
        </form>
    </div>

    <c:if test="${not empty users}">
        <h3>Danh sách User thích video:</h3>
        <table>
            <tr>
                <th>User ID</th>
            </tr>
            <c:forEach var="u" items="${users}">
                <tr>
                    <td>${u.id}</td>
                </tr>
            </c:forEach>
        </table>
    </c:if>

</body>
</html>