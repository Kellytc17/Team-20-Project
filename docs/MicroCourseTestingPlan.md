**Project Name:**  MicroCourse 
**Version:** 1.0
**Date:**  12/10/2026
**Purpose:** Requirements test plan for the MicroCourse application, focusing on instructor/provider functionality

## Actors
- Provider P: Instructor who creates and manages courses
- Customer C:
- Course S: Course published by an instructor 
- Cohort CO: Group of learners enrolled in a course

## Use Cases
#### 1. Customer: US‑CUST‑001 — Register & manage profile
1. Customer C1 logs in for the first time and creates a profile.
2. C1 edits their profile to add preferences.
3. C1 exits.

#### 2. 
1.
2. 

#### 5. Provider: US-5 - Create Instructor Profile 
1. Provider P1 visits the instructor signup page.
2. P1 enters their instructor information, email, and password.
3. P1 submits the registration form.
4. The instructor profile is created and saved.
5. P1's profile is visible to customers.
6. P1 logs out.

#### 6. Provider: US-6 - Publish Courses 
1. Provider P1 logs in.
2. P1 navigates to the course creation page.
3. P1 enters the course title, description, topic, price, and duration.
4. P1 publishes course S1.
5. S1 is saved and appears in P1's published courses.
6. Customers can view S1 on the Browse Courses page.

### 7. Provider: US-7 - Manage Reviews
1. Provider P1 logs in.
2. P1 navigates to the reviews section.
3. P1 views reviews submitted by customers.
4. P1 selects review R1 and submits a response.
5. The response is saved and displayed with the review.

### 8. Provider: US-8 - Manage Courses
1. Provider P1 logs in and navigates to their published courses.
2. P1 selects course S1 to edit.
3. P1 updates the course information.
4. P1 saves the changes.
5. The updated course information is displayed to customers.

### 9. Provider: US-9 - Manage Enrolled Learners
1. Provider P1 logs in.
2. P1 navigates to the enrolled learners section.
3. P1 views the learners enrolled in course S1.
4. P1 views learner enrollment information.
5. P1 updates an enrollment status.
6. The updated information is saved.

## CROSS-CUTTING TEST SCENARIOS (Non-Functional Requirements)

### Performance Requirements

**Scenario P1: Browse Course Page response time < 1.5 seconds**
- **Setup:** Server under typical load at least 10 published courses
- **Steps:**
  1. Measure response time for loading the Browse Courses page 
  2. Repeat 10 times
- **Expected Outcome:** 95% of requests ≤ 1.5 seconds

**Scenario P2:** Instructor profile details load < 1.5 seconds
- **Setup:** Server under typical load with an instructor profile containing published courses and reviews
- **Steps:**
  1. Measure repsonse time for loading an instructor profile
  2. Repeat 10 times
- **Expected Outcome:** 95% of request complete within 1.5 seconds 

### Security & Privacy Requirements

**Scenario S1:** Instructor only access to course management 
- **Setup:** A customer attempts to access instructor-only course management pages
- **Steps:**
  1. Customer C1 logs in 
  2. C1 attempts to access an instructor's course creation or editing page 
  3. Observe the repsonse
- **Expected Outcome:**  
  - Access is denied 
  - Customers cannot create, edit, or delete instructor courses
  - instructor only information is not exposed

**Scenario S2:** Instructors can only manage their own profiles and courses
- **Setup:** Two instructors accounts exist P1 and P2, with separate profiles and courses 
- **Steps:**
  1. P1 logs in 
  2. P1 attempts to edit or delete a course belonging to P2
  3. P1 attempts to delete P2's instructor profile
  4. Observe the response 
- **Expected Outcome:**
  - P1 cannont edit or delete P2's courses
  - P1 cannot delete P2's instuctor profile
  - P1 can only delete their own profile 

**Scenario S3:** 
- **Setup:** 
- **Steps:**
  1. 
  2. 
- **Expected Outcome:**

**Scenario S4:** 
- **Setup:** 
- **Steps:**
  1. 
  2. 
- **Expected Outcome:**

### Usability Requirements

**Scenario U1:** Instructor creates a profile and publishes a course within 5 minutes
- **Setup:** A new instructor is participating in usability testing.
- **Steps:**
  1. P1 opens the instructor signup page.
  2. P1 creates an instructor profile.
  3. P1 navigates to the course creation page.
  4. P1 enters the required course information and publishes a course.
  5. Record the time taken to complete the process.
- **Expected Outcome:** 
  - Instructor can create a profile and publish a course within 5 minutes.
  - The profile and published course are saved successfully.

**Scenario U2:** Instructor manages enrolled learners
- **Setup:** An instructor has a published course with at least one enrolled learner.
- **Steps:**
  1. P1 logs in and navigates to the enrolled learners page.
  2. P1 locates a learner enrolled in their course.
  3. P1 views the learner's enrollment information.
  4. P1 updates the learner's enrollment status.
  5. Record the time taken to complete the process.
- **Expected Outcome:** 
  - Instructor can locate and view enrolled learners.
  - Instructor can update the learner's enrollment status successfully.
  - Updated enrollment information is saved and displayed correctly.

**Scenario U3:** 
- **Setup:** 
- **Steps:**
  1. 
  2. 
- **Expected Outcome:** 

**Scenario U4:** 
- **Setup:** 
- **Steps:**
  1. 
  2. 
- **Expected Outcome:** 