package za.ac.tut.ejb.bl;

import java.util.List;
import javax.ejb.Stateless;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import za.ac.tut.entities.Student;

@Stateless
public class StudentFacade extends AbstractFacade<Student> implements StudentFacadeLocal {

    @PersistenceContext(unitName = "TestPerformanceEJBModuleV1PU")
    private EntityManager em;

    @Override
    protected EntityManager getEntityManager() {
        return em;
    }

    public StudentFacade() {
        super(Student.class);
    }

    @Override
    public Integer cntAllMaleStudents() {
        // Fix: Changed to createQuery, removed order by (can't order a count), cast to Long then int
        Query query = em.createQuery("SELECT count(s) FROM Student s WHERE s.gender = 'M'");
        Long count = (Long) query.getSingleResult();
        return count.intValue();    
    }

    @Override
    public Integer cntAllFemaleStudents() {
        Query query = em.createQuery("SELECT count(s) FROM Student s WHERE s.gender = 'F'");
        Long count = (Long) query.getSingleResult();
        return count.intValue();
    }

    @Override
    public Integer cntAllPassedStudents() {
        Query query = em.createQuery("SELECT count(s) FROM Student s WHERE s.percMarkObtained >= 50.0");
        Long count = (Long) query.getSingleResult();
        return count.intValue();
    }

    @Override
    public Integer cntAllFailedStudents() {
        Query query = em.createQuery("SELECT count(s) FROM Student s WHERE s.percMarkObtained < 50.0");
        Long count = (Long) query.getSingleResult();
        return count.intValue();
    }

    @Override
    public Integer cntAllPassedMaleStudents() {
        Query query = em.createQuery("SELECT count(s) FROM Student s WHERE s.percMarkObtained >= 50.0 AND s.gender='M'");
        Long count = (Long) query.getSingleResult();
        return count.intValue();  
    }

    @Override
    public Integer cntAllPassedFemaleStudents() {
        Query query = em.createQuery("SELECT count(s) FROM Student s WHERE s.percMarkObtained >= 50.0 AND s.gender='F'");
        Long count = (Long) query.getSingleResult();
        return count.intValue(); 
    }

    @Override
    public Integer cntAllFailedMaleStudents() {
        Query query = em.createQuery("SELECT count(s) FROM Student s WHERE s.percMarkObtained < 50.0 AND s.gender='M'");
        Long count = (Long) query.getSingleResult();
        return count.intValue();  
    }

    @Override
    public Integer cntAllFailedFemaleStudents() {
        Query query = em.createQuery("SELECT count(s) FROM Student s WHERE s.percMarkObtained < 50.0 AND s.gender='F'");
        Long count = (Long) query.getSingleResult();
        return count.intValue(); 
    }

    @Override
    public List<Student> findStudentsWithinRangeAgeRange(Integer minAge, Integer maxAge) {
        // Fix: SELECT s instead of count(s), and <= for maxTargetAge
        Query query = em.createQuery("SELECT s FROM Student s WHERE s.age >= :minTargetAge AND s.age <= :maxTargetAge");
        query.setParameter("minTargetAge", minAge);
        query.setParameter("maxTargetAge", maxAge);
        return query.getResultList();  
    }

    @Override
    public Double getHighestMark() {
        // Fix: removed stray ')'
        Query query = em.createQuery("SELECT MAX(s.percMarkObtained) FROM Student s");
        return (Double) query.getSingleResult();
    }

    @Override
    public Double getLowestMark() {
        // Fix: removed stray ')'
        Query query = em.createQuery("SELECT MIN(s.percMarkObtained) FROM Student s");
        return (Double) query.getSingleResult();
    }

    @Override
    public Double getAvgMark() {
        // Fix: removed stray ')'
        Query query = em.createQuery("SELECT AVG(s.percMarkObtained) FROM Student s");
        return (Double) query.getSingleResult();
    }

    @Override
    public Student findByNameAndSurname(String firstName, String surname) {
        // Fix: changed a.lastName to s.lastName
        Query query = em.createQuery("SELECT s FROM Student s WHERE s.firstName = :fname AND s.lastName = :sname");
        query.setParameter("fname", firstName);
        query.setParameter("sname", surname);
        
        try {
            return (Student) query.getSingleResult();
        } catch (Exception e) {
            return null; // Safely return null if no student is found
        }
    }
}