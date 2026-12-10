package com.example.MicroCourse.provider.controller;

import com.example.MicroCourse.provider.entity.CourseEnrollment;
import com.example.MicroCourse.provider.entity.Instructor;
import com.example.MicroCourse.provider.entity.InstructorAccount;
import com.example.MicroCourse.provider.service.InstructorService;
import com.example.MicroCourse.provider.service.InstructorAccountService;
import com.example.MicroCourse.provider.entity.Review;
import com.example.MicroCourse.provider.service.ReviewService;
import com.example.MicroCourse.provider.service.CourseEnrollmentService;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.security.crypto.password.PasswordEncoder;

import java.util.List;
import java.util.Locale;

import jakarta.servlet.http.HttpSession;


@Controller 
@RequestMapping("/instructors")
public class InstructorPageController {
    private final InstructorService instructorService;
    private final InstructorAccountService accountService;
    private final ReviewService reviewService;
    private final CourseEnrollmentService enrollmentService;
    private final PasswordEncoder passwordEncoder;
    public InstructorPageController(InstructorService instructorService, InstructorAccountService accountService, ReviewService reviewService, CourseEnrollmentService enrollmentService, PasswordEncoder passwordEncoder) {
        this.instructorService = instructorService;
        this.accountService = accountService;
        this.reviewService = reviewService;
        this.enrollmentService = enrollmentService;
        this.passwordEncoder = passwordEncoder;
    }

     private boolean isLoggedInInstructor(Long instructorId, HttpSession session) {
        Long loggedInInstructorId = (Long) session.getAttribute("instructorId");

        return loggedInInstructorId != null
                && loggedInInstructorId.equals(instructorId);
    }

    @GetMapping("/login")
    public String showLoginPage() {
        return "instructor-login";
    }

    @PostMapping("/login")
    public String loginInstructor(@RequestParam String email, @RequestParam String password, Model model, HttpSession session) {
        try {
            InstructorAccount account = accountService.getAccountByEmail(email);

            if (!passwordEncoder.matches(password, account.getPassword())) {
                model.addAttribute("errorMessage", "Incorrect email or password");
                return "instructor-login";
            }

            session.setAttribute("instructorId", account.getInstructor().getId());

            return "redirect:/instructors/" + account.getInstructor().getId();
        } catch (RuntimeException e) {
            model.addAttribute("errorMessage", "Incorrect email or password");
            return "instructor-login";
        }
    }

    @GetMapping("/signup")
    public String showSignupPage(Model model) {
        model.addAttribute("instructor", new Instructor());
        return "instructor-signup";
    }

    @PostMapping("/signup")
    public String createInstructor(
        @ModelAttribute Instructor instructor, @RequestParam String email, @RequestParam String password, RedirectAttributes redirectAttributes, Model model, HttpSession session) {
            if(accountService.emailExists(email)){
                model.addAttribute("instructor", instructor);
                model.addAttribute("errorMessage", "Email is already registered");
                return "instructor-signup";
            }
      Instructor savedInstructor = instructorService.createInstructor(instructor);
      InstructorAccount account = new InstructorAccount();
      account.setEmail(email);
      account.setPassword(passwordEncoder.encode(password));
      account.setInstructor(savedInstructor);
      accountService.createAccount(account);
      session.setAttribute("instructorId", savedInstructor.getId());
      redirectAttributes.addFlashAttribute("successMessage", "Instructor profile created successfully");
      return "redirect:/instructors/" + savedInstructor.getId();      
        
    }

    @PostMapping("/logout")
    public String logoutInstructor(HttpSession session) {
        session.invalidate();
        return "redirect:/instructors/login";
    }

    @GetMapping
    public String showAllInstructors(Model model) {
        model.addAttribute("instructors", instructorService.getAllInstructors());
        return "instructors";
    }

    @GetMapping("/{id}")
    public String showInstructorProfile(@PathVariable Long id, Model model) {

    Instructor instructor = instructorService.getInstructorById(id);
    model.addAttribute("instructor", instructor);

    return "instructor-profile";
    
    }

   @PostMapping("/{id}/delete")
    public String deleteInstructor(@PathVariable Long id, HttpSession session) {
        Long loggedInInstructorId = (Long) session.getAttribute("instructorId");

        if (loggedInInstructorId == null || !loggedInInstructorId.equals(id)) {
            return "redirect:/instructors";
        }

        instructorService.deleteInstructor(id);
        session.invalidate();

        return "redirect:/instructors";
    }

    @GetMapping("/{id}/reviews")
    public String showInstructorReviews(@PathVariable Long id, Model model, HttpSession session) {
        if (!isLoggedInInstructor(id, session)) {
            return "redirect:/instructors/" + id;
        }

        Instructor instructor = instructorService.getInstructorById(id);

        List<Review> reviews = reviewService.getReviewsByInstructor(id);

        double averageRating = reviews.stream()
                .mapToInt(Review::getRating)
                .average()
                .orElse(0.0);

        long fiveStarCount = reviews.stream()
                .filter(review -> review.getRating() == 5).count();

        long fourStarCount = reviews.stream()
                .filter(review -> review.getRating() == 4).count();

        long threeStarCount = reviews.stream()
                .filter(review -> review.getRating() == 3).count();

        long twoStarCount = reviews.stream()
                .filter(review -> review.getRating() == 2).count();

        long oneStarCount = reviews.stream()
                .filter(review -> review.getRating() == 1).count();

        model.addAttribute("instructor", instructor);
        model.addAttribute("instructorId", id);
        model.addAttribute("reviews", reviews);
        model.addAttribute("totalReviews", reviews.size());

        model.addAttribute("averageRating",
                String.format(Locale.US, "%.1f", averageRating));

        model.addAttribute("fiveStarCount", fiveStarCount);
        model.addAttribute("fourStarCount", fourStarCount);
        model.addAttribute("threeStarCount", threeStarCount);
        model.addAttribute("twoStarCount", twoStarCount);
        model.addAttribute("oneStarCount", oneStarCount);

        return "reviews";
    }

    @PostMapping("/{instructorId}/reviews/{reviewId}/reply")
    public String replyToInstructorReview(
            @PathVariable Long instructorId,
            @PathVariable Long reviewId,
            @RequestParam String reply,
            RedirectAttributes redirectAttributes, HttpSession session) {

        if (!isLoggedInInstructor(instructorId, session)) {
            return "redirect:/instructors/" + instructorId;
        }

        try {
            reviewService.replyToInstructorReview(instructorId, reviewId, reply);

            redirectAttributes.addFlashAttribute(
                    "successMessage",
                    "Your reply was posted successfully."
            );

        } catch (ResponseStatusException exception) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    exception.getReason()
            );
        }

        return "redirect:/instructors/" + instructorId + "/reviews";
    }

    @GetMapping("/{id}/learners")
    public String showInstructorLearners(@PathVariable Long id, Model model, HttpSession session) {
        if (!isLoggedInInstructor(id, session)) {
            return "redirect:/instructors/" + id;
        }

        Instructor instructor = instructorService.getInstructorById(id);

        List<CourseEnrollment> enrollments =
                enrollmentService.getEnrollmentsByInstructor(id);

        long totalLearners = enrollments.stream()
                .filter(enrollment -> enrollment.getCustomer() != null)
                .map(enrollment -> enrollment.getCustomer().getId())
                .distinct()
                .count();

        model.addAttribute("instructor", instructor);
        model.addAttribute("instructorId", id);
        model.addAttribute("enrollments", enrollments);
        model.addAttribute("totalLearners", totalLearners);

        return "instructor-learners";
    }
    
    @PostMapping("/{instructorId}/learners/{enrollmentId}/status")
    public String updateLearnerEnrollmentStatus(
            @PathVariable Long instructorId,
            @PathVariable Long enrollmentId,
            @RequestParam String status,
            RedirectAttributes redirectAttributes, HttpSession session) {
        
        if (!isLoggedInInstructor(instructorId, session)) {
            return "redirect:/instructors/" + instructorId;
        }
        
        try {
            enrollmentService.updateEnrollmentStatus(
                    instructorId, enrollmentId, status);

            redirectAttributes.addFlashAttribute(
                    "successMessage",
                    "Enrollment status updated successfully."
            );

        } catch (RuntimeException exception) {

            redirectAttributes.addFlashAttribute(
                    "errorMessage",
                    exception.getMessage()
            );
        }

        return "redirect:/instructors/" + instructorId + "/learners";
    }
    
}
