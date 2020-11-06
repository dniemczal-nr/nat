package com.netreveal.support.pages;

import org.openqa.selenium.InvalidArgumentException;
import org.openqa.selenium.WebElement;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;

public class User {

    private String login;
    private String password;
    private String confirmPassword;
    private String firstName;
    private String lastName;
    private String homePage;
    private String timeZone;

    public String getLogin() {
        return login;
    }

    public String getPassword() {
        return password;
    }

    public String getConfirmPassword() {
        return confirmPassword;
    }

    public String getFirstName() {
        return firstName;
    }

    public String getLastName() {
        return lastName;
    }

    public String getUsername() {
        return login;
    }

    public String getHomePage() {
        return homePage;
    }

    public String getTimeZone() {
        return timeZone;
    }

    public void setTimeZone(String timeZone) {
        this.timeZone = timeZone;
    }

    public void setUsername(String username) {
        this.login = username;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public void setConfirmPassword(String confirmPassword) {
        this.confirmPassword = confirmPassword;
    }

    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }

    public void setLastName(String lastName) {
        this.lastName = lastName;
    }

    public void setHomePage(String homePage) {
        this.homePage = homePage;
    }

    public void setValues(String field, String value) {
        switch (field) {
            case "Login":
                login = value;
                break;
            case "Password":
                password = value;
                break;
            case "Confirm Password":
                confirmPassword = value;
                break;
            case "First Name":
                firstName = value;
                break;
            case "Last Name":
                lastName = value;
                break;
            case "Home Page":
                homePage = value;
                break;
            case "Time Zone":
                timeZone = value;
                break;
            default:
                break;
        }
    }

    public void setValuesWithUniqueLogin(String field, String value) {
        switch (field) {
            case "Login":
                login = value + new Date().getTime();
                break;
            case "Password":
                password = value;
                break;
            case "Confirm Password":
                confirmPassword = value;
                break;
            case "First Name":
                firstName = value;
                break;
            case "Last Name":
                lastName = value;
                break;
            case "Home Page":
                homePage = value;
                break;
            default:
                break;
        }
    }

    public void fillTextField(WebElement field, String text) {
        if (!text.isEmpty()) {
            field.clear();
            field.click();
            field.sendKeys(text);
        }
    }

    public static List<String> getQueuesList(String username) {
        List<String> queues = new ArrayList<>();
        switch (username) {
            case "qa_admin_at":
                queues.add("High-Risk AML Alerts");
                queues.add("TF Real time Supervisor Queue");
                break;
            default:
                System.out.println("Invalid username or user is not supposed to have assigned queues.");
                break;
        }
        return queues;
    }
}
