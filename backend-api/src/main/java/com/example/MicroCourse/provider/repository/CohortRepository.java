package com.example.MicroCourse.provider.repository;

import com.example.MicroCourse.provider.entity.Cohort;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface CohortRepository extends JpaRepository<Cohort, Long> {

    List<Cohort> findByInstructor_Id(Long instructorId);

    Optional<Cohort> findByIdAndInstructor_Id(
            Long cohortId, Long instructorId);
}
