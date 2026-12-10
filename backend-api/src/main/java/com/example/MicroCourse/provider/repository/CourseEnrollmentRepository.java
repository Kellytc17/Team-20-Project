package com.example.MicroCourse.provider.repository;

import com.example.MicroCourse.provider.entity.CourseEnrollment;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface CourseEnrollmentRepository extends JpaRepository<CourseEnrollment, Long> {

    List<CourseEnrollment> findByCustomer_Id(Long customerId);

    List<CourseEnrollment> findByCourse_Id(Long courseId);

    Optional<CourseEnrollment> findByIdAndCourse_Instructor_Id(Long enrollmentId, Long instructorId);

    List<CourseEnrollment> findByCourse_Instructor_Id(Long instructorId);

    void deleteByCourse_Id(Long courseId);
}
