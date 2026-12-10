package com.example.MicroCourse.provider.controller;

import com.example.MicroCourse.provider.entity.Cohort;
import com.example.MicroCourse.provider.entity.Course;
import com.example.MicroCourse.provider.entity.CourseEnrollment;
import com.example.MicroCourse.provider.service.CohortService;
import com.example.MicroCourse.provider.service.CourseEnrollmentService;
import com.example.MicroCourse.provider.service.CourseService;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDate;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/instructors/{instructorId}/cohorts")
public class CohortController {

    private final CohortService cohortService;
    private final CourseService courseService;
    private final CourseEnrollmentService enrollmentService;

    public CohortController(
            CohortService cohortService,
            CourseService courseService,
            CourseEnrollmentService enrollmentService) {

        this.cohortService = cohortService;
        this.courseService = courseService;
        this.enrollmentService = enrollmentService;
    }

    private boolean isOwner(Long instructorId, HttpSession session) {
        Long loggedInInstructorId =
                (Long) session.getAttribute("instructorId");

        return loggedInInstructorId != null
                && loggedInInstructorId.equals(instructorId);
    }

    @GetMapping
    public String showCohorts( @PathVariable Long instructorId, Model model, HttpSession session) {

        if (!isOwner(instructorId, session)) {
            return "redirect:/instructors/" + instructorId;
        }

        List<Cohort> cohorts =
                cohortService.getCohortsByInstructor(instructorId);

        List<Course> courses =
                courseService.getCoursesByInstructor(instructorId);

        model.addAttribute("instructorId", instructorId);
        model.addAttribute("cohorts", cohorts);
        model.addAttribute("courses", courses);

        return "instructor-cohorts";
    }

    @PostMapping
    public String createCohort(
            @PathVariable Long instructorId,
            @RequestParam Long courseId,
            @RequestParam String name,
            @RequestParam(required = false) String description,
            @RequestParam(required = false) LocalDate startDate,
            @RequestParam(required = false) LocalDate endDate,
            RedirectAttributes redirectAttributes, HttpSession session) {

        if (!isOwner(instructorId, session)) {
            return "redirect:/instructors/" + instructorId;
        }

        try {
            cohortService.createCohort(
                    instructorId,
                    courseId,
                    name,
                    description,
                    startDate,
                    endDate);

            redirectAttributes.addFlashAttribute(
                    "successMessage", "Cohort created successfully.");

        } catch (RuntimeException exception) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage", exception.getMessage());
        }

        return "redirect:/instructors/" + instructorId + "/cohorts";
    }

    @GetMapping("/{cohortId}")
    public String showCohortDetails(
            @PathVariable Long instructorId,
            @PathVariable Long cohortId,
            Model model, HttpSession session) {

        if (!isOwner(instructorId, session)) {
            return "redirect:/instructors/" + instructorId;
        }

        Cohort cohort =
                cohortService.getCohortById(instructorId, cohortId);

        List<CourseEnrollment> courseEnrollments =
                enrollmentService.getEnrollmentsByCourse(
                        cohort.getCourse().getId());

        Set<Long> assignedLearnerIds = cohort.getLearners().stream()
                .map(learner -> learner.getId())
                .collect(Collectors.toSet());

        List<CourseEnrollment> availableEnrollments =
                courseEnrollments.stream()
                        .filter(enrollment ->
                                enrollment.getCustomer() != null &&
                                "Enrolled".equalsIgnoreCase(
                                        enrollment.getStatus()) &&
                                !assignedLearnerIds.contains(
                                        enrollment.getCustomer().getId()))
                        .collect(Collectors.toList());

        model.addAttribute("instructorId", instructorId);
        model.addAttribute("cohort", cohort);
        model.addAttribute("availableEnrollments", availableEnrollments);

        return "cohort-details";
    }

    @PostMapping("/{cohortId}/assign")
    public String assignLearner(
            @PathVariable Long instructorId,
            @PathVariable Long cohortId,
            @RequestParam Long customerId,
            RedirectAttributes redirectAttributes, HttpSession session) {

        if (!isOwner(instructorId, session)) {
            return "redirect:/instructors/" + instructorId;
        }

        try {
            cohortService.assignLearner(
                    instructorId, cohortId, customerId);

            redirectAttributes.addFlashAttribute(
                    "successMessage", "Learner assigned successfully.");

        } catch (RuntimeException exception) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage", exception.getMessage());
        }

        return "redirect:/instructors/" + instructorId
                + "/cohorts/" + cohortId;
    }

    @PostMapping("/{cohortId}/remove/{customerId}")
    public String removeLearner(
            @PathVariable Long instructorId,
            @PathVariable Long cohortId,
            @PathVariable Long customerId,
            RedirectAttributes redirectAttributes, HttpSession session) {

        if (!isOwner(instructorId, session)) {
            return "redirect:/instructors/" + instructorId;
        }

        try {
            cohortService.removeLearner(
                    instructorId, cohortId, customerId);

            redirectAttributes.addFlashAttribute(
                    "successMessage", "Learner removed successfully.");

        } catch (RuntimeException exception) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage", exception.getMessage());
        }

        return "redirect:/instructors/" + instructorId
                + "/cohorts/" + cohortId;
    }

    @PostMapping("/{cohortId}/delete")
    public String deleteCohort(
            @PathVariable Long instructorId,
            @PathVariable Long cohortId,
            RedirectAttributes redirectAttributes, HttpSession session) {

        if (!isOwner(instructorId, session)) {
            return "redirect:/instructors/" + instructorId;
        }

        try {
            cohortService.deleteCohort(instructorId, cohortId);

            redirectAttributes.addFlashAttribute(
                    "successMessage", "Cohort deleted successfully.");

        } catch (RuntimeException exception) {
            redirectAttributes.addFlashAttribute(
                    "errorMessage", exception.getMessage());
        }

        return "redirect:/instructors/" + instructorId + "/cohorts";
    }
}