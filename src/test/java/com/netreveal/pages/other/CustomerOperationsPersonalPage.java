package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.time.LocalDate;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

public class CustomerOperationsPersonalPage extends CommonNetRevealPage<CustomerOperationsPersonalPage> {
    public static CustomerOperationsPersonalPage initCustomerOperationsPersonalPage() {
        return new CustomerOperationsPersonalPage().get();
    }

    @FindBy(id = "EIM_CustDetHeadSummarytab")
    private WebElement summaryTab;

    @FindBy(id = "EIM_CustTransHeadtab")
    private WebElement transactionsTab;

    @FindBy(id = "EIM_SubjectDetAlertsHeadAlertstab")
    private WebElement alertsTab;

    @FindBy(id = "EIM_CustDetailHeadContenttab")
    private WebElement contentTab;

    @FindBy(id = "EIM_CustAssocSubjectsHeadSubjectstab")
    private WebElement subjectsTab;

    @FindBy(id = "CDD_CustRiskHeadtab")
    private WebElement cddRiskTab;

    @FindBy(id = "EIM_CustExemtionsHeadtab")
    private WebElement exemptionsTab;

    @FindBy(id = "EIM_CustMonitoringHeadtab")
    private WebElement monitorsTab;

    @FindBy(id = "EIM_Section_Customer_Eventstab")
    private WebElement eventsTab;

    @FindBy(id = "EIM_CustHistoryHeadHistorytab")
    private WebElement auditLogTab;

    @FindBy(id = "EIM__CustomerWebEvents_v42tab")
    private WebElement webEventsTab;

    @FindBy(id = "EIM__CustomerApplicationsHeadertab")
    private WebElement applicationsTab;

    @FindBy(id = "EIM_Customer_KeyLines_headertab")
    private WebElement networkTab;

    @FindBy(xpath = "//span[contains(@class, 'fieldspan_INS_OpsFor')]")
    private WebElement valueOfOperationsForField;

    @FindBy(xpath = "//span[contains(@class, 'fieldspan_INS__Customer_CustomerCategory')]")
    private WebElement valueOfCustomerCategoryField;

    @FindBy(id = "outerSectionINS_CustOpsSearchPersonal")
    private WebElement searchForOperationsSection;

    @FindBy(id = "outerSectionINS_CustomerOperationsCrossFilter")
    private WebElement customerOperationsSection;

    @FindBy(id = "INS_CustOpsSearchPersonal__INS_CustomerOpsSearchPersonal_searchFrom__FROM")
    private WebElement operationDateBetweenFrom;

    @FindBy(id = "INS_CustomerOperationsCrossFilterForm")
    private WebElement crossFilterFormAsSection;

    @FindBy(id = "INS_CustOpsSearchPersonal__INS_Operation_ID")
    private WebElement operationId;

    @FindBy(id = "Search")
    private WebElement searchButton;

    @FindBy(id = "dcDataCount")
    private WebElement noOfRecordsSelected;

    public boolean isTabPresent(String tab) {
        switch (tab) {
            case "Summary":
                return utils.isElementPresent(summaryTab);
            case "Transactions":
                return utils.isElementPresent(transactionsTab);
            case "Alerts":
                return utils.isElementPresent(alertsTab);
            case "Content":
                return utils.isElementPresent(contentTab);
            case "Subjects":
                return utils.isElementPresent(subjectsTab);
            case "CDD Risk":
                return utils.isElementPresent(cddRiskTab);
            case "Exemptions":
                return utils.isElementPresent(exemptionsTab);
            case "Monitors":
                return utils.isElementPresent(monitorsTab);
            case "Events":
                return utils.isElementPresent(eventsTab);
            case "Audit Log":
                return utils.isElementPresent(auditLogTab);
            case "Web Events":
                return utils.isElementPresent(webEventsTab);
            case "Applications":
                return utils.isElementPresent(applicationsTab);
            case "Network":
                return utils.isElementPresent(networkTab);
            case "CB Transactions":
                return utils.isElementPresent(By.xpath(
                        "//li/a[not(contains(@id, 'menu')) and text() = 'CB Transactions']"));
            case "Accounts":
                return utils.isElementPresent(By.xpath(
                        "//li/a[not(contains(@id, 'menu')) and text() = 'Accounts']"));
            case "Cards":
                return utils.isElementPresent(By.xpath(
                        "//li/a[not(contains(@id, 'menu')) and text() = 'Cards']"));
            default:
                return false;
        }
    }

    public boolean areValuesForOperationsForAndCustomerCategoryCorrect(Map<String, String> mapFromDatabase) {
        String customerCategory = mapFromDatabase.get("customer_category").toLowerCase();
        String correctFormatOfCustomerCategory = customerCategory.substring(0, 1).toUpperCase()
                + customerCategory.substring(1);
        String correctFormatOfOperationsFor;
        if (mapFromDatabase.get("customer_type").equals("P")) {
            correctFormatOfOperationsFor = "Personal Customer: " + mapFromDatabase.get("customer_name") + ": "
                    + mapFromDatabase.get("customer_id");
        } else {
            correctFormatOfOperationsFor = "Corporate Customer: " + mapFromDatabase.get("customer_name") + ": "
                    + mapFromDatabase.get("customer_id");
        }
        return valueOfOperationsForField.getText().equals(correctFormatOfOperationsFor)
                && valueOfCustomerCategoryField.getText().equals(correctFormatOfCustomerCategory);
    }

    public boolean isSectionPresent(String sectionName) {
        switch (sectionName) {
            case "Search for Operations":
                return utils.isElementPresent(searchForOperationsSection);
            case "Customer Operations":
                return utils.isElementPresent(customerOperationsSection);
            case "Cross Filter Form":
                return utils.isElementPresent(crossFilterFormAsSection);
            default:
                return false;
        }
    }

    public boolean isPreSetDateCorrect(int days) {
        String stringDate = operationDateBetweenFrom.getAttribute("value");
        DateTimeFormatter dateTimeFormatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
        LocalDate preSetDate = dateTimeFormatter.parse(stringDate, LocalDate::from);
        LocalDate targetDate = LocalDate.now(ZoneId.systemDefault()).plusDays(days);
        return preSetDate.compareTo(targetDate) == 0;
    }

    public boolean isFieldPresent(String field) {
        waits.waitForElementVisibility(noOfRecordsSelected);
        String path = "//span[contains(concat(' ',normalize-space(text()),' '), '" + field + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isOperationHyperlinkPresent() {
        String path = "(//table[@id = 'dcDataTable']//tr[@class = 'dc-table-row'])[1]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isButtonExportToCsvPresent() {
        String path = "//a[@class = 'dcExportToCsvButton rightGroup']";
        return utils.isElementPresent(By.xpath(path));
    }

    public void fillSearchForOperationsFields(List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Operation ID":
                        waits.waitForElementVisibility(operationId);
                        operationId.clear();
                        operationId.sendKeys(value);
                        break;
                    case "Operation Date Between From":
                        waits.waitForElementVisibility(operationDateBetweenFrom);
                        operationDateBetweenFrom.clear();
                        operationDateBetweenFrom.sendKeys(value);
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public List<String> getTabs() {
        By xpath = By.xpath("//div[contains(@id, 'CustOpsHead')]//li/a");
        List<WebElement> listOfWebElements = driver.findElements(xpath);
        List<String> listOfTabs = new ArrayList<>();
        listOfWebElements.forEach(webElement -> listOfTabs.add(webElement.getText()));
        return listOfTabs;
    }
}
