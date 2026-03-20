package com.netreveal.pages.alertDetailsPages;

import org.openqa.selenium.By;
import org.openqa.selenium.InvalidArgumentException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.Collections;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

public class AlertDetailsWlmSwiftPage extends AlertDetailsPage<AlertDetailsWlmSwiftPage> {
    @FindBy(xpath = "//div[contains(@id,\"outerSection\")][contains(@id,\"MessageDetails\")]")
    private WebElement alertDetailsSection;

    @FindBy(xpath = "//a[contains(@id,\"AlertDetailsSWIFT\")][contains(@id,\"tab\")]")
    private WebElement alertDetailsTab;

    @FindBy(xpath = "//span[contains(@class, \"fieldspan\")][contains(@class, \"AlertID\")]")
    private WebElement alertsId;

    @FindBy(xpath = "//span[contains(@class, \"fieldspan\")][contains(@class, \"AssignedTo\")]")
    private WebElement assignedTo;

    @FindBy(xpath = "//span[contains(@class, \"fieldspan\")][contains(@class, \"Status\")]")
    private WebElement alertsStatus;

    @FindBy(xpath = "//a[contains(@id, \"Notes\")][contains(@id, \"tab\")]")
    private WebElement notesTab;

    @FindBy(xpath = "//span[contains(@id,\"Notes\")][contains(@id,\"AddNote\")]")
    private WebElement addNoteIcon;

    @FindBy(xpath = "//textarea[contains(@id,\"Note\")][contains(@id,\"AddNote\")]")
    private WebElement addNotePopupText;

    @FindBy(xpath = "//span[contains(@id,\"Note\")][text()=\"Save\"]")
    private WebElement saveNoteButton;

    @FindBy(xpath = "//table[contains(@id,\"Notes\")]//tbody")
    private WebElement notesTable;

    @FindBy(xpath = "//table[contains(@id,\"RelatedAlerts\")]//tbody")
    private WebElement relatedAlertsTable;

    @FindBy(xpath = "//table[contains(@id,\"AllMatches\")]//tbody")
    private WebElement allMatchesTable;

    @FindBy(xpath = "//div[contains(@id,\"outerSection\")][contains(@id,\"AllMatches_\")]")
    private WebElement allMatchesSection;

    @FindBy(xpath = "//a[contains(@id,\"AllMatches\")][contains(@id,\"tab\")]")
    private WebElement allMatchesTab;

    @FindBy(xpath = "//a[contains(@id,\"AuditLog\")][contains(@id,\"tab\")]")
    private WebElement auditLogTab;

    @FindBy(xpath = "//table[contains(@id,\"AuditLog\")]//tbody")
    private WebElement auditLogTable;

    @FindBy(id = "WLM_AllMatchesOutcome_Popup")
    private WebElement outcomeSection;

    @FindBy(xpath = "//textarea[contains(@id,'Outcome_Description')]")
    private WebElement outcomeTextBox;

    @FindBy(xpath = "//span[contains(@id,\"AllMatches\")][text()=\"Outcome\"]")
    private WebElement outcomeButton;

    @FindBy(xpath = "//select[@name =\"MATCH_OUTCOME\"]")
    private WebElement outcomeDropdown;

    @FindBy(xpath = "//span[contains(@id,\"AllMatches\")][text()=\"Save\"]")
    private WebElement outcomeSaveButton;

    @FindBy(xpath = "//span[contains(@id,\"AllMatches\")][text()=\"Exclude\"]")
    private WebElement excludeButton;

    @FindBy(xpath = "//span[contains(@class,\"fieldspan\")][contains(@class,\"CaseName\")]")
    private WebElement caseName;

    @FindBy(xpath = "//a[contains(@id,\"RelatedAlerts\")][contains(@id,\"tab\")]")
    private WebElement relatedAlertsTab;

    @FindBy(id = "WLM_AlertDetails_Toolbar_1EIM_Toolbar_Item_1684_button_120_spanicon")
    private WebElement toolbarCreateNewCaseButton;

    @FindBy(id = "WLM_AlertDetails_Toolbar_1EIM_Toolbar_Item_1683_button_150")
    private WebElement toolbarMyCases;

    @FindBy(id = "//div[contains(@id, 'processing')]")
    private WebElement wlmProcessing;

    @FindBy(xpath = "//div[contains(@id, 'screenPopupContainer')]")
    private WebElement screenPopupContainer;

    @FindBy(xpath = "//div[contains(@id, 'AlertDetailsAllMatches')]//thead[2]//tr[@role='row']")
    private WebElement allMatchesTableHead;

    @FindBy(xpath = "//a[contains(text(),'Confirm Review')]")
    private WebElement confirmReviewButton;

    @FindBy(xpath = "//a[text()='Next']")
    private WebElement nextButton;

    @FindBy(xpath = "(//div[contains(@id, 'AllMatches')]//table/tbody)[1]")
    private WebElement allMatchesTableBody;

    @FindBy(xpath = "//table[contains(@id, 'AuditLog') and ('listTable')]/tbody")
    private WebElement auditLogTableBody;

    @FindBy(xpath = "//span[contains(@class, 'close')]")
    private WebElement closeMatchExclusionPopupButton;

    @FindBy(xpath = "//a[contains(@title, 'Maximise')]")
    private WebElement maximiseButton;

    public static AlertDetailsWlmSwiftPage initAlertDetailsWlmSwiftPage() {
        return new AlertDetailsWlmSwiftPage().get();
    }

    @Override
    public String getAlertsId() {
        waits.waitForElementVisibility(alertsId);
        return alertsId.getText();
    }

    @Override
    public String getAlertsStatus() {
        waits.waitForElementVisibility(alertsStatus);
        return alertsStatus.getText();
    }

    @Override
    public void openAlertsCase() {
        waits.waitForElementVisibility(alertsId);
        if (utils.isElementPresent(caseName)) {
            caseName.click();
        }
    }

    public String getAssignedToValue() {
        waits.waitForElementVisibility(assignedTo);
        return assignedTo.getText();
    }

    @Override
    public String getOutcome(int rowNumber) {
        return null;
    }

    public void addNote(String note) {
        addNoteIcon.click();
        waits.waitForElementVisibility(addNotePopupText);
        addNotePopupText.sendKeys(note);
        saveNoteButton.click();
    }

    public boolean findProvidedNotesText(String text) {
        waits.waitForElementVisibility(notesTable);
        boolean found = false;
        int maxRows = notesTable.findElements(By.tagName("tr")).size();
        for (int i = 2; i <= maxRows; i++) {
            if (notesTable.findElement(By.xpath("./tr[" + i + "]/td[3]")).getText().contains(text)) {
                found = true;
                break;
            }
        }
        return found;
    }

    public boolean isKeyActionButtonDisplayedOnTopSection(String buttonText) {
        waits.waitForElementVisibility(topKeyActionsSection);
        try {
            return utils.isElementPresent(topKeyActionsSection.findElement(By.linkText(buttonText)));
        } catch (Exception e) {
            return false;
        }
    }

    @Override
    public boolean isButtonOnToolbarVisible(String buttonName) {
        boolean isVisible;
        switch (buttonName) {
            case "Create New Case button":
                isVisible = utils.isElementPresent(toolbarCreateNewCaseButton);
                break;
            case "My Cases button":
                isVisible = utils.isElementPresent(toolbarMyCases);
                break;
            default:
                System.out.println("Toolbar button not found");
                throw new IllegalArgumentException();
        }
        return isVisible;
    }

    @Override
    public boolean isElementPresent(String element) {
        boolean isPresent = false;
        element = element.toLowerCase();
        switch (element) {
            case "outcome":
                maximizeSection("All Matches Section");
                isPresent = utils.isElementPresent(outcomeButton);
                break;
            case "exclude":
                maximizeSection("All Matches Section");
                isPresent = utils.isElementPresent(excludeButton);
                break;
            case "add note icon":
                maximizeSection("All Matches Section");
                isPresent = utils.isElementPresent(addNoteIcon);
                break;
            case "outcome section":
                isPresent = utils.isElementPresent(outcomeSection);
                break;
            case "bottom key action section":
                isPresent = utils.isElementPresent(bottomKeyActionsSection);
                break;
            default:
                System.out.println("Available buttons: Outcome, Exclude, Add Note");
        }
        return isPresent;
    }

    @Override
    public boolean isTabPresent(String tabName) {
        boolean isVisible;
        switch (tabName) {
            case "Related Alerts":
                isVisible = utils.isElementPresent(relatedAlertsTab);
                break;
            default:
                System.out.println("Tab name not found");
                throw new IllegalArgumentException();
        }
        return isVisible;
    }

    @Override
    public List<WebElement> getRelatedAlerts() {
        waits.waitForElementVisibility(relatedAlertsTable);
        return relatedAlertsTable.findElements(By.tagName("tr"));
    }

    public List<String> getOutcomeOptions() {
        Select select = new Select(outcomeDropdown);
        return select.getOptions()
                .stream()
                .map(WebElement::getText)
                .map(option -> option.replace("–", "-").trim())
                .collect(Collectors.toList());
    }

    @Override
    public void maximizeSection(String section) {
        section = section.toLowerCase();
        switch (section) {
            case "all matches section":
                utils.maximiseSection(allMatchesSection);
                break;
            case "top key section":
                utils.maximiseSection(topKeyActionsSection);
                break;
            case "alert details section":
                utils.maximiseSection(alertDetailsSection);
                break;
            default:
                throw new InvalidArgumentException("Can't find section to maximize");
        }
    }

    @Override
    public int getNumberOfMatches() {
        return allMatchesTable.findElements(By.tagName("tr")).size();
    }

    @Override
    public void setOutcome(String outcome, String comment) {
        waits.waitForElementToBeClickable(outcomeDropdown);
        utils.selectElementByVisibleText(outcomeDropdown, outcome);
        utils.fillTextField(outcomeTextBox, comment);
        waits.waitForElementToBeClickableAndClick(outcomeSaveButton);
    }

    @Override
    public String getCompleteSwiftMessage() {
        return null;
    }

    @Override
    public void pickWatchlistEntry(int rowNumber) {
        waits.waitForElementVisibility(allMatchesTable);
        List<WebElement> watchlistEntriesIds = allMatchesTable.findElements(By.xpath("./tr//td"
                + "[contains(@class, \"MATCH_ROW_ID\")]/a"));
        waits.waitForElementToBeClickable(watchlistEntriesIds.get(rowNumber));
        watchlistEntriesIds.get(rowNumber).click();
    }

    public boolean areReasonInAuditLog(List<String> expectedReasons) {
        waits.waitForElementVisibility(auditLogTable);
        List<String> auditLogReasons = auditLogTable.findElements(By.xpath("./tr[(td[@class=\"cell_EIM_AuditAction_1\"]"
                + " = \"Outcome\")]//td[@class=\"cell_EIM_AuditReason_1\"]")).stream()
                .map(WebElement::getText)
                .map(reason -> reason.replace("–", "-").trim())
                .collect(Collectors.toList());
        Collections.reverse(auditLogReasons);
        return expectedReasons.equals(auditLogReasons);
    }

    public boolean areOutcomesInAllMatches(List<String> outcomesList) {
        waits.waitForElementVisibility(allMatchesTable);
        return allMatchesTable.findElements(By.xpath("//td[contains(@class,'MATCH_OUTCOME')]"
                + "[not(contains(@class,'DESC'))]")).stream()
                .map(WebElement::getText)
                .map(outcome -> outcome.replace("–", "-").trim())
                .collect(Collectors.toList())
                .equals(outcomesList);
    }

    public boolean isAnyOutcomeProvided() {
        maximizeSection("All Matches Section");
        waits.waitForElementVisibility(By.xpath("//td[contains(@class, \"MATCH_OUTCOME\")]"));
        return !driver.findElements(By.xpath("//td[contains(@class, \"MATCH_OUTCOME\")][text()]")).isEmpty();
    }

    public void waitForWlmProcessing() {
        try {
            waits.waitForElementVisibility(wlmProcessing, 10);
            waits.waitForElementInvisibility(wlmProcessing);
        } catch (Exception ignored) {
        }
    }

    public void waitForProcessing() {
        try {
            waits.waitForElementVisibility(getProcessing(), 10);
            waits.waitForElementInvisibility(getProcessing());
        } catch (Exception ignored) {
        }
    }

    public List<WebElement> getListOfMatchDataFieldValue() {
        utils.maximiseSection(allMatchesSection);
        waits.waitForElementVisibility(allMatchesTable);
        return allMatchesTable.findElements(By.xpath(".//td[contains(@class, \"MATCH_DATA\")]"));
    }

    public List<WebElement> getRowsOfAllMatchesTable() {
        utils.maximiseSection(allMatchesSection);
        waits.waitForElementVisibility(allMatchesTable);
        return allMatchesTable.findElements(By.tagName("tr"));
    }

    public WebElement getAllMatchesTable() {
        waits.waitForElementVisibility(allMatchesTable);
        return allMatchesTable;
    }

    public WebElement getAllMatchesTableHead() {
        waits.waitForElementVisibility(allMatchesTableHead);
        return allMatchesTableHead;
    }

    public void openFirstMatchExclusionPopup() {
        if (utils.isElementPresent(maximiseButton)) {
            maximiseButton.click();
        }
        waits.waitForElementVisibility(By.className("popupImg"));
        allMatchesTable.findElements(By.className("popupImg")).get(1).click();
        waits.waitForElementVisibility(screenPopupContainer);
    }

    public List<Map<String, String>> getCommonRowsInMatchTable(List<Map<String, String>> expected) {
        waitForWlmProcessing();
        waits.waitForElementVisibility(allMatchesTable);
        List<Map<String, String>> matchesTable = utils.getMapsFromTable(allMatchesTable, allMatchesTableHead);
        return utils.getCommonRowsFromTwoMapLists(matchesTable, expected);
    }

    public List<Map<String, String>> getCommonRowsInMatchExclusionPopup(List<Map<String, String>> expected)
            throws InterruptedException {
        waits.waitForElementVisibility(screenPopupContainer);
        Thread.sleep(5000);
        List<Map<String, String>> popupTableAsMaps = utils.getMapsFromTable(
                screenPopupContainer.findElement(By.xpath(".//table//tbody")),
                screenPopupContainer.findElement(By.xpath(".//table//tr")));
        return utils.getCommonRowsFromTwoMapLists(popupTableAsMaps, expected);
    }

    public String getKeyActionsSectionHeader() {
        waits.waitForElementVisibility(topKeyActionsSection);
        return getKeyActionsSection().findElement(By.xpath(".//a[contains(@id,'KeyActions_Sepa')]")).getText();
    }

    public void confirmReview() {
        if (utils.isElementPresent(confirmReviewButton)) {
            confirmReviewButton.click();
        }
    }

    public String getActionValueFromLatestAuditLogEntry() {
        waits.waitForElementVisibility(auditLogTable);
        return auditLogTable.findElement(By.xpath("//tr[contains(@id,'row0')]/td[contains(@class,'Action')]"
                + "[not(contains(@class,'Date'))]")).getText();
    }

    public String getFromStatusValueFromLatestAuditLogEntry() {
        waits.waitForElementVisibility(auditLogTable);
        return auditLogTable.findElement(By.xpath("//tr[contains(@id,'row0')]/td[contains(@class,'FromStatus')]"))
                .getText();
    }

    public String getToStatusValueFromLatestAuditLogEntry() {
        waits.waitForElementVisibility(auditLogTable);
        return auditLogTable.findElement(By.xpath("//tr[contains(@id,'row0')]/td[contains(@class,'ToStatus')]"))
                .getText();
    }

    public String getReasonValueFromLatestAuditLogEntry() {
        waits.waitForElementVisibility(auditLogTable);
        return auditLogTable.findElement(By.xpath("//tr[contains(@id,'row0')]/td[contains(@class,'Reason')]"))
                .getText();
    }

    public List<String> getAuditLogComments() {
        waits.waitForElementVisibility(auditLogTable);
        List<String> audiLogComments = utils.getListOfWebElementText(
                auditLogTable.findElements(By.xpath(".//td[contains(@class, 'AuditComment')]")));
        while (utils.isElementPresent(nextButton)) {
            nextButton.click();
            waitForProcessing();
            audiLogComments.addAll(utils.getListOfWebElementText(
                    auditLogTable.findElements(By.xpath(".//td[contains(@class, 'AuditComment')]"))));
        }
        return audiLogComments;
    }

    public void confirmReviewForAllMatches() {
        waits.waitForElementVisibility(allMatchesTableBody);
        while (!allMatchesTable.findElements(By.xpath(".//a[contains(text(),'Confirm Review')]")).isEmpty()) {
            allMatchesTable.findElement(By.linkText("Confirm Review")).click();
            utils.waitForTableProcessingToFinish();
        }
    }

    private void waitForTabContentToLoad() {
        String tableProcessing = "//div[contains(@class, 'screenCellContent') and @style ='opacity: 1;']";
        try {
            waits.waitForElementVisibility(By.xpath(tableProcessing), 5);
        } catch (Exception ignored) {
        }
    }

    public List<Map<String, String>> getCommonRowsInAuditLogTable(List<Map<String, String>> expected) {
        openTab("Audit Log");
        waitForTabContentToLoad();
        waits.waitForElementVisibility(auditLogTableBody);
        List<Map<String, String>> matchesTable = utils.getMapsFromTable(auditLogTableBody,
                auditLogTableBody.findElement(By.xpath(".//tr[contains(@id, 'Header')]")));
        return utils.getCommonRowsFromTwoMapLists(matchesTable, expected);
    }

    public List<String> getListOfOutcomes() {
        openTab("All Matches");
        waits.waitForElementVisibility(allMatchesTable);
        return allMatchesTable.findElements(
                By.xpath(".//td[@class=' MATCH_OUTCOME'][text()=not(*)]"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<String> getListOfOutcomeDropdownOptions() {
        return utils.getDropdownOptionsAsStrings(outcomeDropdown);
    }

    public void closeMatchExclusionPopup() {
        if (utils.isElementPresent(closeMatchExclusionPopupButton)) {
            closeMatchExclusionPopupButton.click();
        }
    }
}