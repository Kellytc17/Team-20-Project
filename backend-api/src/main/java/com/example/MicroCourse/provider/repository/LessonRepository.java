package com.example.MicroCourse.provider.repository;

import com.example.MicroCourse.provider.entity.Lesson;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface LessonRepository extends JpaRepository<Lesson, Long> {
    void deleteByCourse_Instructor_Id(Long instructorId);
    void deleteByCourse_Id(Long courseId);
}
