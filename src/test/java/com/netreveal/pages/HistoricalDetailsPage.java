package com.netreveal.pages;

import io.qameta.allure.Allure;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class HistoricalDetailsPage extends CommonNetRevealPage<HistoricalDetailsPage> {
    public static HistoricalDetailsPage initHistoricalDetailsPage() {
        return new HistoricalDetailsPage().get();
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

    @FindBy(xpath = "//span[contains(@class,'chevron-right')]")
    private WebElement nextPageButton;

    @FindBy(xpath = "//a[contains(@class,'disabled')]//span[contains(text(),'Next Page')]")
    private WebElement disabledNextPageButton;

    public static HistoricalDetailsPage open(String website) {
        return new HistoricalDetailsPage().get(website);
    }

    public void refreshPage() {
        driver.navigate().refresh();
    }

    public String getAlertNumber() {
        String result = alertNumber.getAttribute("value").trim();
        return result.equals("") ? "empty" : result;
    }

    public String getAlertDate() {
        String result = alertDate.getAttribute("value").trim();
        return result.equals("") ? "empty" : result;
    }

    public String getCaseNumber() {
        String result = caseNumber.getAttribute("value").trim();
        return result.equals("") ? "empty" : result;
    }

    public String getCustomerNumber() {
        String result = customerNumber.getAttribute("value").trim();
        return result.equals("") ? "empty" : result;
    }

    public String getAlertStatus() {
        String result = alertStatus.getAttribute("value").trim();
        return result.equals("") ? "empty" : result;
    }

    public String getAlertReason() {
        String result = alertReason.getAttribute("value").trim();
        return result.equals("") ? "empty" : result;
    }

    public String getAssignedTo() {
        String result = assignedTo.getAttribute("value").trim();
        return result.equals("") ? "empty" : result;
    }

    public String getOrganisationUnit() {
        String result = organisationUnit.getAttribute("value").trim();
        return result.equals("") ? "empty" : result;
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
                    result = compareValueAndGiveResult(getAlertNumber(), field, value) && result;
                    break;
                case "Alert Date":
                    result = compareValueAndGiveResult(getAlertDate(), field, value) && result;
                    break;
                case "Case Number":
                    result = compareValueAndGiveResult(getCaseNumber(), field, value) && result;
                    break;
                case "Customer Number":
                    result = compareValueAndGiveResult(getCustomerNumber(), field, value) && result;
                    break;
                case "Alert Status":
                    result = compareValueAndGiveResult(utils.extractValueFromPattern(getAlertStatus(),
                            "(?<=status\\.).*?(?=\\.resource-key)"), field, value) && result;
                    break;
                case "Alert Reason":
                    result = compareValueAndGiveResult(getAlertReason(), field, value) && result;
                    break;
                case "Assigned To":
                    result = compareValueAndGiveResult(getAssignedTo(), field, value) && result;
                    break;
                case "Organisation Unit":
                    result = compareValueAndGiveResult(getOrganisationUnit(), field, value) && result;
                    break;
                default:
                    break;
            }
        }
        return result;
    }

    public void storeHistoricalAmlAlertDetailsAuditLogEntries() {
        List<Map<String, String>> listOfMaps = new ArrayList<>();

        waits.waitForProcessingToFinish(processingTable);
        By auditLogRowsXpath = By.xpath("//table[contains(@id,'Audit')]//tbody//tr");
        List<WebElement> auditLogRows = driver.findElements(auditLogRowsXpath);

        for (int i = 1; i <= auditLogRows.size(); i++) {
            Map<String, String> map = new HashMap<>();

            map.put("Date", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'LogTime')])[" + i + "]")).getText());
            map.put("Action", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'Action')])[" + i + "]")).getText());

            String comment = driver.findElement(By.xpath(
                    "(//td[contains(@class, 'Comment')])[" + i + "]")).getText();
            int idx = comment.toLowerCase().indexOf("comment:") + 8;
            comment = comment.toLowerCase()
                    .contains("comment:") ? comment.substring(idx).trim().toLowerCase() : comment;

            map.put("Comment", comment);

            map.put("Performed By", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'PerformedBy')])[" + i + "]")).getText());

            map.put("Reason", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'Reason')])[" + i + "]")).getText());

            map.put("From Status", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'FromStatus')])[" + i + "]")).getText());

            map.put("To Status", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'ToStatus')])[" + i + "]")).getText());

            listOfMaps.add(map);
        }

        scenarioDataContainer.putListOfMaps(listOfMaps);
    }

    public boolean goToNextPageIfExists() {
        boolean disableNextPageButtonNotExists = !utils.isElementPresent(disabledNextPageButton);
        if (disableNextPageButtonNotExists) {
            nextPageButton.click();
        }
        return disableNextPageButtonNotExists;
    }
}
