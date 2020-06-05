package com.netreveal.support;

import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.List;
import java.util.Map;

import static com.util.Config.*;

public class SimpleSupport {

    private User user;
    private AllAlerts allAlerts;
    private AllCases allCases;
    private CreateMinorGroup createMinorGroup;
    private AllMinorGroups allMinorGroups;
    private BatchProcessing batchProcessing;
    private CreateAlert createAlert;
    private CreateCase createCase;
    private EimSearchAlerts eimSearchAlerts;
    private EimSearchCases eimSearchCases;
    private UserRole userRole;
    private UserGroup userGroup;
    private StandardListRow standardListRow;

    public static String setUploadDir(String dir) {
        switch (dir) {
            case "SMBD acquisition folder":
                return getNordeaSmbdAcquisitionFolder();
            case "SMBD bin directory":
                return getNordeaSmbdBinDirectory();
            case "SWIFT":
                return getNordeaQaBatchSwiftMessagesDirectory();
            case "SEPA":
                return getNordeaQaBatchSepaMessagesDirectory();
            default:
                throw new IllegalArgumentException();
        }
    }

    public User getUser() {
        return user;
    }

    public void setUser(List<Map<String, String>> list) {
        user = new User();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            user.setValues(field, value);
        }
    }

    public AllAlerts getAllAlerts() {
        return allAlerts;
    }

    public void setAllAlerts(List<Map<String, String>> list) {
        allAlerts = new AllAlerts();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            allAlerts.setValues(field, value);
        }
    }

    public AllCases getAllCases() {
        return allCases;
    }

    public void setAllCases(List<Map<String, String>> list) {
        allCases = new AllCases();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            allCases.setValues(field, value);
        }
    }

    public BatchProcessing getBatchProcessing() {
        return batchProcessing;
    }

    public void setBatchProcessing(List<Map<String, String>> list) {
        batchProcessing = new BatchProcessing();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            batchProcessing.setValues(field, value);
        }
    }

    public CreateMinorGroup getCreateMinorGroup() {
        return createMinorGroup;
    }

    public void setCreateMinorGroup(List<Map<String, String>> list) {
        createMinorGroup = new CreateMinorGroup();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            createMinorGroup.setValues(field, value);
        }
    }

    public AllMinorGroups getAllMinorGroups() {
        return allMinorGroups;
    }

    public void setAllMinorGroups(List<Map<String, String>> list) {
        allMinorGroups = new AllMinorGroups();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            allMinorGroups.setValues(field, value);
        }
    }

    public CreateAlert getCreateAlert() {
        return createAlert;
    }

    public void setCreateAlert(List<Map<String, String>> list) {
        createAlert = new CreateAlert();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            createAlert.setValues(field, value);
        }
    }

    public CreateCase getCreateCase() {
        return createCase;
    }

    public void setCreateCase(List<Map<String, String>> list) {
        createCase = new CreateCase();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            createCase.setValues(field, value);
        }
    }

    public EimSearchAlerts getEimSearchAlerts() {
        return eimSearchAlerts;
    }

    public void setEimSearchAlerts(List<Map<String, String>> list) {
        eimSearchAlerts = new EimSearchAlerts();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            eimSearchAlerts.setValues(field, value);
        }
    }

    public EimSearchCases getEimSearchCases() {
        return eimSearchCases;
    }

    public void setEimSearchCases(List<Map<String, String>> list) {
        eimSearchCases = new EimSearchCases();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            eimSearchCases.setValues(field, value);
        }
    }

    public UserRole getUserRole() {
        return userRole;
    }

    public void setUserRole(List<Map<String, String>> list) {
        userRole = new UserRole();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            userRole.setValues(field, value);
        }
    }

    public UserGroup getUserGroup() {
        return userGroup;
    }

    public void setUserGroup(List<Map<String, String>> list) {
        userGroup = new UserGroup();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            userGroup.setValues(field, value);
        }
    }

    public StandardListRow getStandardListRow() {
        return standardListRow;
    }

    public void setStandardListRow(List<Map<String, String>> list) {
        standardListRow = new StandardListRow();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            standardListRow.setValues(field, value);
        }
    }

    public MatchExclusionRule getMatchExclusionRule() {
        return matchExclusionRule;
    }

    public void setMatchExclusionRule(List<Map<String, String>> list) {
        matchExclusionRule = new MatchExclusionRule();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            matchExclusionRule.setValues(field, value);
        }
    }

    public MatchExclusionRuleSet getMatchExclusionRuleSet() {
        return matchExclusionRuleSet;
    }

    public void setMatchExclusionRuleSet(List<Map<String, String>> list) {
        matchExclusionRuleSet = new MatchExclusionRuleSet();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            matchExclusionRuleSet.setValues(field, value);
        }
    }

    public Date dateYesterday() {
        Calendar calendar = Calendar.getInstance();
        calendar.add(Calendar.DATE, -1);
        return calendar.getTime();
    }

    public Date dateToday() {
        Calendar calendar = Calendar.getInstance();
        calendar.add(Calendar.DATE, 0);
        return calendar.getTime();
    }

    public String getDateString(Date date) {
        DateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy");
        return dateFormat.format(date);
    }

    public Date getCurrentTimeStamp() {
        return new java.sql.Timestamp(dateToday().getTime());
    }

    public void sleep(long sleepTimeMillis) {
        long timeout = System.currentTimeMillis() + sleepTimeMillis;
        while (true) {
            if (System.currentTimeMillis() >= timeout) {
                break;
            }
        }
    }
}