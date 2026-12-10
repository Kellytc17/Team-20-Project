package com.example.MicroCourse.customer.mvc;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.ui.Model;
import jakarta.servlet.http.HttpSession;


import com.example.MicroCourse.customer.entity.Customer;
import com.example.MicroCourse.customer.service.CustomerService;
import com.example.MicroCourse.provider.service.CourseService;
import com.example.MicroCourse.provider.entity.Course;
import com.example.MicroCourse.provider.entity.CourseEnrollment;
import com.example.MicroCourse.provider.service.CourseEnrollmentService;
import com.example.MicroCourse.provider.service.InstructorService;
import com.example.MicroCourse.provider.service.ReviewService;
import com.example.MicroCourse.provider.entity.Review;
import com.example.MicroCourse.provider.entity.Instructor;


@Controller 
@RequestMapping("/customers")
public class CustomerUIController {
    private final CustomerService service; 
    private final CourseService courseService; 
    private final CourseEnrollmentService enrollmentService; 
    private final InstructorService instructorService;
private final ReviewService reviewService;

    public CustomerUIController(CustomerService service,CourseService courseService,
        CourseEnrollmentService enrollmentService,InstructorService instructorService,ReviewService reviewService) {
    this.service = service;
    this.courseService = courseService;
    this.enrollmentService = enrollmentService;
    this.instructorService = instructorService;
    this.reviewService = reviewService;
}
    //Register a new user 
    @GetMapping("/register")
    public String registerForm(Model model){

        model.addAttribute("customer", new Customer());
        return "CustomerTemplates/CustomerRegister";
    }

    @PostMapping("/register")
    public String registerCustomer(@ModelAttribute Customer customer){
        Customer savedCustomer = service.registerCustomer(customer);
        return "redirect:/customers/dashboard/" + savedCustomer.getId();
    }
    
    
    @GetMapping("/profile/{id}")
    public String profile(@PathVariable Long id, Model model) {
        model.addAttribute("customer", service.getCustomer(id));
        return "CustomerTemplates/CustomerProfile";
    }

    // Dashboard Mappings
    @GetMapping("/dashboard/{id}")
    public String dashboard(@PathVariable Long id, Model model) {
        model.addAttribute("customer", service.getCustomer(id));

        return "CustomerTemplates/CustomerDashboard"; 

    }

    // Edit Profile Page 
    @GetMapping("/edit-details/{id}")
    public String editDetails(@PathVariable Long id, Model model) {
        model.addAttribute("customer", service.getCustomer(id));
        return "CustomerTemplates/EditProfile";
    }

    @PostMapping("/edit-details/{id}")
    public String updateDetails(@PathVariable Long id, @ModelAttribute Customer customer) {
        service.updateProfile(id, customer);

        return "redirect:/customers/profile/" + id;
    }

    // View Enrolled Courses
    @GetMapping("/course/{courseId}") 
    public String courseDetails(@PathVariable Long courseId, Model model) {
        model.addAttribute("course", courseService.getCourseById(courseId));
        
        return "course-details";
    }

    // Login 
    @GetMapping("/login")
    public String loginPage() {
        return "CustomerTemplates/customer-login";
    }

    @PostMapping("/login")
    public String login(@RequestParam String userName,@RequestParam String password,
                        HttpSession session, Model model) {
        try {

            Customer customer = service.loginByUserName(userName, password);

            session.setAttribute("customerId", customer.getId());

            return "redirect:/customers/dashboard/" + customer.getId();

        } catch (RuntimeException e) {

            model.addAttribute("errorMessage", e.getMessage());

            return "CustomerTemplates/customer-login";
        }
    }

    @PostMapping("/review/{instructorId}")
    public String submitReview(
            @PathVariable Long instructorId,
            @RequestParam Integer rating,
            @RequestParam String comment,
            HttpSession session) {

        Long customerId =
                (Long) session.getAttribute("customerId");

        Customer customer =
                service.getCustomer(customerId);

        Instructor instructor =
                instructorService.getInstructorById(
                        instructorId);

        Review review =
                new Review();

        review.setCustomer(customer);
        review.setInstructor(instructor);
        review.setRating(rating);
        review.setComment(comment);

        reviewService.createReview(review);

        return "redirect:/customers/dashboard/"
                + customerId;
    }

    @PostMapping("/enroll/{courseId}")
public String enroll(
        @PathVariable Long courseId,
        HttpSession session) {

    Long customerId =
            (Long) session.getAttribute("customerId");

    Customer customer =
            service.getCustomer(customerId);

    Course course =
            courseService.getCourseById(courseId);

    CourseEnrollment enrollment =
            new CourseEnrollment();

    enrollment.setCustomer(customer);
    enrollment.setCourse(course);
    enrollment.setStatus("ENROLLED");

    enrollmentService.createEnrollment(enrollment);

    return "redirect:/customers/dashboard/" + customerId;
}

@GetMapping("/my-courses")
public String myCourses(
        HttpSession session,
        Model model) {

    Long customerId =
            (Long) session.getAttribute("customerId");

    model.addAttribute(
            "enrollments",
            enrollmentService.getEnrollmentsByCustomer(customerId));

    return "CustomerTemplates/MyCourses";
}

}
