package com.netreveal.support.pages;

import org.openqa.selenium.WebElement;

public class User {

    private String login;
    private String password;
    private String confirmPassword;
    private String firstName;
    private String lastName;
    private String homePage;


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

    public String getHomePage() {
        return homePage;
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
}
