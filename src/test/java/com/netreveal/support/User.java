package com.netreveal.support;

import org.openqa.selenium.WebElement;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

public class User {

    private static String username;
    private static String password;
    private static String confirmPassword;
    private static String firstName;
    private static String lastName;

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
            case "test_cdd_supervisor_AT":
                userGroups.add("CDD Investigation Group");
                userGroups.add("CDD Supervision Group");
                break;
            default:
                break;
        }
        return userGroups;
    }

    /**
     * If user to be created is not supposed to have assigned queues, please add him to the list below.
     */
    public static List<String> getUsersWithoutQueues() {
        List<String> usersWithoutQueuesList = new ArrayList<>();
        usersWithoutQueuesList.add("qatestuser_AT");
        usersWithoutQueuesList.add("test_coe_supervisor_l2_AT");
        usersWithoutQueuesList.add("test_entity_alert_supervisor_AT");
        usersWithoutQueuesList.add("test_cdd_supervisor_AT");
        return usersWithoutQueuesList;
    }

    public static List<String> getQueuesList(String username) {
        List<String> queues = new ArrayList<>();
        switch (username) {
            case "test_coe_analyst_AT":
            case "test_coe_analyst2_AT":
            case "test_coe_analyst3_AT":
            case "test_coe_analyst4_AT":
                queues.add("AXA GC WLM Alert Analyst L1 Spain");
                queues.add("AXA GC WLM Alert Analyst L1 Italy");
                queues.add("AXA GC WLM Alert Analyst L1 Indonesia");
                queues.add("AXA GC WLM Alert Analyst L1 France (excl. CLP)");
                break;
            case "test_coe_investigator_AT":
                queues.add("AXA GC WLM Investigator L2 Spain");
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
                System.out.println("Invalid username or user is not supposed to have assigned queues.");
                break;
        }
        return queues;
    }

    public static String getLogin() {
        return username;
    }

    public static String getPassword() {
        return password;
    }

    public static String getConfirmPassword() {
        return confirmPassword;
    }

    public static String getFirstName() {
        return firstName;
    }

    public static String getLastName() {
        return lastName;
    }

    public static void setUser(Map<String, String> map) {
        for (Map.Entry<String, String> entry : map.entrySet()) {
            switch (entry.getKey()) {
                case "Username":
                    username = entry.getValue();
                    break;
                case "Password":
                    password = entry.getValue();
                    break;
                case "Confirm Password":
                    confirmPassword = entry.getValue();
                    break;
                case "First Name":
                    firstName = entry.getValue();
                    break;
                case "Last Name":
                    lastName = entry.getValue();
                    break;
                default:
                    break;
            }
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
