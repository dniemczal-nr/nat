package com.netreveal.pages.caseDetailsPages;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.ScenarioDataContainer;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import static com.netreveal.support.ScenarioDataContainer.Property.*;

public abstract class CaseDetailsPage<T extends CaseDetailsPage<T>> extends CommonNetRevealPage<T> {

    @FindBy(xpath = "//a[contains(@id, 'CaseKey')]")
    protected WebElement keyActionsLink;

    @FindBy(xpath = "//div[contains(@id, 'outerSection')][contains(@id, '_CaseDetails')]")
    private WebElement caseDetailsSection;

    @FindBy(xpath = "//a[contains(@id,'AML__CaseDetails_CaseManagement')]")
    private WebElement caseManagementSection;

    @FindBy(xpath = "//span[contains(@class, 'fieldspan')][contains(@class, 'Identifier')]")
    private WebElement caseIdentifier;

    @FindBy(xpath = "//span[contains(@class, 'fieldspan')][contains(@class, 'AssignedTo')]")
    private WebElement assignedTo;

    @FindBy(xpath = "//span[contains(@class, 'fieldspan')][contains(@class, 'Status')]")
    private WebElement status;

    @FindBy(xpath = "//span[contains(@class,'fieldspan')][contains(@class,'CaseClosedOn')]")
    private WebElement closedOn;

    @FindBy(id = "load")
    private WebElement processingField;

    @FindBy(xpath = "//div[contains(@id,'outerSection')][contains(@id,'CaseKeyAction')]")
    private WebElement keyActionsSection;

    @FindBy(xpath = "//div[contains(@id,'KeyAction')]")
    private WebElement keyActionSection;

    @FindBy(xpath = "//input[contains(@id, 'CaseSummary_Name') or contains(@id, 'CaseName')]")
    private WebElement caseName;

    @FindBy(xpath = "//span[contains(@id, 'LinkToCase')]//img")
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

    @FindBy(xpath = "//input[@title='Alert Identifier']")
    private WebElement currentAlertsAlertIdentifierFilter;

    @FindBy(xpath = "//a[contains(@id, 'Alerts_interactiveListTable_next')]")
    private WebElement nextPage;

    @FindBy(xpath = "//td[contains(@class,'STATUS')]")
    private WebElement currentAlertsStatus;

    @FindBy(xpath = "//a[text()='Next']")
    private WebElement nextButton;

    @FindBy(xpath = "//td[contains(@class, 'LINK_CODE')][1]//a")
    private WebElement firstCustomerLinkedAsButton;

    @FindBy(xpath = "//select[contains(@id, 'Association')]")
    private WebElement customerLinkedAsDropdown;

    @FindBy(xpath = "//div[contains(@id,'Popup')]//span[text()='Save']")
    private WebElement popupSaveButton;

    @FindBy(xpath = "//td[contains(@class,'MainSubject')]")
    private List<WebElement> mainSubjectsColumn;

    @FindBy(xpath = "//table[contains(@id, 'Customer')]//tbody")
    private WebElement customerTable;

    @FindBy(xpath = "//span[text()='Audit']")
    private WebElement auditHistory;

    private static final String sFirstActionString = "(//div[contains(@id,'KeyAction')]"
            + "//div[contains(concat(' ',normalize-space(@class),' '),' collapsibleButtons ')]/a)[1]";
    @FindBy(xpath = sFirstActionString)
    private WebElement firstAction;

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

    public String getCaseName() {
        return caseName.getText();
    }

    public void selectKeyActionButton2(String buttonText) {
        WebElement x =  driver.findElement(By.xpath("//div[contains(@id,'KeyAction')]\"\n" +
                "                + \"//span[contains(text(),'Create Disclosure')]"));
        x.click();
    }

    public void selectKeyActionButton(String buttonText) {
        WebElement element = driver.findElement(By.xpath("//div[contains(@class,'collapsibleButtons')]/a"
                + "/span[contains(text(),'" + buttonText + "')]"));
        keyAction(element);
    }

    private void keyAction(WebElement action) {
        waits.waitForElementToBeClickable(firstAction);
        new Actions(driver).pause(3000)
                .moveToElement(driver.findElement(By.xpath(sFirstActionString)))
                .pause(3000)
                .moveToElement(action)
                .click(action)
                .build()
                .perform();
    }

    private void openCaseManagementSection() {
        utils.maximiseSection(caseDetailsSection);
        if (utils.isElementPresent(By.xpath("//a[contains(@id,'CaseDetails_CaseManagement')]"
                + "//img[contains(@src, 'plus')]"))) {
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
        String currentStatus = "";
        if (utils.isElementPresent(status)) {
            currentStatus = status.getText();
        } else if (!closedOn.getText().isEmpty()) {
            currentStatus = "Closed";
        }
        return currentStatus;
    }

    public List<String> getListOfVisibleKeyActions() {
        utils.maximiseSection(keyActionSection);
        return keyActionSection.findElements(By.xpath(".//span[contains(@id,'_spanicon')]")).stream()
                .map(element -> element.getText()).collect(Collectors.toList());
    }

    public void saveCaseName() {
        waits.waitForElementVisibility(caseName);
        ScenarioDataContainer.getInstance().putValue(
                ScenarioDataContainer.Property.caseName, caseName.getAttribute("value"));
    }

    public void saveCaseIdentifier() {
        String[] splitter = getHeader().getText().split(":");
        String caseId = splitter[2].trim();
        ScenarioDataContainer
                .getInstance()
                .putValue(ScenarioDataContainer.Property.caseId, caseId);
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
        waitForTabContentToLoad();
        waits.waitForElementVisibility(disclosuresTableBody);
        List<Map<String, String>> matchesTable = utils.getMapsFromTable(disclosuresTableBody,
                disclosuresTableBody.findElement(By.xpath(".//tr[contains(@id, 'Header')]")));
        return utils.getCommonRowsFromTwoMapLists(matchesTable, expected);
    }

    public List<String> getDisclosuresTableColumns() {
        waits.waitForElementToBeClickable(disclosuresTableBody);
        waitForTabContentToLoad();
        return utils.getColumnNamesFromTable(
                disclosuresTableBody.findElement(By.xpath(".//tr[contains(@id, 'Header')]")));
    }

    public String getNoRowsMessage() {
        waits.waitForElementVisibility(noRowsMessage);
        return noRowsMessage.getText();
    }

    public void editFirstDisclosure() {
        waitForTabContentToLoad();
        waits.waitForElementVisibility(disclosuresTableBody);
        if (utils.isElementPresent(By.xpath("//tr[not(descendant::img)]/td[contains(@class, 'Action')]/a[text()]"))) {
            disclosuresTableBody.findElement(By.xpath("//tr[not(descendant::img)]"
                    + "/td[contains(@class, 'Action')]/a[text()]")).click();
        } else {
            nextButton.click();
            utils.waitForTableProcessingToFinish();
            editFirstDisclosure();
        }
    }

    public void saveFirstEditableDisclosureId() {
        waits.waitForElementVisibility(disclosuresTableBody);
        waits.waitForElementVisibility(By.xpath("//tr//a[text()='Edit' or text()='File' or text()='Rework']/../../"
                + "td[contains(@class, 'Id')]"));
        scenarioDataContainer.putValue(disclosureId, disclosuresTableBody.findElement(By.xpath(".//tr//a[text()"
                + "='Edit' or text()='File']/../../td[contains(@class, 'Id')]")).getText());
    }

    public String getDisclosureStatusById(String id) {
        waits.waitForElementVisibility(disclosuresTableBody);
        waitForTabContentToLoad();
        return utils.getMapsFromTable(disclosuresTableBody, disclosuresTableBody.findElement(
                By.xpath(".//tr[contains(@id, 'Header')]"))).stream()
                .filter(disclosure -> disclosure.get("Disclosure ID").equals(id))
                .map(disclosure -> disclosure.get("Status"))
                .findFirst()
                .orElseThrow(() -> new IllegalArgumentException("Disclosure not found"));
    }

    public boolean isDisclosureVisibleById(String id) {
        if (utils.isElementPresent(disclosuresTableBody)) {
            return utils.isElementPresent(disclosuresTableBody.findElement(
                    By.xpath(String.format("//td[contains(@class, 'DisclosureID')][text()='%s']", id))));
        } else {
            return false;
        }
    }

    public boolean isLinkVisibleInDisclosureTableColumn(String columnName) {
        columnName = columnName.replace(" ", "");
        return utils.isElementPresent(By.xpath(String.format("//td[contains(@class, '%s')]//a", columnName)));
    }

    public void linkFirstCustomerAs(String linkedAs) {
        waits.waitForElementToBeClickableAndClick(firstCustomerLinkedAsButton);
        utils.selectElementByVisibleText(customerLinkedAsDropdown, linkedAs);
        waits.waitForElementToBeClickableAndClick(popupSaveButton);
    }

    public List<String> getMainSubjectsOfDisclosures() {
        waits.waitForElementVisibility(By.xpath("//td[contains(@class,'MainSubject')]"));
        return mainSubjectsColumn.stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public void openFirstLinkedCustomer() {
        waits.waitForElementVisibility(customerTable);
        customerTable.findElement(By.xpath(".//tr[1]//td[contains(@class, 'NAME')]//a")).click();
    }

    public void waitForTabContentToLoad() {
        String tableProcessing = "//div[contains(@class, 'screenCellContent') and @style ='opacity: 1;']";
        try {
            waits.waitForElementVisibility(By.xpath(tableProcessing), 5);
        } catch (Exception ignored) {
        }
    }

    public String getAlertsStatusFromCurrentAlertsSection(String alertId) {
        waits.waitForElementVisibility(currentAlertsAlertIdentifierFilter);
        utils.fillTextField(currentAlertsAlertIdentifierFilter, alertId);
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(currentAlertsStatus, 30);
        return currentAlertsStatus.getText();
    }

    public void openAuditLog() {
        waits.waitForElementToBeClickableAndClick(auditHistory);
    }
}