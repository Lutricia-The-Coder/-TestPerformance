/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Interface.java to edit this template
 */
package za.ac.tut.ejb.bl;

import java.util.List;
import javax.ejb.Local;
import za.ac.tut.entities.Student;

/**
 *
 * @author lucas
 */
@Local
public interface StudentFacadeLocal {

    void create(Student student);

    void edit(Student student);

    void remove(Student student);

    Student find(Object id);
    
    Student findByNameAndSurname(String firstName, String surname);

    List<Student> findAll();

    /**
     *
     * @param range
     * @return
     */
    List<Student> findRange(int[] range);
    
    Integer cntAllMaleStudents();
    Integer cntAllFemaleStudents();
    Integer cntAllPassedStudents();
    Integer cntAllFailedStudents();
    Integer cntAllPassedMaleStudents();
    Integer cntAllPassedFemaleStudents();
    Integer cntAllFailedMaleStudents();
    Integer cntAllFailedFemaleStudents();
    List<Student> findStudentsWithinRangeAgeRange(Integer minAge, Integer maxAge);
    Double getHighestMark();
    Double getLowestMark();
    Double getAvgMark();
    int count();
}
