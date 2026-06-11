<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Báo cáo tổng hợp lượt thích</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 30px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #333; padding: 10px; text-align: left; }
        th { background-color: #4f81bd; color: white; }
        tr:nth-child(even) { background-color: #dce6f1; }
        .error { color: red; font-style: italic; }
    </style>
</head>
<body>

    <h2>Tổng hợp số lượt thích từng video theo cấu trúc (video title, số lượt thích, ngày thích mới nhất, ngày thích lâu nhất)</h2>

    <c:if test="${not empty message}">
        <p class="error">${message}</p>
    </c:if>

    <table>
        <thead>
            <tr>
                <th>Id (Video Title)</th>
                <th>Favorite Count</th>
                <th>Newest Date</th>
                <th>Oldest Date</th>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${not empty reports}">
                    <c:forEach var="r" items="${reports}">
                        <tr>
                            <td>${r.group}</td>
                            <td>${r.likes} lượt thích</td>
                            <td>
                                <fmt:formatDate value="${r.newest}" pattern="dd/MM/yyyy"/>
                            </td>
                            <td>
                                <fmt:formatDate value="${r.oldest}" pattern="dd/MM/yyyy"/>
                            </td>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <tr>
                        <td colspan="4" style="text-align: center; color: gray;">Không có dữ liệu tổng hợp nào trong hệ thống.</td>
                    </tr>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>

    <h2>Truy vấn và hiển thị 10 video ngẫu nhiên</h2>

    <table border="1">
        <tr>
            <th>Id</th>
            <th>Title</th>
            <th>Views</th>
            <th>Active?</th>
        </tr>

        <c:forEach var="item" items="${items}">
            <tr>
                <td>${item.id}</td>
                <td>${item.title}</td>
                <td>${item.views}</td>
                <td>${item.active}</td>
            </tr>
        </c:forEach>
    </table>

    <h2>Tổng hợp số lượt thích từng video theo năm có cấu trúc (video title, số lượt thích, ngày 
thích lâu nhất, ngày thích mới nhất) (Sử dụng Stored Procedure)</h2>

    <table border="1">
        <tr>
            <th>Video Title</th>
            <th>Likes</th>
            <th>Newest</th>
            <th>Oldest</th>
        </tr>

        <c:forEach var="r" items="${reports}">
            <tr>
                <td>${r.group}</td>
                <td>${r.likes}</td>
                <td>${r.newest}</td>
                <td>${r.oldest}</td>
            </tr>
        </c:forEach>
    </table>

</body>
</html>