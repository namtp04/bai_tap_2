<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, user-scalable=no, initial-scale=1.0, maximum-scale=1.0, minimum-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
            integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
            crossorigin="anonymous"></script>
    <title>Document</title>
</head>
<body>

<div class="container">
    <h3 class="text-center mb-5 mt-5">Quan ly khoa hoc</h3>
    <form action="/create" method="post">
        <div class="row">
        <div class="col-md mb-3">
            <label class="form-label">Ma khoa hoc <b class="text-danger">*</b></label>
            <input type="text" class="form-control" placeholder="" name="maKhoaHoc" value="${kh.maKhoaHoc}">
            <span class="text-danger">${error['maKhoaHoc']}</span>
            <span class="text-danger">${errorMa}</span>
        </div>

        <div class="col-md mb-3">
            <label class="form-label">Ten khoa hoc <b class="text-danger">*</b></label>
            <input type="text" class="form-control" placeholder="" name="tenKhoaHoc" value="${kh.tenKhoaHoc}">
            <span class="text-danger">${error['tenKhoaHoc']}</span>
        </div>

        <div class="col-md mb-3">
            <label class="form-label">Bi danh khoa hoc <b class="text-danger">*</b></label>
            <input type="text" class="form-control" placeholder="" name="biDanhKhoaHoc" value="${kh.biDanhKhoaHoc}">
            <span class="text-danger">${error['biDanhKhoaHoc']}</span>
        </div>
        </div>

        <button type="submit" class="btn btn-primary">Save</button>

        <a type="button" class="btn btn-secondary" href="/reset">Reset</a>
    </form>



    <c:if test="${alertSave!=null}">
        <div class="alert alert-primary mt-3 mb-3" role="alert" id="alertSave">
            ${alertSave}
        </div>
    </c:if>

    <c:if test="${alertDelete!=null}">
        <div class="alert alert-primary mt-3 mb-3" role="alert" id="alertDelete">
            ${alertDelete}
        </div>
    </c:if>
        <table class="table mt-5">
        <thead>
        <tr>
            <th scope="col">Ma khoa hoc</th>
            <th scope="col">Ten Khoa Hoc</th>
            <th scope="col">Bi danh khoa hoc</th>
            <th scope="col">Trang thai</th>
            <th>Hanh dong</th>
        </tr>
        </thead>
        <c:forEach items="${listKH}" var="kh">
            <thead>
            <tr>
                <td>${kh.id}</td>
                <td>${kh.maKhoaHoc}</td>
                <td>${kh.biDanhKhoaHoc}</td>
                <td>${kh.trangThai?"Dang hoat dong": "Ngung hoat dong"}</td>
                <td>
                    <a class="btn btn-warning" href="/detail/${kh.id}">Detail</a>
                    <a onclick="return confirm('Ban chac chua?')" type="button" class="btn btn-danger"
                       href="/delete/${kh.id}">Delete</a>
                </td>
            </tr>
            </thead>
        </c:forEach>
        <c:if test="${listKH.size()==0}">
            <tbody>
            <tr>
                <td colspan="4" class="text-center mt-5 mb-5"><h4>No data</h4></td>
            </tr>
            </tbody>
        </c:if>
    </table>
</div>
<script>
    setTimeout(function() {
        const alert = bootstrap.Alert.getOrCreateInstance(document.getElementById('alertSave'));
        alert.close();
        window.location.href = "/home";
    }, 3000);

    setTimeout(function() {
        const alert = bootstrap.Alert.getOrCreateInstance(document.getElementById('alertDelete'));
        alert.close();
        window.location.href = "/home";
    }, 3000);
</script>


</body>
</html>