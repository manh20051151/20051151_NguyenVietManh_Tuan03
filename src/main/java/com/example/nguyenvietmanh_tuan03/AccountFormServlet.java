package com.example.nguyenvietmanh_tuan03;

import java.io.IOException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

import javax.sql.DataSource;

import jakarta.annotation.Resource;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/registerform")
public class AccountFormServlet extends HttpServlet {
    private  AccountUtil accountUtil;
    @Resource(name = "jdbc/bai02")
    private DataSource dataSource;

    public void init(){
        accountUtil = new AccountUtil(dataSource);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
        Date date = null;
        String firstName = req.getParameter("firstName");
        String lastName = req.getParameter("lastName");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        try {
            date = dateFormat.parse(req.getParameter("dateOfBirth"));
        } catch (ParseException e) {
            throw new RuntimeException(e);
        }
        boolean gender = Boolean.parseBoolean(req.getParameter("gender"));
        Account account = new Account(firstName,lastName,email,password,date,gender);
        accountUtil.addAccount(account);
        List<Account> accounts = accountUtil.getAccounts();
        req.setAttribute("ACCOUNTS",accounts);
        req.getRequestDispatcher("account-list.jsp").forward(req,resp);
    }
}
