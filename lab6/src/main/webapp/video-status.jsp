<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Trạng thái yêu thích Video</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 30px; }
        .radio-group { margin-bottom: 20px; font-size: 18px; }
        .radio-group label { margin-right: 20px; cursor: pointer; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { border: 1px solid #333; padding: 10px; text-align: left; }
        th { background-color: #4f81bd; color: white; }
        tr:nth-child(even) { background-color: #dce6f1; }
        .error { color: red; font-style: italic; }
    </style>
</head>
<body>

    <h2>Hiển thị tất cả các video không có hoặc có yêu thích</h2>

    <form action="${pageContext.request.contextPath}/video-status" method="GET" id="statusForm">
        <div class="radio-group">
            <label>
                <input type="radio" name="favorite" value="true" 
                       ${currentStatus == true ? 'checked' : ''} 
                       onchange="document.getElementById('statusForm').submit();" />
                Favorite
            </label>
            
            <label>
                <input type="radio" name="favorite" value="false" 
                       ${currentStatus != true ? 'checked' : ''} 
                       onchange="document.getElementById('statusForm').submit();" />
                Not Favorite
            </label>
        </div>
    </form>

    <c:if test="${not empty message}">
        <p class="error">${message}</p>
    </c:if>

    <table>
        <thead>
            <tr>
                <th>Id</th>
                <th>Title</th>
                <th>Views</th>
                <th>Active?</th>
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
                            <td>${v.active ? 'Yes' : 'No'}</td>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <tr>
                        <td colspan="4" style="text-align: center; color: gray;">Không có video nào thuộc danh mục này.</td>
                    </tr>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>

</body>
</html>