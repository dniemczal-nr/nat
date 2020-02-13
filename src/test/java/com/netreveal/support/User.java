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

    public static List<String> getGroupsList(String username) {
        List<String> userGroups = new ArrayList<>();
        switch (username) {
            case "qatestuser_AT":
                userGroups.add("AML Investigator Report Group");
                userGroups.add("AML SA Scenario Manager Groups");
                userGroups.add("AML Supervisor Report Group");
                userGroups.add("CDD Administration Group");
                userGroups.add("CDD Investigation Group");
                userGroups.add("CDD Supervision Group");
                userGroups.add("WLM Investigator Reports Group");
                userGroups.add("WLM Supervisor Reports Group");
                break;
            case "test_coe_analyst_AT":
            case "test_coe_analyst2_AT":
            case "test_coe_analyst3_AT":
            case "test_coe_analyst4_AT":
                userGroups.add("CoE Alert Analysts");
                break;
            case "test_coe_investigator_AT":
                userGroups.add("CoE Alert Investigators");
                break;
            case "test_coe_supervisor_l2_AT":
                userGroups.add("CoE Supervisors L2");
                break;
            case "test_entity_alert_supervisor_AT":
                userGroups.add("Entity Alert Supervisor Group");
                break;
            default:
                break;
        }
        return userGroups;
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

    public static List<String> getQueuesList(String username) {
        List<String> queues = new ArrayList<>();
        switch (username) {
            case "test_coe_analyst_AT":
                queues.add("AXA GC WLM Sanctions Alert Analyst L1 Spain");
                queues.add("AXA GC WLM Sanctions Alert Analyst L1 Italy");
                queues.add("AXA GC WLM Sanctions Alert Analyst L1 AXA France (excl. CLP)");
                queues.add("AXA GC WLM PEP Alert Analyst L1 Spain");
                queues.add("AXA GC WLM PEP Alert Analyst L1 Italy");
                queues.add("AXA GC WLM PEP Alert Analyst L1 AXA France (excl. CLP)");
                queues.add("AXA GC WLM Other Alert Analyst L1 Spain");
                queues.add("AXA GC WLM Other Alert Analyst L1 Italy");
                queues.add("AXA GC WLM Other Alert Analyst L1 AXA France (excl. CLP)");
                break;
            case "test_coe_analyst2_AT":
                queues.add("AXA GC WLM Sanctions Alert Analyst L1 Spain");
                queues.add("AXA GC WLM Sanctions Alert Analyst L1 Italy");
                queues.add("AXA GC WLM Sanctions Alert Analyst L1 AXA France (excl. CLP)");
                break;
            case "test_coe_analyst3_AT":
                queues.add("AXA GC WLM PEP Alert Analyst L1 Spain");
                queues.add("AXA GC WLM PEP Alert Analyst L1 Italy");
                queues.add("AXA GC WLM PEP Alert Analyst L1 AXA France (excl. CLP)");
                break;
            case "test_coe_analyst4_AT":
                queues.add("AXA GC WLM Other Alert Analyst L1 Spain");
                queues.add("AXA GC WLM Other Alert Analyst L1 Italy");
                queues.add("AXA GC WLM Other Alert Analyst L1 AXA France (excl. CLP)");
                break;
            case "test_coe_investigator_AT":
                queues.add("AXA GC WLM Sanctions Investigator L2 Spain");
                queues.add("AXA GC WLM Sanctions Investigator L2 Italy");
                queues.add("AXA GC WLM Sanctions Investigator L2 AXA France (excl. CLP)");
                queues.add("AXA GC WLM PEP Investigator L2 Spain");
                queues.add("AXA GC WLM PEP Investigator L2 Italy");
                queues.add("AXA GC WLM PEP Investigator L2 AXA France (excl. CLP)");
                queues.add("AXA GC WLM Other Investigator L2 Spain");
                queues.add("AXA GC WLM Other Investigator L2 Italy");
                queues.add("AXA GC WLM Other Investigator L2 AXA France (excl. CLP)");
                break;
            default:
                System.out.println("Invalid username.");
                break;
        }
        return queues;
    }

    public static List<String> getExpectedPriorities(String username) {
        List<String> priorities = new ArrayList<>();
        switch (username) {
            case "test_coe_analyst_AT":
            case "test_coe_investigator_AT":
                priorities.add("1");
                priorities.add("1");
                priorities.add("1");
                priorities.add("2");
                priorities.add("2");
                priorities.add("2");
                priorities.add("3");
                priorities.add("3");
                priorities.add("3");
                break;
            case "test_coe_analyst2_AT":
                priorities.add("1");
                priorities.add("1");
                priorities.add("1");
                break;
            case "test_coe_analyst3_AT":
                priorities.add("2");
                priorities.add("2");
                priorities.add("2");
                break;
            case "test_coe_analyst4_AT":
                priorities.add("3");
                priorities.add("3");
                priorities.add("3");
                break;
            default:
                System.out.println("Invalid username.");
                break;
        }
        return priorities;
    }

    public static String getCredentials(String username) {
        String credentials = "";
        switch (username) {
            case "qatestuser_AT":
                credentials = "Qa Testuser_AT";
                break;
            case "test_coe_analyst_AT":
                credentials = "Coe Analyst_AT";
                break;
            case "test_coe_analyst2_AT":
                credentials = "Coe Analyst2_AT";
                break;
            case "test_coe_analyst3_AT":
                credentials = "Coe Analyst3_AT";
                break;
            case "test_coe_analyst4_AT":
                credentials = "Coe Analyst4_AT";
                break;
            case "test_coe_investigator_AT":
                credentials = "Coe Investigator_AT";
                break;
            case "test_coe_supervisor_l2_AT":
                credentials = "Coe Supervisor_l2_AT";
                break;
            case "test_entity_alert_supervisor_AT":
                credentials = "Entity Alert Supervisor_AT";
                break;
            default:
                System.out.println("Invalid username.");
                break;
        }
        return credentials;
    }
}
