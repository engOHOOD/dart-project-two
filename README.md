[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/qNpbY4Rs)

## **Project Title: "EduTrack" - Student & Academic Management System**

### **1. Project Overview**

The goal of this project is to develop a command-line interface (CLI) tool for educational institutions to manage student data, course enrollments, and academic performance tracking. The system must handle different user roles and perform automated GPA calculations.

### **2. Stakeholders & Personas**

* **Registrar (Admin):** Responsible for creating courses and registering students.
* **Student:** The entity whose academic progress is being tracked.

### **3. Functional Requirements (User Stories)**

| ID | Requirement Name | Description |
| --- | --- | --- |
| **FR1** | **User Hierarchy** | The system must distinguish between a base `User` (Name, ID) and a `Student` using inheritance. |
| **FR2** | **Course Management** | The system must allow the definition of courses with: `Title`, `CourseCode`, and `CreditHours`. |
| **FR3** | **Enrollment Logic** | A student should be able to enroll in multiple courses. Prevent duplicate enrollments. |
| **FR4** | **Grading System** | The system must allow assigning a grade (0.0 to 100.0) to each course for a specific student. |
| **FR5** | **GPA Calculation Engine** | The system must automatically calculate the weighted GPA based on Credit Hours. |

---

### **4. Technical Mapping (The "What to apply" for Students)**

Students must demonstrate the following **Dart** concepts:

1. **Object-Oriented Programming (OOP):**
* **Inheritance:** Create a `Person` class and extend it to a `Student` class.
* **Encapsulation:** Keep the `_grades` map private and provide a method `addGrade()`.
* **Abstraction:** (Optional) Use an abstract class for `ReportGenerator`.


2. **Data Structures:**
* Use `List<Course>` to store the catalog.
* Use `Map<String, double>` to map `CourseCode` to the student's `Grade`.


3. **Logic & Flow Control:**
* Use `for` loops to iterate through enrolled courses for GPA calculation.
* Use `if-else` or `switch` to determine the letter grade (A, B, C, etc.).


4. **Error Handling:**
* Implement `try-catch` to handle invalid inputs (e.g., entering a string instead of a number for a grade).



---

### **5. Business Logic for GPA (The Formula)**

To make it professional, the GPA should be calculated as follows:


> *Note: Grade points: 90+ = 4.0, 80+ = 3.0, 70+ = 2.0, 60+ = 1.0, below 60 = 0.*

---

### **6. Expected Terminal Output**

```text
==========================================
   UNIVERSITY MANAGEMENT SYSTEM - v1.0
==========================================
Status: Registering Student [Sarah - ID: 22091]
Status: Enrolling in [CS101 - Dart Programming] - 3 Credits
Status: Enrolling in [MATH201 - Calculus] - 4 Credits

Final Academic Report:
------------------------------------------
Course: CS101 | Grade: 95.0 | Points: 4.0
Course: MATH201 | Grade: 82.0 | Points: 3.0
------------------------------------------
Total Credits: 7
Semester GPA: 3.42
Status: Academic Standing - Excellent
==========================================

```
