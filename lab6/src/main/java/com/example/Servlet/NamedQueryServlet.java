package com.example.Servlet;

import com.example.Entity.User;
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
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@WebServlet("/named-query-search")
public class NamedQueryServlet extends HttpServlet {

    private EntityManager em = Persistence.createEntityManagerFactory("PolyOE").createEntityManager();
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
    List<User> userList = new ArrayList<>();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String type = req.getParameter("type"); // Tham số ẩn để phân biệt form nào đang gửi dữ liệu
        List<Video> list = new ArrayList<>();

        try {
            if ("keyword".equals(type)) {
                // 1. Tìm theo từ khóa tiêu đề
                String keyword = req.getParameter("keyword");
                TypedQuery<Video> query = em.createNamedQuery("Video.findByKeyword", Video.class);
                query.setParameter("keyword", "%" + keyword + "%");
                list = query.getResultList();
                
            } else if ("user".equals(type)) {
                // 2. Tìm theo User ID
                String username = req.getParameter("username");
                TypedQuery<Video> query = em.createNamedQuery("Video.findByUser", Video.class);
                query.setParameter("id", username);
                list = query.getResultList();
                
            } else if ("range".equals(type)) {
                // 3. Tìm theo khoảng thời gian (From date - To date)
                String fromStr = req.getParameter("fromDate");
                String toStr = req.getParameter("toDate");
                
                if (fromStr != null && toStr != null && !fromStr.isEmpty() && !toStr.isEmpty()) {
                    Date min = sdf.parse(fromStr);
                    Date max = sdf.parse(toStr);
                    
                    TypedQuery<Video> query = em.createNamedQuery("Video.findInRange", Video.class);
                    query.setParameter("min", min);
                    query.setParameter("max", max);
                    list = query.getResultList();
                }
                
            } else if ("months".equals(type)) {
                // 4. Tìm theo danh sách các tháng được tick chọn
                String[] values = req.getParameterValues("month");
                if (values != null && values.length > 0) {
                    List<Integer> months = new ArrayList<>();
                    for (String m : values) {
                        months.add(Integer.valueOf(m));
                    }
                    
                    TypedQuery<Video> query = em.createNamedQuery("Video.findInMonths", Video.class);
                    query.setParameter("months", months); // Tham số truyền vào cho toán tử IN () là một List<Integer>
                    list = query.getResultList();
                }
            } else if ("usersByVideo".equals(type)) {
                // 5. Tìm những người sử dụng thích video (nhập video id)
                String videoId = req.getParameter("videoId");
                TypedQuery<User> query = em.createNamedQuery("Favorite.findUsersByVideoId", User.class);
                query.setParameter("vid", videoId);
                userList = query.getResultList();
            }
            // Đẩy kết quả chung về thuộc tính "videos" ra màn hình
            req.setAttribute("videos", list);
            req.setAttribute("users", userList);

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("message", "Có lỗi xảy ra trong quá trình truy vấn dữ liệu!");
        }

        req.getRequestDispatcher("/named-query.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req, resp);
    }
}