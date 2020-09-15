package com.netreveal.pages.alertDetailsPages;

import com.netreveal.support.Utils;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

public class AlertDetailsWlmSepaPage extends AlertDetailsPage<AlertDetailsWlmSepaPage> {

    @FindBy(xpath = "//div[contains(@id,'outerSectionW') and contains(@id,'WatchRecord')]")
    private WebElement watchRecordInformationEntrySection;

    @FindBy(xpath = "//input[@name='ALERT_IDENTIFIER']")
    private WebElement alertId;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id, 'KeyActions_Sepa')]"
            + "[not(contains(@id, 'Sepa_1'))]")
    private WebElement primaryKeyActionsSection;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id, 'KeyActions_Sepa_1')]")
    private WebElement bottomKeyActionsSection;

    @FindBy(xpath = "//a[contains(@id, 'CreateTaskButton')]")
    private WebElement createNewTaskButton;

    @FindBy(xpath = "//div[contains(@id, 'outerSectionNORDWLM_AlertDetailsAllMatches_EimInt_v46')]"
            + "/ul/li/a[@title = 'Maximise']")
    private WebElement allMatchesSectionMaximiseButton;

    @FindBy(xpath = "//div[contains(@id, 'outerSectionNORDWLM_AlertDetailsAllMatches_EimInt_v46')]"
            + "/ul/li/a[@title = 'Minimise']")
    private WebElement allMatchesSectionMinimiseButton;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id, 'CompleteSWIFTMessage')]")
    private WebElement completeSwiftmessageSection;

    @FindBy(xpath = "//div[contains(@id, 'MessageInfo')]//div[@class = 'sectionContent']")
    private WebElement parsedFieldsSection;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id, 'AllMatchesOutcome')]")
    private WebElement outcomeSection;

    @FindBy(xpath = "//div[contains(@id, 'AllMatches') and contains(@id, 'interactiveListTable')]")
    private WebElement allMatchesTable;

    @FindBy(xpath = "//div[contains(@id, 'AllMatches') and contains(@id, 'interactiveListTable')]//tbody")
    private WebElement allMatchesTableBody;

    @FindBy(id = "WLM_AllMatchesOutcome_Popup")
    private WebElement outcomePopup;

    @FindBy(xpath = "//textarea[contains(@id,'Outcome_Description')]")
    private WebElement outcomeTextBox;

    @FindBy(xpath = "//span[contains(@id,\"AllMatches\")][text()=\"Outcome\"]")
    private WebElement outcomeButton;

    @FindBy(xpath = "//select[@name =\"MATCH_OUTCOME\"]")
    private WebElement outcomeDropdown;

    @FindBy(xpath = "//span[contains(@id,\"AllMatches\")][text()=\"Save\"]")
    private WebElement outcomeSaveButton;

    @FindBy(xpath = "//div[contains(@id,'outerSection') and contains (@id,'CPL_TransactionRecord')]"
            + "//span[@class='pairRight fieldspan_NORDWLM_CPL_Comment ']")
    private WebElement originallyBlockedPaymentComment;

    @FindBy(xpath = "//div[contains(@id,'outerSection') and contains (@id,'CPL_TransactionRecord')]"
            + "//span[@class='pairRight fieldspan_NORDWLM__CPL_InfoMassage noLabel ']")
    private WebElement originallyBlockedPaymentMessage;

    @FindBy(xpath = "//table[contains(@id, 'AuditLog') and ('listTable')]/tbody")
    private WebElement auditLogTableBody;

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

    public List<WebElement> getListOfPrimaryKeyActions() {
        return primaryKeyActionsSection.findElements(By.xpath(".//span"));
    }

    public List<WebElement> getListOfBottomKeyActions() {
        return bottomKeyActionsSection.findElements(By.xpath(".//span"));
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
        return null;
    }

    @Override
    public String getAssignedToValue() {
        return null;
    }

    @Override
    public void maximizeSection(String sectionCaption) {
        utils.maximiseSection(sectionCaption);
    }

    @Override
    public void openAlertsCase() {
    }

    public void clickNewTaskButton() {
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
        List<Map<String, String>> matchesTable = Utils.getMapsFromTable(auditLogTableBody,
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
}