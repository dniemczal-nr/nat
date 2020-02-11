package com.netreveal.support;

import org.openqa.selenium.WebElement;

import java.util.ArrayList;
import java.util.List;

public class User {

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

    void setValues(String field, String value) {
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

    public static List<String> queuesList(String userName) {
        List<String> queues = new ArrayList<>();
        switch (userName) {
            case "test_coe_analystX8":
                queues.add("AXA GC WLM Sanctions Alert Analyst L1 Spain");
                queues.add("AXA GC WLM Sanctions Alert Analyst L1 Italy");
                queues.add("AXA GC WLM Sanctions Alert Analyst L1 AXA France (excl. CLP)");
                queues.add("AXA GC WLM PEP Alert Analyst L1 Spain");
                queues.add("AXA GC WLM PEP Alert Analyst L1 Italy");
                queues.add("AXA GC WLM PEP Alert Analyst L1 AXA France (excl. CLP)");
                queues.add("AXA GC WLM Other Alert Analyst L1 Spain");
                queues.add("AXA GC WLM Other Alert Analyst L1 Italy");
                queues.add("AXA GC WLM Other Alert Analyst L1 AXA France (excl. CLP)");
        }
        return queues;
    }
}
