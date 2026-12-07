package com.example.MicroCourse.provider.service;

import com.example.MicroCourse.customer.entity.Customer;
import com.example.MicroCourse.provider.entity.Cohort;
import com.example.MicroCourse.provider.entity.Course;
import com.example.MicroCourse.provider.entity.CourseEnrollment;
import com.example.MicroCourse.provider.entity.Instructor;
import com.example.MicroCourse.provider.repository.CohortRepository;
import com.example.MicroCourse.provider.repository.CourseEnrollmentRepository;
import com.example.MicroCourse.provider.repository.CourseRepository;
import com.example.MicroCourse.provider.repository.InstructorRepository;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;

@Service
public class CohortService {

    private final CohortRepository cohortRepository;
    private final InstructorRepository instructorRepository;
    private final CourseRepository courseRepository;
    private final CourseEnrollmentRepository enrollmentRepository;

    public CohortService(
            CohortRepository cohortRepository,
            InstructorRepository instructorRepository,
            CourseRepository courseRepository,
            CourseEnrollmentRepository enrollmentRepository) {

        this.cohortRepository = cohortRepository;
        this.instructorRepository = instructorRepository;
        this.courseRepository = courseRepository;
        this.enrollmentRepository = enrollmentRepository;
    }

    public List<Cohort> getCohortsByInstructor(Long instructorId) {
        return cohortRepository.findByInstructor_Id(instructorId);
    }

    public Cohort getCohortById(Long instructorId, Long cohortId) {
        return cohortRepository
                .findByIdAndInstructor_Id(cohortId, instructorId)
                .orElseThrow(() ->
                        new RuntimeException("Cohort not found."));
    }

    public Cohort createCohort(
            Long instructorId,
            Long courseId,
            String name,
            String description,
            LocalDate startDate,
            LocalDate endDate) {

        Instructor instructor = instructorRepository.findById(instructorId)
                .orElseThrow(() ->
                        new RuntimeException("Instructor not found."));

        Course course = courseRepository.findById(courseId)
                .orElseThrow(() ->
                        new RuntimeException("Course not found."));

        if (course.getInstructor() == null ||
                !course.getInstructor().getId().equals(instructorId)) {
            throw new RuntimeException(
                    "You can only create cohorts for your own courses.");
        }

        if (name == null || name.trim().isEmpty()) {
            throw new RuntimeException("Cohort name is required.");
        }

        if (startDate != null && endDate != null &&
                endDate.isBefore(startDate)) {
            throw new RuntimeException(
                    "The end date cannot be before the start date.");
        }

        Cohort cohort = new Cohort();
        cohort.setName(name.trim());
        cohort.setDescription(description);
        cohort.setStartDate(startDate);
        cohort.setEndDate(endDate);
        cohort.setInstructor(instructor);
        cohort.setCourse(course);

        return cohortRepository.save(cohort);
    }

    @Transactional
    public Cohort assignLearner(
            Long instructorId,
            Long cohortId,
            Long customerId) {

        Cohort cohort = getCohortById(instructorId, cohortId);

        List<CourseEnrollment> enrollments =
                enrollmentRepository.findByCustomer_Id(customerId);

        boolean enrolledInCourse = enrollments.stream()
                .anyMatch(enrollment ->
                        enrollment.getCourse() != null &&
                        enrollment.getCourse().getId()
                                .equals(cohort.getCourse().getId()) &&
                        "Enrolled".equalsIgnoreCase(enrollment.getStatus()));

        if (!enrolledInCourse) {
            throw new RuntimeException(
                    "This learner is not actively enrolled in this course.");
        }

        Customer customer = enrollments.stream()
                .filter(enrollment ->
                        enrollment.getCourse() != null &&
                        enrollment.getCourse().getId()
                                .equals(cohort.getCourse().getId()) &&
                        "Enrolled".equalsIgnoreCase(enrollment.getStatus()))
                .map(CourseEnrollment::getCustomer)
                .findFirst()
                .orElseThrow(() ->
                        new RuntimeException("Learner not found."));

        cohort.getLearners().add(customer);

        return cohortRepository.save(cohort);
    }

    @Transactional
    public Cohort removeLearner(
            Long instructorId,
            Long cohortId,
            Long customerId) {

        Cohort cohort = getCohortById(instructorId, cohortId);

        cohort.getLearners().removeIf(
                learner -> learner.getId().equals(customerId));

        return cohortRepository.save(cohort);
    }

    public void deleteCohort(Long instructorId, Long cohortId) {
        Cohort cohort = getCohortById(instructorId, cohortId);
        cohortRepository.delete(cohort);
    }
}