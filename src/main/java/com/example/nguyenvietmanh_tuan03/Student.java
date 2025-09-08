package com.example.nguyenvietmanh_tuan03;

import java.io.Serializable;
import java.util.Arrays;
import java.util.Date;

public class Student implements Serializable {
    private String firstName;
    private String lastName;
    private Date dateOfBirth;
    private String email;
    private String mobile;
    private Boolean gender; // true = Male, false = Female
    private String address;
    private String city;
    private String pin;
    private String state;
    private String country;
    private String[] hobbies;
    private String board10;
    private String percentage10;
    private String yop10;
    private String board12;
    private String percentage12;
    private String yop12;
    private String course;

    public Student() {
    }

    public Student(String firstName, String lastName, Date dateOfBirth, String email, String mobile, Boolean gender,
                   String address, String city, String pin, String state, String country, String[] hobbies,
                   String board10, String percentage10, String yop10,
                   String board12, String percentage12, String yop12,
                   String course) {
        this.firstName = firstName;
        this.lastName = lastName;
        this.dateOfBirth = dateOfBirth;
        this.email = email;
        this.mobile = mobile;
        this.gender = gender;
        this.address = address;
        this.city = city;
        this.pin = pin;
        this.state = state;
        this.country = country;
        this.hobbies = hobbies;
        this.board10 = board10;
        this.percentage10 = percentage10;
        this.yop10 = yop10;
        this.board12 = board12;
        this.percentage12 = percentage12;
        this.yop12 = yop12;
        this.course = course;
    }

    public String getFirstName() { return firstName; }
    public void setFirstName(String firstName) { this.firstName = firstName; }

    public String getLastName() { return lastName; }
    public void setLastName(String lastName) { this.lastName = lastName; }

    public Date getDateOfBirth() { return dateOfBirth; }
    public void setDateOfBirth(Date dateOfBirth) { this.dateOfBirth = dateOfBirth; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getMobile() { return mobile; }
    public void setMobile(String mobile) { this.mobile = mobile; }

    public Boolean getGender() { return gender; }
    public void setGender(Boolean gender) { this.gender = gender; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }

    public String getPin() { return pin; }
    public void setPin(String pin) { this.pin = pin; }

    public String getState() { return state; }
    public void setState(String state) { this.state = state; }

    public String getCountry() { return country; }
    public void setCountry(String country) { this.country = country; }

    public String[] getHobbies() { return hobbies; }
    public void setHobbies(String[] hobbies) { this.hobbies = hobbies; }

    public String getBoard10() { return board10; }
    public void setBoard10(String board10) { this.board10 = board10; }

    public String getPercentage10() { return percentage10; }
    public void setPercentage10(String percentage10) { this.percentage10 = percentage10; }

    public String getYop10() { return yop10; }
    public void setYop10(String yop10) { this.yop10 = yop10; }

    public String getBoard12() { return board12; }
    public void setBoard12(String board12) { this.board12 = board12; }

    public String getPercentage12() { return percentage12; }
    public void setPercentage12(String percentage12) { this.percentage12 = percentage12; }

    public String getYop12() { return yop12; }
    public void setYop12(String yop12) { this.yop12 = yop12; }

    public String getCourse() { return course; }
    public void setCourse(String course) { this.course = course; }

    @Override
    public String toString() {
        return "Student{" +
                "firstName='" + firstName + '\'' +
                ", lastName='" + lastName + '\'' +
                ", dateOfBirth=" + dateOfBirth +
                ", email='" + email + '\'' +
                ", mobile='" + mobile + '\'' +
                ", gender=" + gender +
                ", address='" + address + '\'' +
                ", city='" + city + '\'' +
                ", pin='" + pin + '\'' +
                ", state='" + state + '\'' +
                ", country='" + country + '\'' +
                ", hobbies=" + Arrays.toString(hobbies) +
                ", board10='" + board10 + '\'' +
                ", percentage10='" + percentage10 + '\'' +
                ", yop10='" + yop10 + '\'' +
                ", board12='" + board12 + '\'' +
                ", percentage12='" + percentage12 + '\'' +
                ", yop12='" + yop12 + '\'' +
                ", course='" + course + '\'' +
                '}';
    }
}
