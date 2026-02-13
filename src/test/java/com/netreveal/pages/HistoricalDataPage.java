package com.netreveal.pages;

import io.qameta.allure.Allure;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class HistoricalDataPage extends CommonNetRevealPage<HistoricalDataPage> {
    public static HistoricalDataPage initHistoricalDataPage() {
        return new HistoricalDataPage().get();
    }

    @FindBy(xpath = "//input[contains(@name, 'ALERT_IDENTIFIER')]")
    private WebElement alertNumber;

    @FindBy(xpath = "//input[contains(@name, 'ALERT_DATE')]")
    private WebElement alertDate;

    @FindBy(xpath = "//input[contains(@name, 'CASE_IDENTIFIER')]")
    private WebElement caseNumber;

    @FindBy(xpath = "//input[contains(@name, 'CUSTOMER_ID')]")
    private WebElement customerNumber;

    @FindBy(xpath = "//input[contains(@name, 'ALERT_STATUS')]")
    private WebElement alertStatus;

    @FindBy(xpath = "//input[contains(@name, 'ALERT_REASON')]")
    private WebElement alertReason;

    @FindBy(xpath = "//input[contains(@name, 'ASSIGNED_TO')]")
    private WebElement assignedTo;

    @FindBy(xpath = "//input[contains(@name, 'ORG_UNIT')]")
    private WebElement organisationUnit;

    public static HistoricalDataPage open(String website) {
        return new HistoricalDataPage().get(website);
    }

    public void refreshPage() {
        driver.navigate().refresh();
    }

    public String getAlertNumber() {
        return alertNumber.getAttribute("value");
    }

    public String getAlertDate() {
        return alertDate.getAttribute("value");
    }

    public String getCaseNumber() {
        return caseNumber.getAttribute("value");
    }

    public String getCustomerNumber() {
        return customerNumber.getAttribute("value");
    }

    public String getAlertStatus() {
        return alertStatus.getAttribute("value");
    }

    public String getAlertReason() {
        return alertReason.getAttribute("value");
    }

    public String getAssignedTo() {
        return assignedTo.getAttribute("value");
    }

    public String getOrganisationUnit() {
        return organisationUnit.getAttribute("value");
    }

    private boolean compareValueAndGiveResult(String realValue, String field, String value) {
        String info = "";
        boolean result = true;
        if (realValue.equals(value)) {
            info = field + " is CORRECT";
        } else {
            info = "FAILURE: " + field + " expected value is '" + value + "' and real value is: '"
                    + realValue + "'";
            result = false;
        }
        logger.info(info);
        Allure.addAttachment(field, info);
        return result;
    }

    public boolean areHistoricalDataFieldsAsExpected(List<Map<String, String>> mapList) {
        boolean result = true;
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            value = value == null ? "empty" : value;
            switch (field) {
                case "Alert Number":
                    result = compareValueAndGiveResult(getAlertNumber().trim(), field, value) && result;
                    break;
                case "Alert Date":
                    result = compareValueAndGiveResult(getAlertDate().trim(), field, value) && result;
                    break;
                case "Case Number":
                    result = compareValueAndGiveResult(getCaseNumber().trim(), field, value) && result;
                    break;
                case "Customer Number":
                    result = compareValueAndGiveResult(getCustomerNumber().trim(), field, value) && result;
                    break;
                case "Alert Status":
                    result = compareValueAndGiveResult(utils.extractValueFromPattern(getAlertStatus(),
                            "(?<=status\\.).*?(?=\\.resource-key)").trim(), field, value) && result;
                    break;
                case "Alert Reason":
                    result = compareValueAndGiveResult(getAlertReason().trim(), field, value) && result;
                    break;
                case "Assigned To":
                    String assigned = getAssignedTo().trim();
                    result = compareValueAndGiveResult(assigned.equals("")
                            ? "empty" : assigned, field, value) && result;
                    break;
                case "Organisation Unit":
                    result = compareValueAndGiveResult(getOrganisationUnit().trim(), field, value) && result;
                    break;
                default:
                    break;
            }
        }
        return result;
    }
}
