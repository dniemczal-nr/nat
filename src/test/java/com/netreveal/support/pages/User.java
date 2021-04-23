package com.netreveal.support.pages;

import org.openqa.selenium.InvalidArgumentException;
import org.openqa.selenium.WebElement;

import java.util.ArrayList;
import java.util.List;

public class User {

    private String username;
    private String password;
    private String confirmPassword;
    private String firstName;
    private String lastName;
    private String homePage;

    public String getUsername() {
        return username;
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

    public void setUsername(String username) {
        this.username = username;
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

    public static List<String> getGroupsList(String username) {
        List<String> userGroups = new ArrayList<>();
        switch (username) {
            case "admin_AT":
                userGroups.add("BAE TEAM");
                break;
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
                userGroups.add("CoE Alert Analysts");
                break;
            case "test_coe_investigator_AT":
            case "test_coe_investigator2_AT":
                userGroups.add("CoE Alert Investigators");
                break;
            case "test_coe_supervisor_l2_AT":
                userGroups.add("CoE Supervisors L2");
                break;
            case "test_coe_qa_analyst_AT":
                userGroups.add("CoE QA Analysts");
                break;
            case "test_cdd_supervisor_WP_AT":
                userGroups.add("CDD Investigation Group");
                userGroups.add("CDD Supervision Group");
                break;
            case "test_cdd_entity_alert_supervisor_AT":
                userGroups.add("CRR Entity Alert Supervisors");
                break;
            case "test_entity_alert_supervisor_AT":
                userGroups.add("WLM Entity Alert Supervisors");
                break;
            case "test_cdd_investigator_AT":
            case "test_cdd_investigator_cdd_queues_AT":
            case "test_cdd_investigator_odd_queues_AT":
                userGroups.add("CRR Entity Alert Investigator");
                break;
            case "test_cdd_amlo_AT":
                userGroups.add("CCO/AMLO");
                break;
            case "test_aml_alert_analyst_AT":
                userGroups.add("AMM CoE Alert Analysts");
                break;
            case "test_aml_entity_investigator_AT":
                userGroups.add("AMM Entity Investigators");
                break;
            case "test_aml_entity_alert_supervisor_AT":
                userGroups.add("AMM Entity Alert Supervisors");
                break;
            case "test_aml_alert_supervisor_AT":
                userGroups.add("AMM CoE Alert Supervisors");
                break;
            case "test_it_admin_AT":
                userGroups.add("IT Admin Group");
                break;
            case "test_group_compliance_AT":
                userGroups.add("Group Compliance");
                break;
            case "test_entity_qa_analyst_AT":
                userGroups.add("WLM Entity QA Analysts Group");
                break;
            case "test_aml_entity_qa_analyst_AT":
                userGroups.add("AMM Entity QA Analysts Group");
                break;
            case "test_cdd_entity_qa_analyst_AT":
                userGroups.add("CRR Entity QA Analysts Group");
                break;
            case "test_aml_coe_qa_analyst_AT":
                userGroups.add("AMM CoE QA Analyst");
                break;
            default:
                throw new InvalidArgumentException("Passed user is not supported.");
        }
        return userGroups;
    }

    public static List<String> getQueuesList(String username) {
        List<String> queues = new ArrayList<>();
        switch (username) {
            case "test_coe_analyst_AT":
                queues.add("AXA GC WLM Alert Analyst L1 Spain");
                queues.add("AXA GC WLM Alert Analyst L1 Italy");
                queues.add("AXA GC WLM Alert Analyst L1 Indonesia");
                queues.add("AXA GC WLM Alert Analyst L1 France (excl. CLP)");
                queues.add("AXA GC WLM Alert Analyst L1 Switzerland");
                break;
            case "test_coe_analyst2_AT":
                queues.add("AXA GC WLM Alert Analyst L1 Indonesia");
                break;
            case "admin_AT":
            case "test_coe_investigator_AT":
                queues.add("AXA GC WLM Investigator L2 Spain");
                queues.add("AXA GC WLM Investigator L2 Italy");
                queues.add("AXA GC WLM Investigator L2 Indonesia");
                queues.add("AXA GC WLM Investigator L2 France (excl. CLP)");
                queues.add("AXA GC WLM Investigator L2 Switzerland");
                break;
            case "test_coe_investigator2_AT":
                queues.add("AXA GC WLM Investigator L2 Indonesia");
                break;
            case "test_cdd_investigator_AT":
                queues.add("AXA GC CDD Investigators France");
                queues.add("AXA GC CDD Investigators Indonesia");
                queues.add("AXA GC CDD Investigators Italy");
                queues.add("AXA GC CDD Investigators Spain");
                queues.add("AXA GC ODD Investigators France");
                queues.add("AXA GC ODD Investigators Indonesia");
                queues.add("AXA GC ODD Investigators Italy");
                queues.add("AXA GC ODD Investigators Spain");
                queues.add("AXA GC ODD Investigators Switzerland");
                break;
            case "test_cdd_investigator_odd_queues_AT":
                queues.add("AXA GC ODD Investigators France");
                queues.add("AXA GC ODD Investigators Indonesia");
                queues.add("AXA GC ODD Investigators Italy");
                queues.add("AXA GC ODD Investigators Spain");
                queues.add("AXA GC ODD Investigators Switzerland");
                break;
            case "test_cdd_investigator_cdd_queues_AT":
                queues.add("AXA GC CDD Investigators France");
                queues.add("AXA GC CDD Investigators Indonesia");
                queues.add("AXA GC CDD Investigators Italy");
                queues.add("AXA GC CDD Investigators Spain");
                queues.add("AXA GC CDD Investigators Switzerland");
                break;
            case "test_aml_alert_analyst_AT":
                queues.add("AXA GC  CoE AMM Alert Analyst AXA Group");
                queues.add("AXA GC  CoE AMM Alert Analyst Spain");
                queues.add("AXA GC  CoE AMM Alert Analyst Italy");
                queues.add("AXA GC  CoE AMM Alert Analyst Indonesia");
                queues.add("AXA GC  CoE AMM Alert Analyst France");
                queues.add("AXA GC  CoE AMM Alert Analyst Switzerland");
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

    public String getHomePage() {
        return homePage;
    }

    public void setHomePage(String homePage) {
        this.homePage = homePage;
    }
}
