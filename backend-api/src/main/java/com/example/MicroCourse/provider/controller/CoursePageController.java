package com.example.MicroCourse.provider.controller;

import com.example.MicroCourse.provider.entity.Course;
import com.example.MicroCourse.provider.entity.Instructor;
import com.example.MicroCourse.provider.service.CourseService;
import com.example.MicroCourse.provider.service.InstructorService;
import com.example.MicroCourse.provider.repository.CohortRepository;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.servlet.http.HttpSession;

@Controller 
@RequestMapping("/instructors/{instructorId}/courses")
public class CoursePageController {
    private final CourseService courseService;
    private final InstructorService instructorService;
    private final CohortRepository cohortRepository;

    public CoursePageController(CourseService courseService, InstructorService instructorService, CohortRepository cohortRepository) {
        this.courseService = courseService;
        this.instructorService = instructorService;
        this.cohortRepository = cohortRepository;
    }

    private boolean isOwner(Long instructorId, HttpSession session) {
        Long loggedInInstructorId =
                (Long) session.getAttribute("instructorId");

        return loggedInInstructorId != null
                && loggedInInstructorId.equals(instructorId);
    }

    @GetMapping("/new")
    public String showCourseForm(@PathVariable Long instructorId, Model model, HttpSession session) {
        if (!isOwner(instructorId, session)) {
            return "redirect:/instructors/" + instructorId;
        }
        model.addAttribute("course", new Course());
        model.addAttribute("instructorId", instructorId);
        return "course-form";
    }

    @PostMapping 
    public String publishCourse(@PathVariable Long instructorId, @ModelAttribute Course course, RedirectAttributes redirectAttributes, HttpSession session) {
        if (!isOwner(instructorId, session)) {
            return "redirect:/instructors/" + instructorId;
        }
        
        Instructor instructor = instructorService.getInstructorById(instructorId);
        course.setInstructor(instructor);
        courseService.createCourse(course);
        redirectAttributes.addFlashAttribute("successMessage", "Course published successfully");
        
        return "redirect:/instructors/" + instructorId + "/courses";
    }

    @GetMapping 
    public String showInstructorCourses(@PathVariable Long instructorId, Model model, HttpSession session) {
        if (!isOwner(instructorId, session)) {
            return "redirect:/instructors/" + instructorId;
        }
        
        model.addAttribute("courses", courseService.getCoursesByInstructor(instructorId));
        model.addAttribute("instructorId", instructorId);
        model.addAttribute("cohortCourseIds", cohortRepository.findCourseIdsWithCohorts());

        return "instructor-courses";
    }


    @GetMapping("/{courseId}/edit")
        public String showEditCourseForm(@PathVariable Long instructorId, @PathVariable Long courseId, Model model, RedirectAttributes redirectAttributes, HttpSession session) {
            if (!isOwner(instructorId, session)) {
                return "redirect:/instructors/" + instructorId;
            }            
            Course course = courseService.getCourseById(courseId);
                if (course.getInstructor() == null || !instructorId.equals(course.getInstructor().getId())) {redirectAttributes.addFlashAttribute("errorMessage", "You cannot edit this course.");
                    return "redirect:/instructors/" + instructorId + "/courses";
                }

                model.addAttribute("course", course);
                model.addAttribute("instructorId", instructorId);
                model.addAttribute("cohortCourseIds", cohortRepository.findCourseIdsWithCohorts());

            return "course-edit";
        }
    @PostMapping("/{courseId}/edit")
        public String updateCourse(@PathVariable Long instructorId, @PathVariable Long courseId, @ModelAttribute Course updatedCourse, RedirectAttributes redirectAttributes, HttpSession session) {
            if (!isOwner(instructorId, session)) {
                return "redirect:/instructors/" + instructorId;
            }

            Course existingCourse = courseService.getCourseById(courseId);
                if (existingCourse.getInstructor() == null || !instructorId.equals(existingCourse.getInstructor().getId())) { redirectAttributes.addFlashAttribute("errorMessage", "You cannot edit this course.");
                    return "redirect:/instructors/" + instructorId + "/courses";
                }

                updatedCourse.setInstructor(existingCourse.getInstructor());
                courseService.updateCourse(courseId, updatedCourse);

                redirectAttributes.addFlashAttribute("successMessage", "Course updated successfully.");
            return "redirect:/instructors/" + instructorId + "/courses";
        }

    @PostMapping("/{courseId}/delete")
        public String deleteCourse(@PathVariable Long instructorId, @PathVariable Long courseId, RedirectAttributes redirectAttributes, HttpSession session) {  
            if (!isOwner(instructorId, session)) {
                return "redirect:/instructors/" + instructorId;
            }            
            Course course = courseService.getCourseById(courseId);
        
            if (course.getInstructor() == null || !instructorId.equals(course.getInstructor().getId())) { redirectAttributes.addFlashAttribute("errorMessage", "You cannot delete this course.");
                return "redirect:/instructors/" + instructorId + "/courses";
            }
                courseService.deleteCourse(courseId);
                redirectAttributes.addFlashAttribute("successMessage", "Course deleted successfully.");
    
            return "redirect:/instructors/" + instructorId + "/courses";
        }

}
