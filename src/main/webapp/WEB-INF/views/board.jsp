<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <title>${pageTitle}</title>
    <style>
    body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; line-height: 1.6; color: #333; margin: 30px; }
    h2 { color: #2c3e50; border-bottom: 2px solid #2c3e50; padding-bottom: 10px; }
    
    .write-section { background: #f9f9f9; padding: 20px; border-radius: 8px; margin-bottom: 30px; width: 600px; }
    .form-group { margin-bottom: 15px; }
    .form-group label { display: block; font-weight: bold; margin-bottom: 5px; }
    
    input[type="text"], textarea { 
        padding: 8px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; 
    }
    input[type="text"] { width: 100%; max-width: 550px; }
    textarea { width: 100%; max-width: 550px; height: 100px; }
    
    button { 
        padding: 8px 15px; background-color: #27ae60; color: white; 
        border: none; border-radius: 4px; cursor: pointer; 
    }
    button:hover { background-color: #219150; }
    
    table { width: 100%; border-collapse: collapse; margin-top: 10px; }
    th, td { border: 1px solid #ddd; padding: 12px; }
    th { background-color: #f2f2f2; font-weight: bold; text-align: center; }
    
    .text-center { text-align: center; }
    .btn-delete { 
        padding: 5px 10px; background-color: #e74c3c; color: white; 
        font-size: 12px; border: none; border-radius: 3px; cursor: pointer; 
    }
    .btn-delete:hover { background-color: #c0392b; }
</style>
</head>
<body>
    <h2>${pageTitle}</h2>

    <div class="write-section">
        <h3>새 게시글 작성</h3>
        <form action="/board/write" method="post">
            <div class="form-group">
                <label for="title">제목</label>
                <input type="text" id="title" name="title" required placeholder="제목을 입력하세요.">
            </div>
            <div class="form-group">
                <label for="writer">작성자</label>
                <input type="text" id="writer" name="writer" style="width: 200px;" required placeholder="작성자">
            </div>
            <div class="form-group">
                <label for="content">내용</label>
                <textarea id="content" name="content" required placeholder="내용을 입력하세요."></textarea>
            </div>
            <div style="text-align: right; width: 600px;">
                <button type="submit">게시글 등록</button>
            </div>
        </form>
    </div>

    <h3>등록된 게시글 목록</h3>
    <table>
        <thead>
            <tr>
                <th style="width: 10%;">번호</th>
                <th style="width: 45%;">제목 / 내용</th>
                <th style="width: 15%;">작성자</th>
                <th style="width: 15%;">작성일시</th>
                <th style="width: 15%;">관리</th>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${empty boardList}"> 
                <tr>
                    <td colspan="5" class="text-center">등록된 게시글이 존재하지 않습니다.</td>
                </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="board" items="${boardList}">
                    <tr>
                        <td class="text-center">${board.bno}</td>
                        <td><strong><c:out value="${board.title}"/></strong>
                        <br>
                        <span style="color: #555555; font-size: 13px;"><c:out value="${board.content}"/></span>
                        </td>
                        <td class="text-center"><c:out value="${board.writer}"/></td>
                        <td class="text-center" style="font-size: 12px;">
                            ${board.regdate.toLocalDate()} ${board.regdate.toLocalTime().withNano(0)}
                        </td>
                        <td class="text-center">
                            <form action="/board/delete" method="post" style="margin:0;">
                            <input type="hidden" name="bno" value="${board.bno}">
                            <button type="submit" class="btn-delete" onclick="return confirm('정말 삭제 하시겠습니까?');">삭제</button>
                            </form>
                        </td>
                    </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>
</body>
</html>
