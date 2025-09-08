package com.example.nguyenvietmanh_tuan03;

import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(name = "StudentServlet", urlPatterns = "/student")
public class StudentServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        String firstName = req.getParameter("firstName");
        String lastName = req.getParameter("lastName");
        String dateStr = req.getParameter("dateOfBirth");
        Date dateOfBirth = null;
        if (dateStr != null && !dateStr.isEmpty()) {
            try {
                dateOfBirth = new SimpleDateFormat("yyyy-MM-dd").parse(dateStr);
            } catch (ParseException e) {
                throw new ServletException("Invalid date format for dateOfBirth", e);
            }
        }
        String email = req.getParameter("email");
        String mobile = req.getParameter("mobile");
        String genderStr = req.getParameter("gender");
        Boolean gender = genderStr != null ? Boolean.valueOf(genderStr) : null;
        String address = req.getParameter("address");
        String city = req.getParameter("city");
        String pin = req.getParameter("pin");
        String state = req.getParameter("state");
        String country = req.getParameter("country");
        String[] hobbies = req.getParameterValues("hobbies");

        String board10 = req.getParameter("board10");
        String percentage10 = req.getParameter("percentage10");
        String yop10 = req.getParameter("yop10");

        String board12 = req.getParameter("board12");
        String percentage12 = req.getParameter("percentage12");
        String yop12 = req.getParameter("yop12");

        String course = req.getParameter("course");

        Student student = new Student(
                firstName, lastName, dateOfBirth, email, mobile, gender,
                address, city, pin, state, country, hobbies,
                board10, percentage10, yop10,
                board12, percentage12, yop12,
                course
        );

        req.setAttribute("student", student);
        req.getRequestDispatcher("student-result.jsp").forward(req, resp);
    }
}
