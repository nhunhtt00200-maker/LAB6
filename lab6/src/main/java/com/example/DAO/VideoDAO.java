package com.example.DAO;

import jakarta.persistence.EntityManager;
import jakarta.persistence.Query;
import java.util.List;

import com.example.Entity.Report;
import com.example.Entity.Video;

public class VideoDAO {
    public List<Video> random10() {
        EntityManager em = JpaUtils.getEntityManager();

        try {
            Query query = em.createNamedQuery("Report.random10");
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public List<Report> favoriteByYear(Integer year) {
        // TODO Auto-generated method stub
        throw new UnsupportedOperationException("Unimplemented method 'favoriteByYear'");
    }
}
