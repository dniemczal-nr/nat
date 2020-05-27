package com.netreveal.pages.caseDetailsPages;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.Utils;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import static com.netreveal.support.Utils.getColumnNamesFromTable;

public abstract class CaseDetailsPage<T extends CaseDetailsPage<T>> extends CommonNetRevealPage<T> {

    /**
     *
     */
    public static CaseDetailsPage initCaseDetailsPage() {
        CommonNetRevealPage commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        CaseDetailsPage caseDetailsPage;
        String header = commonNetRevealPage.getHeader().getText();
        if (header.contains("EIM: AML Case")) {
            caseDetailsPage = CaseDetailsAmlPage.initCaseDetailsAmlPage();
        } else if (header.contains("EIM: AML - Suspicious Activity Case")) {
            caseDetailsPage = CaseDetailsAmlSaPage.initCaseDetailsAmlSaPage();
        } else if (header.contains("EIM: AML-Correspondent Banking Case")) {
            caseDetailsPage = CaseDetailsCbPage.initCaseDetailsCbPage();
        } else if (header.contains("EIM: CDD - ODD Case")) {
            caseDetailsPage = CaseDetailsCddPage.initCaseDetailsCddPage();
        } else if (header.contains("EIM: Sanction & PEP screening Case")) {
            caseDetailsPage = CaseDetailsSAPepPage.initCaseDetailsSAPepPage();
        } else if (header.contains("EIM: Transaction Filtering Case")) {
            caseDetailsPage = CaseDetailsTfPage.initCaseDetailsTfPage();
        } else if (header.contains("EIM: WLM Case")) {
            caseDetailsPage = CaseDetailsWlmPage.initCaseDetailsWlmPage();
        } else {
            System.out.println("Can't find case details page implementation. Implementation found: "
                    + header);
            throw new IllegalStateException();
        }
        return caseDetailsPage;
    }

    @FindBy(xpath = "//div[contains(@id, \"outerSection\")][contains(@id, \"_CaseDetails\")]")
    private WebElement caseDetailsSection;

    @FindBy(xpath = "//a[contains(@id,\"AML__CaseDetails_CaseManagement\")]")
    private WebElement caseManagementSection;

    @FindBy(xpath = "//span[contains(@class, \"fieldspan\")][contains(@class, \"Identifier\")]")
    private WebElement caseIdentifier;

    @FindBy(xpath = "//span[contains(@class, \"fieldspan\")][contains(@class, \"AssignedTo\")]")
    private WebElement assignedTo;

    @FindBy(xpath = "//span[contains(@class, \"fieldspan\")][contains(@class, \"Status\")]")
    private WebElement status;

    @FindBy(xpath = "//span[contains(@class,\"fieldspan\")][contains(@class,\"CaseClosedOn\")]")
    private WebElement closedOn;

    @FindBy(id = "load")
    private WebElement processingField;

    @FindBy(xpath = "//div[contains(@id,\"outerSection\")][contains(@id,\"CaseKeyAction\")]")
    private WebElement keyActionsSection;

    @FindBy(xpath = "//div[contains(@id,\"KeyAction\")]")
    private WebElement keyActionSection;

    @FindBy(xpath = "//input[contains(@id, 'CaseSummary_Name') or contains(@id, 'CaseName')]")
    private WebElement caseName;

    @FindBy(xpath = "//span[contains(@id, \"LinkToCase\")]//img")
    private WebElement linkAlertToCaseIcon;

    @FindBy(xpath = "//span[contains(@id, 'LinkTransactionToCase')]//img")
    private WebElement linkTransactionToCaseIcon;

    @FindBy(xpath = "//span[contains(@id, 'LinkCustomer')]//img")
    private WebElement linkCustomerToCaseIcon;

    @FindBy(xpath = "//img[contains(@alt, 'Link an account')]")
    private WebElement linkAccountToCaseIcon;

    @FindBy(xpath = "//table[contains(@id, 'Table')]/tbody")
    private WebElement tableBody;

    @FindBy(xpath = "//textarea[contains(@id, 'Description')]")
    private WebElement description;

    @FindBy(xpath = "//table[contains(@id, 'Disc')]//tbody")
    private WebElement disclosuresTableBody;

    @FindBy(xpath = "//div[contains(@class, 'nodata')]")
    private WebElement noRowsMessage;

    @FindBy(xpath = "//table[contains(@id, 'Alerts_interactiveListTable')]//tbody")
    private WebElement currentAlertsTable;

    @FindBy(xpath = "//a[contains(@id, 'Alerts_interactiveListTable_next')]")
    private WebElement nextPage;

    public String getCaseName() {
        return caseName.getText();
    }

    public void clickKeyActionButton(String buttonText) {
        waits.waitForElementVisibility(keyActionsSection);
        keyActionsSection.findElement(By.xpath("//span[text()='" + buttonText + "']")).click();
    }

    private void openCaseManagementSection() {
        utils.maximiseSection(caseDetailsSection);
        if (utils.isElementPresent(By.xpath("//a[contains(@id,\"CaseDetails_CaseManagement\")]"
                + "//img[contains(@src, \"plus\")]"))) {
            caseManagementSection.click();
        }
    }

    public String getAssignedToValue() {
        openCaseManagementSection();
        waits.waitForElementVisibility(assignedTo);
        return assignedTo.getText();
    }

    /**
     * Case status is not visible for any AML case
     */
    public String getStatus() {
        openCaseManagementSection();
        waits.waitForElementVisibility(caseIdentifier);
        String currentStatus;
        if (utils.isElementPresent(status)) {
            currentStatus = status.getText();
        } else if (!closedOn.getText().isEmpty()) {
            currentStatus = "Closed";
        } else {
            System.out.println("Can't find case status. Status is not visible for any AML case!");
            throw new IllegalStateException();
        }
        return currentStatus;
    }

    public List<String> getListOfVisibleKeyActions() {
        utils.maximiseSection(keyActionSection);
        return keyActionSection.findElements(By.xpath(".//span[contains(@id,\"_spanicon\")]")).stream()
                .map(element -> element.getText()).collect(Collectors.toList());
    }

    public void saveCaseName() {
        waits.waitForElementVisibility(caseName);
        ScenarioDataContainer.getInstance().putValue(
                ScenarioDataContainer.Property.caseName, caseName.getAttribute("value"));
    }

    public void clickLinkAlertToCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkAlertToCaseIcon);
    }

    public void clickLinkCustomerToCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkCustomerToCaseIcon);
    }

    public void clickLinkTransactionToCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkTransactionToCaseIcon);
    }

    public void clickLinkAccountToCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkAccountToCaseIcon);
    }

    public boolean isAlertInCurrentAlerts(String id) {
        System.out.println(id);
        waits.waitForElementVisibility(tableBody);
        return driver.findElements(By.xpath("//td[contains(@class, 'ALERT_IDENTIFIER')]//a")).stream()
                .anyMatch(identifier -> identifier.getText().equalsIgnoreCase(id));
    }

    public List<String> getLinkedCustomersNames() {
        waits.waitForElementVisibility(By.xpath("//td[contains(@class, 'CUSTOMER_NAME')]"));
        return driver.findElements(By.xpath("//td[contains(@class, 'CUSTOMER_NAME')]"))
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }

    public List<String> getLinkedTransactionsIds() {
        waits.waitForElementVisibility(By.xpath("//td[contains(@class, 'TXN_NUM')]"));
        return driver.findElements(By.xpath("//td[contains(@class, 'TXN_NUM')]"))
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }

    public List<String> getLinkedAccountsNames() {
        waits.waitForElementVisibility(By.xpath("//td[contains(@class, 'ACCOUNT_NAME')]"));
        return driver.findElements(By.xpath("//td[contains(@class, 'ACCOUNT_NAME')]"))
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }

    public String getDescription() {
        waits.waitForElementVisibility(description);
        return description.getText();
    }

    public List<String> getKeyActionButtonsText() {
        waits.waitForElementVisibility(keyActionsSection);
        return keyActionsSection.findElements(By.tagName("span"))
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }

    public List<Map<String, String>> getCommonRowsInDisclosuresTable(List<Map<String, String>> expected) {
        waits.waitForElementVisibility(disclosuresTableBody);
        List<Map<String, String>> matchesTable = Utils.getMapsFromTable(disclosuresTableBody,
                disclosuresTableBody.findElement(By.xpath(".//tr[contains(@id, 'Header')]")));
        return utils.getCommonRowsFromTwoMapLists(matchesTable, expected);
    }

    public List<String> getDisclosuresTableColumns() {
        waits.waitForElementToBeClickable(disclosuresTableBody);
        return getColumnNamesFromTable(disclosuresTableBody.findElement(By.xpath(".//tr[contains(@id, 'Header')]")));
    }

    public String getNoRowsMessage() {
        waits.waitForElementVisibility(noRowsMessage);
        return noRowsMessage.getText();
    }

    private String getAlertStatus() {
        return ".//td[contains(@class,\"STATUS\")]";
    }

    public String getAlertsStatusFromCurrentAlertsSection(String alertId) {
        List<WebElement> tableRows = currentAlertsTable.findElements(By.xpath(".//tr"));
        String status = "";
        for (int i = 0; i < tableRows.size(); i++) {
            if (tableRows.get(i).findElement(By.xpath(".//td[3]/a")).getText().contains(alertId)) {
                status = tableRows.get(i).findElement(By.xpath(getAlertStatus())).getText();
                break;
            } else if (i == tableRows.size() - 1) {
                nextPage.click();
                utils.waitForTableProcessingToFinish();
                tableRows = currentAlertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
        return status;
    }
}