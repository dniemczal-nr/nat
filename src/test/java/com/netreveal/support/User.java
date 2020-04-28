package com.netreveal.support;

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
                userGroups.add("AAM Account Investigation");
                userGroups.add("AAM Application Investigation");
                userGroups.add("AAM Case Investigation");
                userGroups.add("AAM Report Administrator");
                userGroups.add("AAM Report Group");
                userGroups.add("AAM Scenario Manager Group");
                userGroups.add("AAM Supervisors");
                userGroups.add("ACH Alert Investigation");
                userGroups.add("ACH Case Investigation");
                userGroups.add("ACH Loss Recovery");
                userGroups.add("ACH Report Administrator");
                userGroups.add("ACH Report Group");
                userGroups.add("ACH Supervisors");
                userGroups.add("AML Investigation Group");
                userGroups.add("AML Investigator Report Group");
                userGroups.add("AML Optimization Group");
                userGroups.add("AML Optimization Supervisor Group");
                userGroups.add("AML Quality Assurance Group");
                userGroups.add("AML Report Administrator Group");
                userGroups.add("AML SA Investigation Group");
                userGroups.add("AML SA Scenario Manager Groups");
                userGroups.add("AML SA Supervisors Group");
                userGroups.add("AML Supervisor Report Group");
                userGroups.add("AML Supervisors Group");
                userGroups.add("Approver");
                userGroups.add("CB Investigation Group");
                userGroups.add("CB Scenario Manager Group");
                userGroups.add("CB Supervisors Group");
                userGroups.add("CDD Administration Group");
                userGroups.add("CDD Investigation Group");
                userGroups.add("CDD Supervision Group");
                userGroups.add("CDDWLM Group");
                userGroups.add("CF Alert Investigation");
                userGroups.add("CF Case Investigation");
                userGroups.add("CF Loss Recovery");
                userGroups.add("CF Report Group");
                userGroups.add("CF Supervisors");
                userGroups.add("CS External Issue Alert Investigation");
                userGroups.add("CS External Issue Case Investigation");
                userGroups.add("CS Internal Issue Alert Investigation");
                userGroups.add("CS Internal Issue Case Investigation");
                userGroups.add("CS Loss Recovery");
                userGroups.add("CS Supervisor");
                userGroups.add("CTR Alert Investigation");
                userGroups.add("CTR Auditor Group");
                userGroups.add("CTR E-Filer Group");
                userGroups.add("CTR Report Administrator");
                userGroups.add("CTR Report Group");
                userGroups.add("CTR Scenario Manager Group");
                userGroups.add("CTR Supervisor");
                userGroups.add("Check Alert Investigation");
                userGroups.add("Check Case Investigation");
                userGroups.add("Check Loss Recovery");
                userGroups.add("Check Report Administrator");
                userGroups.add("Check Report Group");
                userGroups.add("Check Supervisor");
                userGroups.add("Configuration group");
                userGroups.add("Credit Debit");
                userGroups.add("DOEP Case Investigation");
                userGroups.add("Debit Card Fraud Alert Investigation Group");
                userGroups.add("Debit Card Fraud Case Investigation Group");
                userGroups.add("Debit Card Fraud Loss Recovery");
                userGroups.add("Debit Card Fraud Report Group");
                userGroups.add("Debit Card Fraud Supervisor Group");
                userGroups.add("Debit Card Supervisor Group");
                userGroups.add("Deposit Alert Investigation");
                userGroups.add("Deposit Case Investigation");
                userGroups.add("Deposit Loss Recovery");
                userGroups.add("Deposit Report Administrator");
                userGroups.add("Deposit Report Group");
                userGroups.add("Deposit Supervisors");
                userGroups.add("EIM Administration group");
                userGroups.add("Electronic Transfer Alert Investigation");
                userGroups.add("Electronic Transfer Case Investigation");
                userGroups.add("Electronic Transfer Loss Recovery");
                userGroups.add("Electronic Transfer Report Administrator");
                userGroups.add("Electronic Transfer Report Group");
                userGroups.add("Electronic Transfer Supervisors");
                userGroups.add("FinCEN SAR Administration");
                userGroups.add("FinCEN SAR Approvers");
                userGroups.add("FinCEN SAR E-Filing");
                userGroups.add("FinCEN SAR Investigation");
                userGroups.add("FinCEN SAR Reviewers");
                userGroups.add("Fraud Alert Investigation Group");
                userGroups.add("Fraud Case Investigation Group");
                userGroups.add("Fraud Report Group");
                userGroups.add("Fraud Supervisor Group");
                userGroups.add("Internal Fraud Alert Investigation");
                userGroups.add("Internal Fraud Case Investigation");
                userGroups.add("Internal Fraud Loss Recovery");
                userGroups.add("Internal Fraud Report Group");
                userGroups.add("Internal Fraud Supervisors");
                userGroups.add("Online Alert Investigation");
                userGroups.add("Online Case Investigation");
                userGroups.add("Online Loss Recovery");
                userGroups.add("Online Report Administrator");
                userGroups.add("Online Report Group");
                userGroups.add("Online Supervisors");
                userGroups.add("PF Alert Investigation");
                userGroups.add("PF Case Investigation");
                userGroups.add("PF Loss Recovery");
                userGroups.add("PF Report Administrator");
                userGroups.add("PF Report Group");
                userGroups.add("PF Scenario Manager Group");
                userGroups.add("PF Supervisors");
                userGroups.add("Requester");
                userGroups.add("Supervisor test");
                userGroups.add("System Administration Group");
                userGroups.add("WLM Administration Group");
                userGroups.add("WLM Investigation Group");
                userGroups.add("WLM Quality Assurance Group");
                userGroups.add("WLM Supervisor Group");
                userGroups.add("Wire Alert Investigation");
                userGroups.add("Wire Case Investigation");
                userGroups.add("Wire Loss Recovery");
                userGroups.add("Wire Report Administrator");
                userGroups.add("Wire Report Group");
                userGroups.add("Wire Supervisors");
                userGroups.add("WLM Investigator Reports Group");
                userGroups.add("WLM Supervisor Reports Group");
                userGroups.add("CoE Alert Investigators");
                userGroups.add("Entity Alert Supervisor Group");
                userGroups.add("CDD Investigation Group");
                userGroups.add("CDD Supervision Group");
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
            case "test_cdd_supervisor_AT":
                userGroups.add("Entity Alert Supervisor Group");
                break;
            case "test_cdd_investigator_AT":
            case "test_cdd_investigator_cdd_queues_AT":
            case "test_cdd_investigator_odd_queues_AT":
                userGroups.add("CRR Entity Alert Investigator");
                break;
            case "test_cdd_amlo_AT":
                userGroups.add("CCO/AMLO");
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
                break;
            case "test_cdd_investigator_odd_queues_AT":
                queues.add("AXA GC ODD Investigators France");
                queues.add("AXA GC ODD Investigators Indonesia");
                queues.add("AXA GC ODD Investigators Italy");
                queues.add("AXA GC ODD Investigators Spain");
                break;
            case "test_cdd_investigator_cdd_queues_AT":
                queues.add("AXA GC CDD Investigators France");
                queues.add("AXA GC CDD Investigators Indonesia");
                queues.add("AXA GC CDD Investigators Italy");
                queues.add("AXA GC CDD Investigators Spain");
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
