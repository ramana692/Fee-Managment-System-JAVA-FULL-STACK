package com.college.entity;

import javax.persistence.*;
import java.util.HashSet;
import java.util.Set;

/**
 * Student Entity - Represents a student in the system
 */
@Entity
@Table(name = "students")
public class Student {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "student_id")
    private Long studentId;
    
    @Column(name = "name", nullable = false, length = 100)
    private String name;
    
    @Column(name = "email", unique = true, nullable = false, length = 100)
    private String email;
    
    @Column(name = "password", nullable = false)
    private String password;
    
    @Column(name = "phone", length = 15)
    private String phone;
    
    @Column(name = "course", nullable = false, length = 100)
    private String course;
    
    @Column(name = "enrollment_number", unique = true, nullable = false, length = 50)
    private String enrollmentNumber;
    
    @Column(name = "year_of_study")
    private Integer yearOfStudy;
    
    @Column(name = "is_active")
    private Boolean isActive = true;
    
    // One student can have multiple fee records
    @OneToMany(mappedBy = "student", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private Set<FeeRecord> feeRecords = new HashSet<>();
    
    // Constructors
    public Student() {
    }
    
    public Student(String name, String email, String password, String phone, 
                   String course, String enrollmentNumber, Integer yearOfStudy) {
        this.name = name;
        this.email = email;
        this.password = password;
        this.phone = phone;
        this.course = course;
        this.enrollmentNumber = enrollmentNumber;
        this.yearOfStudy = yearOfStudy;
        this.isActive = true;
    }
    
    // Getters and Setters
    public Long getStudentId() {
        return studentId;
    }
    
    public void setStudentId(Long studentId) {
        this.studentId = studentId;
    }
    
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public String getEmail() {
        return email;
    }
    
    public void setEmail(String email) {
        this.email = email;
    }
    
    public String getPassword() {
        return password;
    }
    
    public void setPassword(String password) {
        this.password = password;
    }
    
    public String getPhone() {
        return phone;
    }
    
    public void setPhone(String phone) {
        this.phone = phone;
    }
    
    public String getCourse() {
        return course;
    }
    
    public void setCourse(String course) {
        this.course = course;
    }
    
    public String getEnrollmentNumber() {
        return enrollmentNumber;
    }
    
    public void setEnrollmentNumber(String enrollmentNumber) {
        this.enrollmentNumber = enrollmentNumber;
    }
    
    public Integer getYearOfStudy() {
        return yearOfStudy;
    }
    
    public void setYearOfStudy(Integer yearOfStudy) {
        this.yearOfStudy = yearOfStudy;
    }
    
    public Boolean getIsActive() {
        return isActive;
    }
    
    public void setIsActive(Boolean isActive) {
        this.isActive = isActive;
    }
    
    public Set<FeeRecord> getFeeRecords() {
        return feeRecords;
    }
    
    public void setFeeRecords(Set<FeeRecord> feeRecords) {
        this.feeRecords = feeRecords;
    }
    
    @Override
    public String toString() {
        return "Student{" +
                "studentId=" + studentId +
                ", name='" + name + '\'' +
                ", email='" + email + '\'' +
                ", course='" + course + '\'' +
                ", enrollmentNumber='" + enrollmentNumber + '\'' +
                ", yearOfStudy=" + yearOfStudy +
                ", isActive=" + isActive +
                '}';
    }
}
