package servlets;

import classes.JDBC;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "EksperimenServlet", urlPatterns = {"/EksperimenServlet"})
public class EksperimenServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        String menu = request.getParameter("m");
        String id = request.getParameter("id");
        String nama = request.getParameter("nama_model");
        String algoritma = request.getParameter("algoritma");
        String akurasiRaw = request.getParameter("akurasi");

        boolean valid = false;
        double akurasi = 0;
        try {
            akurasi = Double.parseDouble(akurasiRaw);
            valid = akurasi >= 0 && akurasi <= 100;
        } catch (NumberFormatException e) {
            valid = false;
        }

        if (!valid) {
            String balik = "upd".equals(menu)
                    ? "editeksperimen.jsp?id=" + id + "&err=1"
                    : "tambaheksperimen.jsp?err=1";
            response.sendRedirect(balik);
            return;
        }

        JDBC db = new JDBC();
        if (db.isConnected) {
            if ("upd".equals(menu)) {
                db.runQuery("update eksperimen set nama_model = '" + nama + "', algoritma = '"
                        + algoritma + "', akurasi = " + akurasi + " where id = '" + id + "'");
            } else {
                db.runQuery("insert into eksperimen (nama_model, algoritma, akurasi) values ('"
                        + nama + "', '" + algoritma + "', " + akurasi + ")");
            }
            db.disconnect();
        }
        response.sendRedirect("daftareksperimen.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}
