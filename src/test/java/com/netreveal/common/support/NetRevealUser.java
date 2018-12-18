package com.netreveal.common.support;

import org.openqa.selenium.WebElement;

import java.util.Date;

public class NetRevealUser {

    private String login;
    private String password;
    private String confirmPassword;
    private String firstName;
    private String lastName;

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

    public void fillTextField(WebElement field, String text) {
        if (!text.isEmpty()) {
            field.clear();
            field.click();
            field.sendKeys(text);
        }
    }
}
