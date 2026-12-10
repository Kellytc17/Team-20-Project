package com.example.MicroCourse.provider.service;

import com.example.MicroCourse.provider.entity.Course;
import com.example.MicroCourse.provider.repository.CourseRepository;
import com.example.MicroCourse.provider.repository.CohortRepository;
import com.example.MicroCourse.provider.repository.CourseEnrollmentRepository;
import com.example.MicroCourse.provider.repository.LessonRepository;
import com.example.MicroCourse.provider.repository.ResourceRepository;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CourseService {

    private final CourseRepository courseRepository;
    private final CohortRepository cohortRepository;
    private final CourseEnrollmentRepository courseEnrollmentRepository;
    private final LessonRepository lessonRepository;
    private final ResourceRepository resourceRepository;

    public CourseService(CourseRepository courseRepository, CohortRepository cohortRepository, CourseEnrollmentRepository courseEnrollmentRepository, LessonRepository lessonRepository, ResourceRepository resourceRepository) {
        this.courseRepository = courseRepository;
        this.cohortRepository = cohortRepository;
        this.courseEnrollmentRepository = courseEnrollmentRepository;
        this.lessonRepository = lessonRepository;
        this.resourceRepository = resourceRepository;
    }

    public Course createCourse(Course course) {
        return courseRepository.save(course);
    }

    public List<Course> getAllCourses() {
        return courseRepository.findAll();
    }

    public List<Course> getCoursesByInstructor(Long instructorid) {
        return courseRepository.findByInstructor_Id(instructorid);
    }

    public Course getCourseById(Long id) {
        return courseRepository.findById(id)
                .orElseThrow(() ->
                        new RuntimeException("Course not found with ID: " + id));
    }

    public Course updateCourse(Long id, Course updatedCourse) {
        Course existingCourse = getCourseById(id);

        existingCourse.setTitle(updatedCourse.getTitle());
        existingCourse.setDescription(updatedCourse.getDescription());
        existingCourse.setTopic(updatedCourse.getTopic());
        existingCourse.setPrice(updatedCourse.getPrice());
        existingCourse.setDurationInHours(updatedCourse.getDurationInHours());
        existingCourse.setInstructor(updatedCourse.getInstructor());

        return courseRepository.save(existingCourse);
    }

    @Transactional
    public void deleteCourse(Long id) {
        Course course = getCourseById(id);

        cohortRepository.deleteLearnerAssociationsByCourseId(id);
        cohortRepository.deleteByCourse_Id(id);
        courseEnrollmentRepository.deleteByCourse_Id(id);
        resourceRepository.deleteByLesson_Course_Id(id);
        resourceRepository.flush();
        lessonRepository.deleteByCourse_Id(id);
        lessonRepository.flush();
        courseRepository.delete(course);
}
}