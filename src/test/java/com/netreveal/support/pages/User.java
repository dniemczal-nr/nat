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

    public static List<String> getGroupsList(String username) {
        List<String> userGroups = new ArrayList<>();
        switch (username) {
            case "qa_admin_at":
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
                userGroups.add("AML Investigator - Nordea Bank DK");
                userGroups.add("AML Investigator - Nordea Bank FI");
                userGroups.add("AML Investigator - Nordea Bank NO");
                userGroups.add("AML Investigator - Nordea Bank SE");
                userGroups.add("AML Investigator Report Group");
                userGroups.add("AML Optimization Group");
                userGroups.add("AML Optimization Group Data Analyst");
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
                userGroups.add("L3 TSS Fraud Investigator DK");
                userGroups.add("L3 TSS Fraud Investigator FI");
                userGroups.add("L3 TSS Fraud Investigator NO");
                userGroups.add("L3 TSS Fraud Investigator SE");
                userGroups.add("L3 TSS Sanction Investigator DK");
                userGroups.add("L3 TSS Sanction Investigator FI");
                userGroups.add("L3 TSS Sanction Investigator NO");
                userGroups.add("L3 TSS Sanction Investigator SE");
                userGroups.add("L3 TSS Supervisor DK");
                userGroups.add("L3 TSS Supervisor FI");
                userGroups.add("L3 TSS Supervisor NO");
                userGroups.add("L3 TSS Supervisor SE");
                userGroups.add("Match Exclusion Administrator");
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
                userGroups.add("WLM Investigator Reports Group");
                userGroups.add("WLM Quality Assurance Group");
                userGroups.add("WLM Report Administrator");
                userGroups.add("WLM Supervisor Group");
                userGroups.add("Wire Alert Investigation");
                userGroups.add("Wire Case Investigation");
                userGroups.add("Wire Loss Recovery");
                userGroups.add("Wire Report Administrator");
                userGroups.add("Wire Report Group");
                userGroups.add("Wire Supervisors");
                break;
            case "qa_match_exclusion_administrator_2":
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
                userGroups.add("AML Optimization Group Data Analyst");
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
                userGroups.add("Match Exclusion Administrator");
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
                userGroups.add("WLM Investigator Reports Group");
                userGroups.add("WLM Quality Assurance Group");
                userGroups.add("WLM Report Administrator");
                userGroups.add("WLM Supervisor Group");
                userGroups.add("Wire Alert Investigation");
                userGroups.add("Wire Case Investigation");
                userGroups.add("Wire Loss Recovery");
                userGroups.add("Wire Report Administrator");
                userGroups.add("Wire Report Group");
                userGroups.add("Wire Supervisors");
                break;
            case "qa_queue_size_l1_supervisor_1_all":
                userGroups.add("L1 TSS Supervisor DK");
                userGroups.add("L1 TSS Supervisor FI");
                userGroups.add("L1 TSS Supervisor NO");
                userGroups.add("L1 TSS Supervisor SE");
                break;
            case "qa_queue_size_l2_supervisor_1_all":
                userGroups.add("L2 TSS Supervisor DK");
                userGroups.add("L2 TSS Supervisor FI");
                userGroups.add("L2 TSS Supervisor NO");
                userGroups.add("L2 TSS Supervisor SE");
                break;
            case "qa_queue_size_l1_investigator_2_all":
            case "qa_4eyesrules_l1_investigator_1":
                userGroups.add("L1 TSS Investigator DK");
                userGroups.add("L1 TSS Investigator FI");
                userGroups.add("L1 TSS Investigator NO");
                userGroups.add("L1 TSS Investigator SE");
                break;
            case "qa_tasks_l2_supervisor_3_no":
            case "qa_notifications_l2_supervisor_3_no":
                userGroups.add("L2 TSS Supervisor NO");
                break;
            case "qa_tasks_l2_investigator_3_no":
            case "qa_notifications_l2_investigator_3_no":
                userGroups.add("L2 TSS Investigator NO");
                break;
            case "qa_tasks_l2_supervisor_3_se":
                userGroups.add("L2 TSS Supervisor SE");
                break;
            case "qa_tasks_l2_investigator_3_se":
                userGroups.add("L2 TSS Investigator SE");
                break;
            case "qa_tasks_l3_supervisor_3_no":
            case "qa_tasks_l3_supervisor_8_no":
            case "qa_notifications_l3_supervisor_3_no":
                userGroups.add("L3 TSS Supervisor NO");
                break;
            case "qa_l3_fraud_investigator_no":
            case "qa_tasks_l3_fraud_investigator_3_no":
            case "qa_notifications_l3_fraud_investigator_3_no":
                userGroups.add("L3 TSS Fraud Investigator NO");
                break;
            case "qa_tasks_l3_supervisor_3_se":
                userGroups.add("L3 TSS Supervisor SE");
                break;
            case "qa_tasks_l3_fraud_investigator_3_se":
            case "qa_l3_fraud_investigator_se":
                userGroups.add("L3 TSS Fraud Investigator SE");
                break;
            case "qa_4eyesrules_l2_investigator_1":
                userGroups.add("L2 TSS Investigator DK");
                userGroups.add("L2 TSS Investigator FI");
                userGroups.add("L2 TSS Investigator NO");
                userGroups.add("L2 TSS Investigator SE");
                break;
            case "qa_4eyesrules_l3_fraud_investigator_1":
                userGroups.add("L3 TSS Fraud Investigator DK");
                userGroups.add("L3 TSS Fraud Investigator FI");
                userGroups.add("L3 TSS Fraud Investigator NO");
                userGroups.add("L3 TSS Fraud Investigator SE");
                break;
            case "qa_4eyesrules_l3_sanction_investigator_1":
                userGroups.add("L3 TSS Sanction Investigator DK");
                userGroups.add("L3 TSS Sanction Investigator FI");
                userGroups.add("L3 TSS Sanction Investigator NO");
                userGroups.add("L3 TSS Sanction Investigator SE");
                break;
            case "qa_l3_sanction_investigator_fi":
                userGroups.add("L3 TSS Sanction Investigator FI");
                break;
            case "qa_l3_sanction_investigator_se":
                userGroups.add("L3 TSS Sanction Investigator SE");
                break;
            case "qa_l3_fraud_investigator_fi":
                userGroups.add("L3 TSS Fraud Investigator FI");
                break;
            case "qa_l3_sanction_investigator_no":
                userGroups.add("L3 TSS Sanction Investigator NO");
                break;
            case "QA_L1_Investigator_DK_group":
                userGroups.add("L1 TSS Investigator DK");
                break;
            case "QA_L1_Trainee_DK_group":
                userGroups.add("L1 TSS Trainee DK");
                break;
            case "QA_L1_Supervisor_DK_group":
                userGroups.add("L1 TSS Supervisor DK");
                break;
            case "QA_L2_Investigator_DK_group":
                userGroups.add("L2 TSS Investigator DK");
                break;
            case "QA_L2_Trainee_DK_group":
                userGroups.add("L2 TSS Trainee DK");
                break;
            case "QA_L2_Supervisor_DK_group":
                userGroups.add("L2 TSS Supervisor DK");
                break;
            case "qa_l3_sanction_investigator_dk":
            case "QA_Sanctions_Response_Unit_Investigator_DK_group":
                userGroups.add("L3 TSS Sanction Investigator DK");
                break;
            case "qa_l3_fraud_investigator_dk":
            case "QA_Fraud_Investigations_Investigator_DK_group":
                userGroups.add("L3 TSS Fraud Investigator DK");
                break;
            case "QA_L3_Sanction_Trainee_DK_group":
                userGroups.add("L3 TSS Sanction Trainee DK");
                break;
            case "QA_L3_Fraud_Trainee_DK_group":
                userGroups.add("L3 TSS Fraud Trainee DK");
                break;
            case "QA_L3_Supervisor_DK_group":
                userGroups.add("L3 TSS Supervisor DK");
                break;
            case "QA_International_Units_Investigator_CN_group":
                userGroups.add("International Units Investigator CN");
                break;
            case "QA_International_Units_Investigator_GB_group":
                userGroups.add("International Units Investigator GB");
                break;
            case "qa_aml_fi":
                userGroups.add("AML Investigator - Nordea Bank FI");
                break;
            case "qa_aml_se":
                userGroups.add("AML Investigator - Nordea Bank SE");
                break;
            case "qa_aml_no":
                userGroups.add("AML Investigator - Nordea Bank NO");
                break;
            case "qa_aml_dk":
                userGroups.add("AML Investigator - Nordea Bank DK");
                break;
            default:
                throw new InvalidArgumentException("Passed user is not supported.");
        }
        return userGroups;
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
