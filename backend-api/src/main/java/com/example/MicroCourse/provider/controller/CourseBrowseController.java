package com.example.MicroCourse.provider.controller;

import com.example.MicroCourse.provider.service.CourseService;
import com.example.MicroCourse.provider.repository.CohortRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller 
public class CourseBrowseController {
    private final CourseService courseService;
    private final CohortRepository cohortRepository;
    public CourseBrowseController(CourseService courseService, CohortRepository cohortRepository) {
        this.courseService = courseService;
        this.cohortRepository = cohortRepository;
    }

    @GetMapping("/courses")
    public String showAllCourses(Model model) {
        model.addAttribute("courses", courseService.getAllCourses());
        model.addAttribute("cohortCourseIds", cohortRepository.findCourseIdsWithCohorts());
        return "courses";
    }

    @GetMapping 
    public String showHomePage(Model model) {
        model.addAttribute("courses", courseService.getAllCourses());
        model.addAttribute("cohortCourseIds", cohortRepository.findCourseIdsWithCohorts());
        return "index";
    }


}
