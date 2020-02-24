package com.netreveal.support;

import com.netreveal.pages.other.subjects.SubjectSearch;

import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.List;
import java.util.Map;

public class SimpleSupport {

    private User user;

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

    public static String getXpathForListOfElementInElement(String webElementId) {
        return ".//table//div[@id='" + webElementId + "']//tbody/tr[not(contains(@id,'HeaderRow'))]"
                + "[not(contains(@id,'Limiter'))] | .//table[@id='" + webElementId
                + "']//tbody/tr[not(contains(@id,'HeaderRow'))][not(contains(@id,'Limiter'))]";
    }

    private AllAlerts allAlerts;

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

    private CreateAlert createAlert;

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

    //update case
    private UpdateCase updateCase;

    public UpdateCase getUpdateCase() {
        return updateCase;
    }

    public void setUpdateCaseList(List<Map<String, String>> list) {
        updateCase = new UpdateCase();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            updateCase.setValues(field, value);
        }
    }

    private FraudCriteria fraudCriteria = new FraudCriteria();

    public FraudCriteria getFraudCriteria()
    {
        return  this.fraudCriteria;
    }

    public void setFraudCriteria(List<Map<String, String>> list) {
        this.fraudCriteria = new FraudCriteria();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            fraudCriteria.setValues(field, value);
        }
    }

    public Date dateYesterday() {
        Calendar calendar = Calendar.getInstance();
        calendar.add(Calendar.DATE,-1);
        return calendar.getTime();
    }

    public String getDateString(Date date) {
        DateFormat dateFormat = new SimpleDateFormat("dd/MM/yyyy");
        return dateFormat.format(date);
    }

    private AttachFile attachFile;

    public AttachFile getAttachFile() {
        return attachFile;
    }

    public void setAttachFile(List<Map<String, String>> list) {
        attachFile = new AttachFile();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            attachFile.setValues(field, value);
        }
    }

    private MyCases myCases;

    public MyCases getMyCases() {
        return myCases;
    }

    public void setMyCasesList(List<Map<String, String>> list) {
        myCases = new MyCases();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            myCases.setValues(field, value);
        }
    }

    private MyAlerts myAlerts;

    public MyAlerts getMyAlerts() {
        return myAlerts;
    }

    public void setMyAlertsList(List<Map<String, String>> list) {
        myAlerts = new MyAlerts();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            myAlerts.setValues(field, value);
        }
    }

    private CreateCase createCase;

    public CreateCase getCreateCase() {
        return createCase;
    }

    public void setCreateCaseList(List<Map<String, String>> list) {
        createCase = new CreateCase();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            createCase.setValues(field, value);
        }
    }

    private AllCases allCases;

    public AllCases getAllCases() {
        return allCases;
    }

    public void setAllCasesSearch(List<Map<String, String>> list) {
        allCases = new AllCases();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            allCases.setValues(field, value);
        }
    }

    private AlertDetails alertDetails;

    public AlertDetails getAlertDetails() {
        return alertDetails;
    }

    public void setAlertDetails(String type, String value) {
        alertDetails = new AlertDetails();
        alertDetails.setValues(type, value);
    }

    //W
    private SubjectsData subjectsData;

    public SubjectsData getSubjectsData() {
        return subjectsData;
    }

    public void setAllSubjectsData(List<Map<String, String>> list) {
        subjectsData = new SubjectsData();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            subjectsData.setValues(field, value);
        }
    }

    private SubjectSearch subjectSearch;

    public SubjectSearch getSubjectSearch() {
        return subjectSearch;
    }

    public void setSubjectSearch(List<Map<String, String>> list) {
        subjectsData = new SubjectsData();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            subjectsData.setValues(field, value);
        }
    }

    public static String fixStingVariable(String variable) {
        String newString = variable.replaceAll("/[^0-9a-zA-Z]+/g","");
        return newString;
    }
}
