package com.netreveal.support;

import org.openqa.selenium.InvalidArgumentException;
import org.openqa.selenium.WebElement;

import java.util.ArrayList;
import java.util.List;

public class User {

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
                throw new InvalidArgumentException("Passed user is not supported.");
        }
        return userGroups;
    }

    /**
     * If user to be created is not supposed to have assigned queues, please add him to the list below.
     */
    public static List<String> getUsersWithoutQueues() {
        List<String> usersWithoutQueuesList = new ArrayList<>();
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
                queues.add("AXA GC WLM Investigator L2 Italy");
                queues.add("AXA GC WLM Investigator L2 Indonesia");
                queues.add("AXA GC WLM Investigator L2 France (excl. CLP)");
                break;
            default:
                System.out.println("Invalid username or user is not supposed to have assigned queues.");
                break;
        }
        return queues;
    }

    public void fillTextField(WebElement field, String text) {
        if (!text.isEmpty()) {
            field.clear();
            field.click();
            field.sendKeys(text);
        }
    }
}
