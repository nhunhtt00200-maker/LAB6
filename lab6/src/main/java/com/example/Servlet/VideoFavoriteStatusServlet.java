package com.example.Servlet;

import com.example.Entity.Video;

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

@WebServlet("/video-status")
public class VideoFavoriteStatusServlet extends HttpServlet {

    private EntityManager em = Persistence.createEntityManagerFactory("PolyOE").createEntityManager();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        
        String favParam = req.getParameter("favorite");
        boolean favorite = Boolean.parseBoolean(favParam);

        try {
            String jpql = "SELECT o FROM Video o WHERE o.favorites IS EMPTY";
            
            if (favorite) {
                jpql = "SELECT o FROM Video o WHERE o.favorites IS NOT EMPTY";
            }

            TypedQuery<Video> query = em.createQuery(jpql, Video.class);
            List<Video> list = query.getResultList();

            req.setAttribute("videos", list);
            req.setAttribute("currentStatus", favorite);

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("message", "Đã xảy ra lỗi trong quá trình xử lý!");
        }

        req.getRequestDispatcher("/video-status.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req, resp);
    }
}