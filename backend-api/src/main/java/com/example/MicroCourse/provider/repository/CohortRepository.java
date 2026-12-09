package com.example.MicroCourse.provider.repository;

import com.example.MicroCourse.provider.entity.Cohort;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface CohortRepository extends JpaRepository<Cohort, Long> {
    boolean existsByCourse_Id(Long courseId);

    void deleteByInstructor_Id(Long instructorId);
    void deleteByCourse_Id(Long courseId);

    List<Cohort> findByInstructor_Id(Long instructorId);

    Optional<Cohort> findByIdAndInstructor_Id(
            Long cohortId, Long instructorId);

@Modifying
@Query(value = "DELETE FROM cohort_learners WHERE cohort_id IN " + "(SELECT id FROM cohorts WHERE instructor_id = :instructorId)", nativeQuery = true)
    void deleteLearnerAssociationsByInstructorId(@Param("instructorId") Long instructorId);

@Modifying
@Query(value = "DELETE FROM cohort_learners WHERE cohort_id IN " + "(SELECT id FROM cohorts WHERE course_id = :courseId)", nativeQuery = true)
    void deleteLearnerAssociationsByCourseId(@Param("courseId") Long courseId);

@Query("SELECT DISTINCT c.course.id FROM Cohort c")
    List<Long> findCourseIdsWithCohorts();
}
