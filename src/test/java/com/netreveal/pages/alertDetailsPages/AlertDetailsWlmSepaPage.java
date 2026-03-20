package com.netreveal.pages.alertDetailsPages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

public class AlertDetailsWlmSepaPage extends AlertDetailsPage<AlertDetailsWlmSepaPage> {
    @FindBy(xpath = "(//div[contains(@id, 'AllMatches')]//table/tbody)[1]")
    private WebElement allMatchesTableBody;

    @FindBy(xpath = "//div[contains(@id,'outerSectionW') and contains(@id,'WatchRecord')]")
    private WebElement watchRecordInformationEntrySection;

    @FindBy(xpath = "//input[@name='ALERT_IDENTIFIER']")
    private WebElement alertId;

    @FindBy(xpath = "//input[@name='STATUS_RESOURCE_KEY']/parent::span")
    private WebElement alertStatus;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id, 'KeyActions_Sepa')]"
            + "[not(contains(@id, 'Sepa_1'))]")
    private WebElement primaryKeyActionsSection;

    @FindBy(xpath = "(//div[contains(@id, 'AllMatches')]//table/thead)[2]")
    private WebElement allMatchesTableHead;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id, 'KeyActions_Sepa_1')]")
    private WebElement bottomKeyActionsSection;

    @FindBy(xpath = "//span[contains(@class, 'Complete')]")
    private WebElement completeSwiftMessage;

    @FindBy(xpath = "//tr//td[contains(@class, 'ROW_KEY')]/a")
    private WebElement watchlistEntryIdKey;

    @FindBy(xpath = "//tr//td[contains(@class, 'ROW_ID')]/a")
    private WebElement watchlistEntryId;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_WLMCSS_Alert_CreatedOn_v47_1 ')]")
    private WebElement createdOn;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_WLMCSS_Alert_CreatedOn_v47_1 ')]/input")
    private WebElement createdOnInput;

    @FindBy(xpath = "//span[contains(@class, 'fieldspan_WLM_AlertDetails_CreatedOn')]")
    private WebElement createdOnTss;

    @FindBy(xpath = "//a[contains(@id, 'CreateTaskButton')]")
    private WebElement createNewTaskButton;

    @FindBy(xpath = "//div[contains(@id, 'outerSectionNORDWLM_AlertDetailsAllMatches_EimInt_v46')]"
            + "/ul/li/a[@title = 'Minimise']")
    private WebElement minimiseButton;

    @FindBy(xpath = "//a[contains(text(), 'Parsed')]")
    private WebElement parsedFieldsTabLink;

    @FindBy(xpath = "//table[contains(@class, 'map-table')]/tbody")
    private WebElement parsedFieldsTable;

    @FindBy(xpath = "//div[contains(@id, 'outerSectionNORDWLM_AlertDetailsAllMatches_EimInt_v46')]"
            + "/ul/li/a[@title = 'Maximise']")
    private WebElement allMatchesSectionMaximiseButton;

    @FindBy(xpath = "//div[contains(@id, 'outerSectionNORDWLM_AlertDetailsAllMatches_EimInt_v46')]"
            + "/ul/li/a[@title = 'Minimise']")
    private WebElement allMatchesSectionMinimiseButton;

    @FindBy(xpath = "//select[contains(@id, 'AllMatchesOutcome')]")
    private WebElement outcomeDropdown;

    @FindBy(xpath = "//textarea[contains(@id, 'Comment')]")
    private WebElement commentField;

    @FindBy(xpath = "//span[contains(@id, 'AllMatchesOutcome_Save')]")
    private WebElement saveButtonFromOutcomeSectiton;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id, 'CompleteSWIFTMessage')]")
    private WebElement completeSwiftmessageSection;

    @FindBy(xpath = "//div[contains(@id, 'MessageInfo')]//div[@class = 'sectionContent']")
    private WebElement parsedFieldsSection;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id, 'AllMatchesOutcome')]")
    private WebElement outcomeSection;

    @FindBy(xpath = "//table[contains(@id,'AllMatches')]/tbody")
    private WebElement allMatchesTable;

    @FindBy(xpath = "//textarea[contains(@id,'Outcome_Description')]")
    private WebElement outcomeTextBox;

    @FindBy(xpath = "//span[contains(@id,'AllMatches')][text()='Save']")
    private WebElement outcomeSaveButton;

    @FindBy(xpath = "//div[contains(@class,'warning')]")
    private WebElement warning;

    @FindBy(xpath = "//table[contains(@id,\"AuditLog\")]//tbody")
    private WebElement auditLogTable;

    @FindBy(id = "WLM_AllMatchesOutcome_Popup")
    private WebElement outcomePopup;

    @FindBy(xpath = "//span[contains(@id,\"AllMatches\")][text()=\"Outcome\"]")
    private WebElement outcomeButton;

    @FindBy(xpath = "//div[contains(@id,'outerSection') and contains (@id,'CPL_TransactionRecord')]"
            + "//span[@class='pairRight fieldspan_NORDWLM_CPL_Comment ']")
    private WebElement originallyBlockedPaymentComment;

    @FindBy(xpath = "//div[contains(@id,'outerSection') and contains (@id,'CPL_TransactionRecord')]"
            + "//span[@class='pairRight fieldspan_NORDWLM__CPL_InfoMassage noLabel ']")
    private WebElement originallyBlockedPaymentMessage;

    @FindBy(xpath = "//table[contains(@id,'MessageDetails')]/tbody")
    private WebElement messageDetailsTableBody;

    @FindBy(xpath = "(//span[contains(@class, 'MessageID')])[2]")
    private WebElement alertDetailsTabMessageId;

    @FindBy(xpath = "//table[contains(@id, 'AuditLog') and ('listTable')]/tbody")
    private WebElement auditLogTableBody;

    @FindBy(xpath = "//textarea[contains(@class, 'defaultMemo')][1]")
    private  WebElement firstRowComment;

    public static AlertDetailsWlmSepaPage initAlertDetailsWlmSepaPage() {
        return new AlertDetailsWlmSepaPage().get();
    }

    public List<String> getListOfWatchRecordInformationEntrySectionGeneralDataFields() {
        return watchRecordInformationEntrySection.findElements(By.xpath(".//span[contains(@class,'pairLeft')]"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<String> getListOfWatchRecordInformationEntrySectionSpecificDataFields() {
        return watchRecordInformationEntrySection.findElements(By.xpath(".//span[contains(@class, 'pairRight')]//th"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public String getWatchlistId() {
        waits.waitForElementVisibility(watchlistEntryId);
        return watchlistEntryId.getText();
    }

    public String getWatchlistIdKey() {
        waits.waitForElementVisibility(watchlistEntryIdKey);
        return watchlistEntryIdKey.getText();
    }

    public String getCreatedOn() {
        return createdOn.getText();
    }

    public String getCreatedOnTss() {
        return createdOnTss.getText();
    }

    public List<String> getListOfPrimaryKeyActions() {
        By xpath = By.xpath("(//div[contains(@class, 'collapsibleButtons full')])[1]");
        Actions action = new Actions(driver);
        action.moveToElement(driver.findElement(xpath),100,0).perform();
        return primaryKeyActionsSection.findElements(By.xpath(".//span"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<String> getListOfBottomKeyActions() {
        return bottomKeyActionsSection.findElements(By.xpath(".//span"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<String> getListOfParsedFieldKeys() {
        return parsedFieldsSection.findElements(By.xpath(".//td[@class = 'map-table-key-cell']"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<String> getListOfParsedFieldValues() {
        return parsedFieldsSection.findElements(By.xpath(".//td[@class = 'map-table-key-cell']"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<WebElement> getListOfOutcomeSectionDropdowns() {
        return outcomeSection.findElements(By.xpath(".//select"));
    }

    public List<String> getListOfOutcomeSectionButtons() {
        return outcomeSection.findElements(By.xpath(".//span[not(contains(@class, 'pair'))]"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<WebElement> getListOfOutcomeSectionTextareas() {
        return outcomeSection.findElements(By.xpath(".//textarea"));
    }

    public boolean isColumnPresentInAllMatchesTable(String columnName) {
        return utils.isElementPresent(By.xpath("//div[contains(@id, 'AllMatches') and contains(@id, "
                + "'interactiveListTable')]//div[text()='" + columnName + "']"));
    }

    @Override
    public String getCompleteSwiftMessage() {
        waits.waitForElementVisibility(completeSwiftmessageSection);
        return completeSwiftmessageSection.findElement(By.xpath(".//span")).getText();
    }

    @Override
    public void addNote(String note) {
    }

    @Override
    public boolean isButtonOnToolbarVisible(String buttonName) {
        return false;
    }

    @Override
    public boolean isTabPresent(String tabName) {
        return utils.isElementPresent(By.xpath("//a[contains(text(), '" + tabName + "')]"));
    }

    @Override
    public boolean isElementPresent(String element) {
        return false;
    }

    @Override
    public boolean findProvidedNotesText(String text) {
        return false;
    }

    @Override
    public List<WebElement> getRelatedAlerts() {
        return null;
    }

    @Override
    public String getAlertsId() {
        openTab("Alert Details");
        return alertId.getText();
    }

    @Override
    public String getAlertsStatus() {
        openTab("Alert Details");
        return alertStatus.getText();
    }

    @Override
    public String getAssignedToValue() {
        return null;
    }

    @Override
    public void maximizeSection(String sectionCaption) throws InterruptedException {
        utils.maximiseSection(sectionCaption);
    }

    @Override
    public void openAlertsCase() {
    }

    public void clickNewTaskButton() throws InterruptedException {
        maximizeSection("All Matches");
        waits.waitForElementToBeClickableAndClick(createNewTaskButton);
    }

    @Override
    public void setOutcome(String outcome, String comment) {
        waits.waitForElementToBeClickableAndClick(outcomeDropdown);
        utils.selectElementByPartOfVisibleText(outcomeDropdown, outcome);
        utils.fillTextField(outcomeTextBox, comment);
        waits.waitForElementToBeClickableAndClick(outcomeSaveButton);
    }

    public void setOutcome(String option) {
        waits.waitForElementToBeClickable(outcomeDropdown);
        utils.selectElementByVisibleText(outcomeDropdown, option);
    }

    @Override
    public String getOutcome(int rowNumber) {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(allMatchesTableBody);
        WebElement cell = allMatchesTableBody.findElement(By.xpath(".//tr["
                + (rowNumber + 1) + "]//td[@class = ' MATCH_OUTCOME']"));
        waits.waitForElementVisibility(cell);
        return cell.getText();
    }

    @Override
    public void pickWatchlistEntry(int rowNumber) {
        waits.waitForElementVisibility(allMatchesTableBody);
        List<WebElement> watchlistEntriesIds = allMatchesTableBody.findElements(By.xpath(".//tr//td"
                + "[contains(@class, \"MATCH_ROW_ID\")]/a"));
        waits.waitForElementToBeClickableAndClick(watchlistEntriesIds.get(rowNumber));
    }

    @Override
    public int getNumberOfMatches() {
        return allMatchesTableBody.findElements(By.tagName("tr")).size();
    }

    public String getOriginallyBlockedPaymentComment() {
        return originallyBlockedPaymentComment.getText();
    }

    public String getOriginallyBlockedPaymentMessage() {
        return originallyBlockedPaymentMessage.getText();
    }

    public List<String> getListOfOutcomes() {
        openTab("All Matches");
        waits.waitForElementVisibility(allMatchesTable);
        return allMatchesTable.findElements(
                By.xpath(".//td[@class=' MATCH_OUTCOME'][text()=not(*)]"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<Map<String, String>> getCommonRowsInAuditLogTable(List<Map<String, String>> expected) {
        openTab("Audit Log");
        waitForTabContentToLoad();
        waits.waitForElementVisibility(auditLogTableBody);
        List<Map<String, String>> matchesTable = utils.getMapsFromTable(auditLogTableBody,
                auditLogTableBody.findElement(By.xpath(".//tr[contains(@id, 'Header')]")));
        return utils.getCommonRowsFromTwoMapLists(matchesTable, expected);
    }

    private void waitForTabContentToLoad() {
        String tableProcessing = "//div[contains(@class, 'screenCellContent') and @style ='opacity: 1;']";
        try {
            waits.waitForElementVisibility(By.xpath(tableProcessing), 5);
        } catch (Exception ignored) {
        }
    }

    public Map<String, String> getHighlightedParsedFieldsAsMap() {
        Map<String, String> parsedFields = new HashMap<>();
        List<WebElement> highlightedRows = getHighlightedRowsFromParsedFields();
        for (WebElement row : highlightedRows) {
            parsedFields.put(row.findElement(By.xpath(".//td[1]")).getText(),
                    getHighlightedValueFromParsedField(row.findElement(By.xpath(".//td[2]"))));
        }
        return parsedFields;
    }

    private String getHighlightedValueFromParsedField(WebElement cell) {
        return cell.findElements(By.xpath(".//span[contains(@class, 'H')]")).stream()
                .map(WebElement::getText)
                .collect(Collectors.joining(" "));
    }

    private List<WebElement> getHighlightedRowsFromParsedFields() {
        waits.waitForElementVisibility(parsedFieldsTable);
        return parsedFieldsTable.findElements(By.xpath(".//tr[td/span[contains(@class, 'H')]]"));
    }

    public void fillCommentField(String text) {
        waits.waitForElementToBeClickable(commentField);
        utils.fillTextField(commentField, text);
    }

    public void clickSaveButtonInOutcomeSection() {
        waits.waitForElementToBeClickableAndClick(saveButtonFromOutcomeSectiton);
    }

    public List<String> getHighlightedAllMatches() throws InterruptedException {
        maximizeSection("All Matches");
        waits.waitForElementToBeClickable(allMatchesSectionMinimiseButton);
        return allMatchesTableBody.findElements(By.xpath(".//td[contains(@class, 'MATCH_DATA')]/span"))
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }

    public List<String> getHighlightedTextInCompleteSwiftMessage() {
        waits.waitForElementVisibility(completeSwiftMessage);
        return completeSwiftMessage.findElements(By.xpath(".//span"))
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }

    public String getWarningText() {
        waits.waitForElementVisibility(warning);
        return warning.getText();
    }

    public void pickFirstMatchWithGivenWatchlistEntryId(int id) {
        waits.waitForElementVisibility(allMatchesTable);
        allMatchesTable.findElement(By.xpath("(.//td[contains(@class,'MATCH_ROW_ID')]/a[text()=" + id + "])[1]"))
                .click();
    }

    public void confirmReviewForFirstMatch() {
        waits.waitForElementVisibility(allMatchesTable);
        allMatchesTable.findElement(By.xpath("(.//a[contains(text(),'Confirm Review')])[1]")).click();
    }

    public void confirmReviewForAllMatches() {
        waits.waitForElementVisibility(allMatchesTableBody);
        while (!allMatchesTable.findElements(By.xpath(".//a[contains(text(),'Confirm Review')]")).isEmpty()) {
            allMatchesTable.findElement(By.linkText("Confirm Review")).click();
            utils.waitForTableProcessingToFinish();
        }
    }

    public String getKeyActionsSectionHeader() {
        waits.waitForElementVisibility(topKeyActionsSection);
        return getKeyActionsSection().findElement(By.xpath(".//a[contains(@id,'KeyActions_Sepa')]")).getText();
    }

    public String getActionValueFromLatestAuditLogEntry() {
        waits.waitForElementVisibility(auditLogTable);
        return auditLogTable.findElement(By.xpath("//tr[contains(@id,'row')]/td[contains(@class,'Action')]"
                    + "[not(contains(@class,'Date'))]")).getText();
    }

    public String getActionValueFromLatestAuditLogEntry2() {
        waits.waitForElementVisibility(auditLogTable);
        return auditLogTable.findElement(By.xpath("//tr[contains(@id,'row')]/td[contains(@class,'Action')]"
                + "[not(contains(@class,'Date'))]")).getText();
    }

    public String getFromStatusValueFromLatestAuditLogEntry() {
        waits.waitForElementVisibility(auditLogTable);
        return auditLogTable.findElement(By.xpath("//tr[contains(@id,'row0')]/td[contains(@class,'FromStatus')]"))
                .getText();
    }

    public String getFromStatusValueFromLatestAuditLogEntry2() {
        waits.waitForElementVisibility(auditLogTable);
        return auditLogTable.findElement(By.xpath("//tr[contains(@id,'row2')]/td[contains(@class,'FromStatus')]"))
                .getText();
    }

    public String getToStatusValueFromLatestAuditLogEntry() {
        waits.waitForElementVisibility(auditLogTable);
        return auditLogTable.findElement(By.xpath("//tr[contains(@id,'row0')]/td[contains(@class,'ToStatus')]"))
                .getText();
    }

    public String getToStatusValueFromLatestAuditLogEntry2() {
        waits.waitForElementVisibility(auditLogTable);
        return auditLogTable.findElement(By.xpath("//tr[contains(@id,'row2')]/td[contains(@class,'ToStatus')]"))
                .getText();
    }

    public String getReasonValueFromLatestAuditLogEntry() {
        waits.waitForElementVisibility(auditLogTable);
        return auditLogTable.findElement(By.xpath("//tr[contains(@id,'row0')]/td[contains(@class,'Reason')]"))
                .getText();
    }

    public boolean isParsedFieldsSectionDisplayedAndMaximised() {
        waits.waitForElementVisibility(primaryKeyActionsSection);
        WebElement parsedFieldsSectionMaximised = parsedFieldsSection.findElement(By.xpath(
                "./ancestor::div//a[@title='Minimise']"));
        return utils.isElementPresent(parsedFieldsSectionMaximised);
    }

    public List<Map<String, String>> getCommonRowsInMessageDetails(List<Map<String, String>> expected) {
        waits.waitForElementVisibility(messageDetailsTableBody);
        List<Map<String, String>> msgDetailsTableRows = utils.getMapsFromTable(messageDetailsTableBody,
                messageDetailsTableBody.findElement(By.xpath(".//tr[contains(@id, 'Header')]")));
        return utils.getCommonRowsFromTwoMapLists(msgDetailsTableRows, expected);
    }

    public String getAlertDetailsTabMessageId() {
        waits.waitForElementVisibility(alertDetailsTabMessageId);
        return alertDetailsTabMessageId.getText().trim();
    }

    public void clickOnConfirmReviewForFirstTypeMatch(String matchType) {
        matchType = matchType.toLowerCase();
        if (matchType.equals("sanction")) {
            By xpath = By.xpath("(//td[contains(@class, 'MATCH_REASON_NAME') and contains(text(), 'sanc')]"
                    + "/following-sibling::td/a[text() = 'Confirm Review'])[1]");
            waits.waitForElementToBeClickableAndClick(xpath);
        } else if (matchType.equals("fraud")) {
            By xpath = By.xpath("(//td[contains(@class, 'MATCH_REASON_NAME') and contains(text(), 'fraud')]"
                    + "/following-sibling::td/a[text() = 'Confirm Review'])[1]");
            waits.waitForElementToBeClickableAndClick(xpath);
        }
    }

    public void clickOnConfirmReviewForFirstSanctionMatch() {
        By xpath = By.xpath("(//td[contains(@class, 'MATCH_REASON_NAME') and contains(text(), 'sanc')]"
                + "/following-sibling::td/a[text() = 'Confirm Review'])[1]");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public void clickOnConfirmReviewForFirstFraudMatch() {
        By xpath = By.xpath("(//td[contains(@class, 'MATCH_REASON_NAME') and contains(text(), 'fraud')]"
                + "/following-sibling::td/a[text() = 'Confirm Review'])[1]");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public List<String> getListOfAllMatchesValuesFromColumn(String columnName) {
        waits.waitForElementVisibility(allMatchesTable);
        int index = Integer.parseInt(driver.findElement(By.xpath("//th/div[contains(text(), '" + columnName
                + "')]//ancestor::th")).getAttribute("data-column-index"));
        return allMatchesTable.findElements(By.xpath("./tr/td[" + (index + 1) + "]"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public Map<String, String> getParsedFieldsAndValues() {
        Map<String, String> parsedFieldsAndValues = new HashMap<>();
        List<WebElement> rows = getParsedFieldsRows();
        for (WebElement row : rows) {
            parsedFieldsAndValues.put(row.findElement(By.xpath(".//td[1]")).getText(),
                    row.findElement(By.xpath(".//td[2]")).getText());
        }
        return parsedFieldsAndValues;
    }

    private List<WebElement> getParsedFieldsRows() {
        waits.waitForElementVisibility(parsedFieldsTable);
        return parsedFieldsTable.findElements(By.xpath("./tr"));
    }

    public List<String> getListOfOutcomeDropdownOptions() {
        return utils.getDropdownOptionsAsStrings(outcomeDropdown);
    }

    public String getFirstRowComment() {
        return driver.findElement(By.xpath("//textarea[contains(@class, 'defaultMemo')][1]")).getText();
    }
}