package com.example.DAO;

import java.util.List;

import com.example.Entity.Report;

import jakarta.persistence.EntityManager;
import jakarta.persistence.StoredProcedureQuery;

public class ReportDAO {
    public List<Report> favoriteByYear(Integer year) {
        EntityManager em = JpaUtils.getEntityManager();

        try {

            StoredProcedureQuery query =
                    em.createNamedStoredProcedureQuery(
                            "Report.favoriteByYear");

            query.setParameter("year", year);

            return query.getResultList();

        } finally {
            em.close();
        }
    }
}
