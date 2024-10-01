package com.netreveal.support.pages;

import org.openqa.selenium.WebElement;

import java.util.Date;

public class User {

    private String login;
    private String password;
    private String confirmPassword;
    private String firstName;
    private String lastName;
    private String userDbId;

    public User() {
    }

    public User(String login, String firstName, String lastName,
            String userDbId) {
        this.login = login;
        this.firstName = firstName;
        this.lastName = lastName;
        this.userDbId = userDbId;
    }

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

    public String getUserDbId() {
        return userDbId;
    }

    public void setValues(String field, String value) {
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
            default:
                break;
        }
    }

    public String getUserFullName() {
        return  this.getFirstName().concat(" ").concat(this.getLastName());
    }

    public void fillTextField(WebElement field, String text) {
        if (!text.isEmpty()) {
            field.clear();
            field.click();
            field.sendKeys(text);
        }
    }
}
