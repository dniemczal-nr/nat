package com.netreveal.pages;

import io.qameta.allure.Allure;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class HistoricalCaseDetailsPage extends CommonNetRevealPage<HistoricalCaseDetailsPage> {
    public static HistoricalCaseDetailsPage initHistoricalCaseDetailsPage() {
        return new HistoricalCaseDetailsPage().get();
    }

    @FindBy(xpath = "//input[contains(@name, 'CASE_IDENTIFIER')]")
    private WebElement caseNumber;

    @FindBy(xpath = "//input[contains(@name, 'CASE_DATE')]")
    private WebElement caseDate;

    @FindBy(xpath = "//input[contains(@name, 'CASE_NAME')]")
    private WebElement caseName;

    @FindBy(xpath = "//input[contains(@name, 'CASE_STATUS')]")
    private WebElement caseStatus;

    @FindBy(xpath = "//input[contains(@name, 'ASSIGNED_TO')]")
    private WebElement assignedTo;

    @FindBy(xpath = "//input[contains(@name, 'ORGANIZATION_UNIT')]")
    private WebElement organisationUnit;

    @FindBy(xpath = "//input[contains(@name, 'CUSTOMER_NAME')]")
    private WebElement customerName;

    @FindBy(xpath = "//input[contains(@name, 'NARRATIVE')]")
    private WebElement narrative;

    @FindBy(xpath = "//span[contains(@class,'chevron-right')]")
    private WebElement nextPageButton;

    public static HistoricalCaseDetailsPage open(String website) {
        return new HistoricalCaseDetailsPage().get(website);
    }

    public void refreshPage() {
        driver.navigate().refresh();
    }

    public String getCaseNumber() {
        String result = caseNumber.getAttribute("value").trim();
        return result.equals("") ? "empty" : result;
    }

    public String getCaseDate() {
        String result = caseDate.getAttribute("value").trim();
        return result.equals("") ? "empty" : result;
    }

    public String getCaseName() {
        String result = caseName.getAttribute("value").trim();
        return result.equals("") ? "empty" : result;
    }

    public String getCaseStatus() {
        String result = caseStatus.getAttribute("value").trim();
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

    public String getCustomerName() {
        String result = customerName.getAttribute("value").trim();
        return result.equals("") ? "empty" : result;
    }

    public String getNarrative() {
        String result = narrative.getAttribute("value").trim();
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
                case "Case Number":
                    result = compareValueAndGiveResult(getCaseNumber(), field, value) && result;
                    break;
                case "Case Date":
                    result = compareValueAndGiveResult(getCaseDate(), field, value) && result;
                    break;
                case "Case Name":
                    result = compareValueAndGiveResult(getCaseName(), field, value) && result;
                    break;
                case "Case Status":
                    result = compareValueAndGiveResult(getCaseStatus(), field, value) && result;
                    break;
                case "Assigned To":
                    result = compareValueAndGiveResult(getAssignedTo(), field, value) && result;
                    break;
                case "Organisation Unit":
                    result = compareValueAndGiveResult(getOrganisationUnit(), field, value) && result;
                    break;
                case "Customer Name":
                    result = compareValueAndGiveResult(getCustomerName(), field, value) && result;
                    break;
                case "Narrative":
                    result = compareValueAndGiveResult(getNarrative(), field, value) && result;
                    break;
                default:
                    break;
            }
        }
        return result;
    }

    public void storeHistoricalCaseDetailsAuditLogEntries() {
        List<Map<String, String>> listOfMaps = new ArrayList<>();
        do {
            waits.waitForProcessingToFinish(processingTable);
            By auditLogRowsXpath = By.xpath("//table[contains(@id,'Audit')]//tbody//tr");
            List<WebElement> auditLogRows = driver.findElements(auditLogRowsXpath);

            for (int i = 1; i <= auditLogRows.size(); i++) {
                Map<String, String> map = new HashMap<>();

                map.put("Date", driver.findElement(By.xpath(
                        "(//td[contains(@class, 'AuditDate')])[" + i + "]")).getText());
                map.put("Action", driver.findElement(By.xpath(
                        "(//td[contains(@class, 'Action')])[" + i + "]")).getText());

                String comment = driver.findElement(By.xpath(
                        "(//td[contains(@class, 'Comment')])[" + i + "]")).getText();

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
        }
        while (goToNextPageIfExists());

        scenarioDataContainer.putListOfMaps(listOfMaps);
    }

    public boolean goToNextPageIfExists() {
        boolean nextPageButtonExists = utils.isElementPresent(nextPageButton);
        if (nextPageButtonExists) {
            nextPageButton.click();
        }
        return nextPageButtonExists;
    }
}
