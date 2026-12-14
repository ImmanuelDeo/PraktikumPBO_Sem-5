<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String id = request.getParameter("id");
    String nama = "";
    String algoritma = "";
    String akurasi = "";
    JDBC db = new JDBC();
    if (db.isConnected) {
        ResultSet rs = db.getData("select * from eksperimen where id = '" + id + "'");
        if (rs != null && rs.next()) {
            nama = rs.getString("nama_model");
            algoritma = rs.getString("algoritma");
            akurasi = String.valueOf(rs.getDouble("akurasi"));
        }
        db.disconnect();
    } else {
        out.print(db.message + "<br />");
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Eksperimen</title>
    </head>
    <body>
        <h2>Form Edit Eksperimen</h2>

        <%
            if (request.getParameter("err") != null) {
                out.print("<p style='color:#b00'><b>Akurasi tidak valid.</b> Masukkan angka antara 0 sampai 100.</p>");
            }
        %>

        <form method="post" action="EksperimenServlet?m=upd&amp;id=<%=id%>">
            ID Eksperimen: <input type="text" value="<%=id%>" disabled /><br /><br />
            Nama Model: <input type="text" name="nama_model" value="<%=nama%>" maxlength="50" required /><br /><br />
            Algoritma: <input type="text" name="algoritma" value="<%=algoritma%>" maxlength="30" required /><br /><br />
            Akurasi (%): <input type="number" name="akurasi" value="<%=akurasi%>" step="0.1" min="0" max="100" required />
            <br /><br />
            <input type="submit" value="Update" />
        </form>
        <br />
        <a href="daftareksperimen.jsp">&larr; Kembali ke Daftar Eksperimen</a>
    </body>
</html>
