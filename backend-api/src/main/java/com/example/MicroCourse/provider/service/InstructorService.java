package com.example.MicroCourse.provider.service;

import com.example.MicroCourse.provider.entity.Instructor;
import com.example.MicroCourse.provider.repository.InstructorRepository;
import com.example.MicroCourse.provider.repository.InstructorAccountRepository;
import com.example.MicroCourse.provider.repository.CourseRepository;
import com.example.MicroCourse.provider.repository.CohortRepository;
import com.example.MicroCourse.provider.repository.LessonRepository;
import com.example.MicroCourse.provider.repository.ReviewRepository;
import com.example.MicroCourse.provider.repository.ResourceRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class InstructorService {

    private final InstructorRepository instructorRepository;
    private final InstructorAccountRepository accountRepository;
    private final CourseRepository courseRepository;
    private final CohortRepository cohortRepository;
    private final LessonRepository lessonRepository;
    private final ReviewRepository reviewRepository;
    private final ResourceRepository resourceRepository;

    public InstructorService(InstructorRepository instructorRepository, InstructorAccountRepository accountRepository, CourseRepository courseRepository, CohortRepository cohortRepository, LessonRepository lessonRepository, ReviewRepository reviewRepository, ResourceRepository resourceRepository) {
        this.instructorRepository = instructorRepository;
        this.accountRepository = accountRepository;
        this.courseRepository = courseRepository;
        this.cohortRepository = cohortRepository;
        this.lessonRepository = lessonRepository;
        this.reviewRepository = reviewRepository;
        this.resourceRepository = resourceRepository;
    }

    public Instructor createInstructor(Instructor instructor) {
        return instructorRepository.save(instructor);
    }

    public List<Instructor> getAllInstructors() {
        return instructorRepository.findAll();
    }

    public Instructor getInstructorById(Long id) {
        return instructorRepository.findById(id)
                .orElseThrow(() ->
                        new RuntimeException("Instructor not found with ID: " + id));
    }

    public Instructor updateInstructor(Long id, Instructor updatedInstructor) {
        Instructor existingInstructor = getInstructorById(id);

        existingInstructor.setName(updatedInstructor.getName());
        existingInstructor.setQualifications(updatedInstructor.getQualifications());
        existingInstructor.setAreasOfExpertise(updatedInstructor.getAreasOfExpertise());
        existingInstructor.setProfileDescription(updatedInstructor.getProfileDescription());

        return instructorRepository.save(existingInstructor);
    }

    @Transactional
    public void deleteInstructor(Long id) {
        Instructor instructor = getInstructorById(id);
        accountRepository.deleteByInstructor_Id(id);
        cohortRepository.deleteLearnerAssociationsByInstructorId(id);
        cohortRepository.deleteByInstructor_Id(id);
        resourceRepository.deleteByLesson_Course_Instructor_Id(id);
        lessonRepository.deleteByCourse_Instructor_Id(id);
        courseRepository.deleteByInstructor_Id(id);
        reviewRepository.deleteByInstructor_Id(id);
        instructorRepository.delete(instructor);
    }
}
