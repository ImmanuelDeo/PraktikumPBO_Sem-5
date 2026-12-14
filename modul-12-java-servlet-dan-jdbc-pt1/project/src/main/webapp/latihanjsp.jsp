<%@page import="java.time.LocalDateTime"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%!    // declaration: atribut milik servlet hasil translasi JSP
    int jumlahKunjungan = 0;
%>
<%
    // scriptlet: kode Java yang dijalankan setiap request
    jumlahKunjungan++;
    String nama = request.getParameter("nama");   // implicit object request
    if (nama == null || nama.trim().isEmpty()) {
        nama = "(belum diisi)";
    }
    String[] barang = {"PC", "Monitor", "Keyboard"};
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Latihan JSP</title>
    </head>
    <body>
        <h2>Latihan Dasar JSP</h2>

        <p>Halaman ini dibuka <%= jumlahKunjungan%> kali sejak container dijalankan.</p>
        <p>Waktu server: <%= LocalDateTime.now()%></p>
        <p>Nama dari parameter URL: <b><%= nama%></b></p>

        <h3>Perulangan dengan scriptlet</h3>
        <ul>
            <%
                for (int i = 0; i < barang.length; i++) {
                    out.print("<li>" + (i + 1) + ". " + barang[i] + "</li>");
                }
            %>
        </ul>

        <form method="get" action="latihanjsp.jsp">
            Nama: <input type="text" name="nama" />
            <input type="submit" value="Kirim" />
        </form>
    </body>
</html>
