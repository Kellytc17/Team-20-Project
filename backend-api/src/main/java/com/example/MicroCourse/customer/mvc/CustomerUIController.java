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

@Controller 
@RequestMapping("/customers")
public class CustomerUIController {
    private final CustomerService service; 
    private final CourseService courseService; 

    public CustomerUIController(CustomerService service, CourseService courseService){
        this.service = service;
        this.courseService = courseService;
         System.out.println("CustomerUIController loaded");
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
    public String courseDetails(@PathVariable Long courseId, @PathVariable Long customerId, Model model) {
        model.addAttribute("course", courseService.getCourseById(courseId));
        model.addAttribute("customer",service.getCustomer(customerId));
        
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

            return "redirect:/customers/CustomerDashboard/" + customer.getId();

        } catch (RuntimeException e) {

            model.addAttribute("errorMessage", e.getMessage());

            return "CustomerTemplates/customer-login";
        }
    }

}
