package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.time.LocalDate;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.Arrays;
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

    public boolean isTabPresent(List<String> tabsList) {
        Boolean[] arrayHelper = new Boolean[tabsList.size()];
        for (int i = 0; i <= tabsList.size(); i++) {
            switch (tabsList.get(i)) {
                case "Summary":
                    arrayHelper[i] = utils.isElementPresent(summaryTab);
                    break;
                case "Transactions":
                    arrayHelper[i] = utils.isElementPresent(transactionsTab);
                    break;
                case "Alerts":
                    arrayHelper[i] = utils.isElementPresent(alertsTab);
                    break;
                case "Content":
                    arrayHelper[i] = utils.isElementPresent(contentTab);
                    break;
                case "Subjects":
                    arrayHelper[i] = utils.isElementPresent(subjectsTab);
                    break;
                case "CDD Risk":
                    arrayHelper[i] = utils.isElementPresent(cddRiskTab);
                    break;
                case "Exemptions":
                    arrayHelper[i] = utils.isElementPresent(exemptionsTab);
                    break;
                case "Monitors":
                    arrayHelper[i] = utils.isElementPresent(monitorsTab);
                    break;
                case "Events":
                    arrayHelper[i] = utils.isElementPresent(eventsTab);
                    break;
                case "Audit Log":
                    arrayHelper[i] = utils.isElementPresent(auditLogTab);
                    break;
                case "Web Events":
                    arrayHelper[i] = utils.isElementPresent(webEventsTab);
                    break;
                case "Applications":
                    arrayHelper[i] = utils.isElementPresent(applicationsTab);
                    break;
                case "Networks":
                    arrayHelper[i] = utils.isElementPresent(networkTab);
                    break;
                case "CB Transactions":
                    arrayHelper[i] = utils.isElementPresent(By.xpath(
                            "//li/a[not(contains(@id, 'menu')) and text() = 'CB Transactions']"));
                    break;
                case "Accounts":
                    arrayHelper[i] = utils.isElementPresent(By.xpath(
                            "//li/a[not(contains(@id, 'menu')) and text() = 'Accounts']"));
                    break;
                case "Cards":
                    arrayHelper[i] = utils.isElementPresent(By.xpath(
                            "//li/a[not(contains(@id, 'menu')) and text() = 'Cards']"));
                    break;
                default:
                    break;
            }
        }
        return Arrays.stream(arrayHelper).allMatch(Boolean::valueOf);
    }

    public boolean areValuesForOperationsForAndCustomerCategoryCorrect(Map<String, String> mapFromDatabase) {
        String correctFormatOfCustomerCategory = mapFromDatabase.get("customer_category");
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
}
