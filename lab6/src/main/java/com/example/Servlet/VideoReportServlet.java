package com.example.Servlet;

import jakarta.persistence.EntityManager;
import jakarta.persistence.Persistence;
import jakarta.persistence.TypedQuery;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

import com.example.DAO.VideoDAO;
import com.example.Entity.Report;
import com.example.Entity.Video;

@WebServlet("/video-report")
public class VideoReportServlet extends HttpServlet {

    private EntityManager em = Persistence.createEntityManagerFactory("PolyOE").createEntityManager();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            String jpql = "SELECT new Report(o.video.title, count(o), max(o.likeDate), min(o.likeDate)) "
                        + "FROM Favorite o "
                        + "GROUP BY o.video.title";

            TypedQuery<Report> query = em.createQuery(jpql, Report.class);
            List<Report> list = query.getResultList();

            req.setAttribute("reports", list);

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("message", "Đã xảy ra lỗi khi tổng hợp số liệu!");
        }

        VideoDAO dao = new VideoDAO();

        // Câu 1
        List<Video> videos = dao.random10();
        req.setAttribute("items", videos);

        // Câu 2
        String yearStr = req.getParameter("year");

        if(yearStr != null && !yearStr.isEmpty()) {
            Integer year = Integer.valueOf(yearStr);

            List<Report> reports = dao.favoriteByYear(year);
            req.setAttribute("reportSP", reports);
        }

        req.getRequestDispatcher("/video-report.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req, resp);
    }
}