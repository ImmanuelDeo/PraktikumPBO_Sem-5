<%@page import="classes.JDBC, java.sql.ResultSet, java.util.Locale"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Daftar Eksperimen</title>
    </head>
    <body>
        <h2>Daftar Eksperimen Model</h2>

        <%
            JDBC dbStat = new JDBC();
            if (dbStat.isConnected) {
                ResultSet stat = dbStat.getData(
                        "select count(*) as total, avg(akurasi) as rata, max(akurasi) as maks from eksperimen");
                if (stat != null && stat.next()) {
                    out.print("<table border='0' cellpadding='3'>");
                    out.print("<tr><td><b>Jumlah eksperimen</b></td><td>: " + stat.getInt("total") + "</td></tr>");
                    out.print("<tr><td><b>Rata-rata akurasi</b></td><td>: "
                            + String.format(Locale.US, "%.2f", stat.getDouble("rata")) + " %</td></tr>");
                    out.print("<tr><td><b>Akurasi tertinggi</b></td><td>: "
                            + String.format(Locale.US, "%.2f", stat.getDouble("maks")) + " %</td></tr>");
                    out.print("</table>");
                }
                dbStat.disconnect();
            } else {
                out.print(dbStat.message + "<br />");
            }
        %>

        <p><a href="tambaheksperimen.jsp">+ Tambah Eksperimen</a></p>

        <table border="1" cellpadding="6" cellspacing="0">
            <tr>
                <th>ID</th>
                <th>Nama Model</th>
                <th>Algoritma</th>
                <th>Akurasi (%)</th>
                <th>Status</th>
                <th>Aksi</th>
            </tr>
            <%
                JDBC db = new JDBC();
                if (db.isConnected) {
                    ResultSet rs = db.getData("select * from eksperimen order by id");
                    while (rs != null && rs.next()) {
                        double akurasi = rs.getDouble("akurasi");
                        String status = akurasi >= 80 ? "Baik" : "Perlu Ditingkatkan";
                        out.print("<tr>");
                        out.print("<td>" + rs.getInt("id") + "</td>");
                        out.print("<td>" + rs.getString("nama_model") + "</td>");
                        out.print("<td>" + rs.getString("algoritma") + "</td>");
                        out.print("<td>" + String.format(Locale.US, "%.1f", akurasi) + "</td>");
                        out.print("<td>" + status + "</td>");
                        out.print("<td><a href='editeksperimen.jsp?id=" + rs.getInt("id") + "'>Update</a></td>");
                        out.print("</tr>");
                    }
                    db.disconnect();
                } else {
                    out.print("<tr><td colspan='6'>" + db.message + "</td></tr>");
                }
            %>
        </table>
    </body>
</html>
