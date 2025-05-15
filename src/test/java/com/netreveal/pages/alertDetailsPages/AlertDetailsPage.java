package com.netreveal.pages.alertDetailsPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import static com.netreveal.support.ScenarioDataContainer.Property.*;
import static com.util.Config.getCurrentIterationNumber;
import static com.util.Config.getIsCurrentIterationDelta;

public abstract class AlertDetailsPage<T extends AlertDetailsPage<T>> extends CommonNetRevealPage<T> {

    @FindBy(xpath = "//div[contains(@class, 'dataTables_processing')]")
    private WebElement tableProcessing;

    @FindBy(xpath = "//span[contains(@id,'LinkToCase')]//img")
    private WebElement linkAlertToCaseIcon;

    @FindBy(xpath = "(//div[contains(@id,'outerSection')][contains(@id,'Key')])[1]")
    WebElement topKeyActionsSection;

    @FindBy(xpath = "(//div[contains(@id,'outerSection')][contains(@id,'Key')])[2]")
    WebElement bottomKeyActionsSection;

    @FindBy(xpath = "//a[@title='Save' and not(contains(@class, 'disabledButton'))]")
    private WebElement saveButtonEnabled;

    @FindBy(xpath = "//a[@title='Save' and contains(@class, 'disabledButton')]")
    private WebElement saveButtonDisabled;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id, 'KeyAction')]")
    private WebElement keyActionSection;

    @FindBy(xpath = "//div[contains(@id, 'AlertDetailsAllMatches')] | //div[contains(@id, 'alertDetailsAllMatches')]")
    private WebElement alertDetailsAllMatchesSection;

    @FindBy(xpath = "//td[contains(@class, 'AlertEmailDate')]")
    private List<WebElement> alertEmailDatesList;

    @FindBy(xpath =
            "//div[contains(@id, 'AttachedFiles')]/parent::div//following-sibling::div[text() = 'no rows found']")
    private WebElement emailAttachmentsNotFound;

    @FindBy(xpath = "//table[contains(@id,'AMLNORD')][contains(@id,'1')]")
    private WebElement historicalAmlAlertsTable;

    @FindBy(xpath = "(//td[contains(@class,'HIST_ALERT')]/a[text()])[1]")
    private WebElement firstAlertIdValueInHistoricalAmlAlertsTable;

    @FindBy(xpath = "(//td[contains(@class,'HIST_CASE_ID')]/a[text()])[1]")
    private WebElement firstCaseIdValueInHistoricalAmlAlertsTable;

    @FindBy(xpath = "(//td[contains(@class,'HIST_CASE_NAME')]/a[text()])[1]")
    private WebElement firstCaseNameValueInHistoricalAmlAlertsTable;

    private static final String sFirstActionString = "(//div[contains(@id,'KeyAction')]"
            + "//div[contains(concat(' ',normalize-space(@class),' '),' collapsibleButtons ')]/a)[1]";
    @FindBy(xpath = sFirstActionString)
    private WebElement firstAction;

    @FindBy(xpath = "//a[contains(@id, 'NORD_WLM_CompleteSWIFTMessagetab')]")
    private WebElement swiftMsgTab;

    @FindBy(xpath = "//tbody/tr[contains(@role, 'row')]")
    private WebElement alertsOnPage;

    @FindBy(xpath = "//input[contains(@id, 'MessageIDSearch')]")
    private WebElement messageIdFilterTextBox;

    @FindBy(xpath = "//a[contains(text(), 'Action Comment Section')]")
    private WebElement actionCommentSectionTitle;

    @FindBy(xpath = "//input[contains(@id, 'SendEmail')][2]")
    private WebElement dontSendEmailCheckbox;

    @FindBy(xpath = "//span[contains(@id, 'Save_sp')]")
    private WebElement saveButton;

    @FindBy(xpath = "//textarea[contains(@id, '_EIM_CSSComment')]")
    private WebElement commentInput;

    @FindBy(xpath = "//textarea[contains(@id, '_EIM_Comment')]")
    private WebElement commentInputEim;

    @FindBy(xpath = "//textarea[contains(@id, '_NORDWLMSec_Comment')]")
    private WebElement commentInputSecurities;

    @FindBy(xpath = "//input[contains(@id, 'checkbox_WLM__Reason')]")
    private WebElement onPepListCheckbox;

    @FindBy(xpath = "//select[contains(@id, 'MATCH_OUTCOME')]")
    private WebElement outcomeDropdown;

    @FindBy(xpath = "//textarea[contains(@id, 'MatchesOutcome_Description')]")
    private WebElement outcomeCommentInput;

    @FindBy(xpath = "//span[contains(@id, 'Save_Bottom')]")
    private WebElement outcomeSaveButton;

    @FindBy(xpath = "//a[contains(@id, 'Actions_EimInt_v47_1tab')]")
    private WebElement cssAlertStatus;

    @FindBy(xpath = "//a[contains(@id, 'Actions_EimInt_v47tab')]")
    private WebElement securitiesAlertStatus;

    @FindBy(xpath = "//label[contains(text(), 'Stay')]")
    private WebElement stayOnTheAlertCheckbox;

    @FindBy(xpath = "//a[contains(@id, 'CSSAlertAuditLog_EimInt_v46_non4eyestab')]")
    private WebElement auditLogTab;

    @FindBy(xpath = "//tr[contains(@id,'non4eyesrow0')]/td[2]")
    private WebElement actionInAuditLog;

    @FindBy(xpath = "//tr[contains(@id,'non4eyesrow2')]/td[2]")
    private WebElement actionInAuditLog2;

    @FindBy(xpath = "//tr[contains(@id,'non4eyesrow0')]/td[5]")
    private WebElement statusBeforeInAuditLog;

    @FindBy(xpath = "//tr[contains(@id,'non4eyesrow2')]/td[5]")
    private WebElement statusBeforeInAuditLog2;

    @FindBy(xpath = "//tr[contains(@id,'non4eyesrow0')]/td[6]")
    private WebElement statusAfterInAuditLog;

    @FindBy(xpath = "//tr[contains(@id,'non4eyesrow2')]/td[6]")
    private WebElement statusAfterInAuditLog2;

    @FindBy(xpath = "//input[contains(@id, 'userName')]")
    private WebElement assignToUserNameField;

    @FindBy(xpath = "//span[contains(@id, 'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//a[contains(text(), 'admin lastname')]")
    private WebElement adminUserSearchResultField;

    @FindBy(xpath = "//h1[contains(text(), 'Search EIM User')]")
    private WebElement searchEimUserTitle;

    @FindBy(xpath = "//span[contains(@class, 'SubjectUniqueID')][2]")
    private WebElement customerUniqueId;

    @FindBy(xpath = "//td[contains(@class, 'EXCLUDED')][1]")
    private WebElement exclusionFlagElement;

    @FindBy(xpath = "//img[contains(@class, 'popupImg')][1]")
    private WebElement exclusionImgElement;

    @FindBy(xpath = "//td[contains(@class, 'ExclusionFlag')]")
    private WebElement matchExclusionFlagPopUpTab;

    @FindBy(xpath = "//table[contains(@id, 'MatchList_PopUp_listTable')]")
    private WebElement matchListExclusionTable;

    @FindBy(xpath = "//span[contains(@class, 'CustName_3')][2]")
    private WebElement subjectNameField;

    @FindBy(xpath = "//tr[contains(@id, 'PopUprow0')]")
    private WebElement exclusionPopUpList0;

    @FindBy(xpath = "//tr[contains(@id, 'PopUprow1')]")
    private WebElement exclusionPopUpList1;

    @FindBy(xpath = "//tr[contains(@id, 'PopUprow2')]")
    private WebElement exclusionPopUpList2;

    @FindBy(xpath = "//tr[contains(@id, 'PopUprow3')]")
    private WebElement exclusionPopUpList3;

    @FindBy(xpath = "//tr[contains(@id, 'PopUprow4')]")
    private WebElement exclusionPopUpList4;

    @FindBy(xpath = "//tr[contains(@id, 'PopUprow5')]")
    private WebElement exclusionPopUpList5;

    @FindBy(xpath = "//tr[contains(@id, 'PopUprow6')]")
    private WebElement exclusionPopUpList6;

    @FindBy(xpath = "//button[contains(@class, 'close')]")
    private WebElement closeMatchExclusionPopUpBtn;

    private static final String messagePrefix = getCurrentIterationNumber() + "_";

    /**
     *
     */
    public static AlertDetailsPage initAlertDetailsPage() {
        CommonNetRevealPage commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        AlertDetailsPage alertDetailsPage;
        switch (commonNetRevealPage.getFooter().getText()) {
            case "WLM__RTAlertDetails_Swift_EimInt_v46":
            case "NORD_WLM__Base_AlertDetails_Swift_EimInt_v46":
                alertDetailsPage = AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage();
                break;
            case "WLM__BatchAlertDetails_Swift_EimInt_v46":
            case "NORDWLM__CSSBatchAlertDetails":
            case "NORDWLM__SecBatchAlertDetails":
                alertDetailsPage = AlertDetailsWlmSwiftBatchPage.initAlertDetailsWlmSwiftBatchPage();
                break;
            case "AMLNORD__iAlertDetails_SM_v45":
            case "AML__iAlertDetails_SM_v45":
                alertDetailsPage = AlertDetailsAmlPage.initAlertDetailsAmlPage();
                break;
            case "AML__iAlertDetails_Manual_v32":
                alertDetailsPage = AlertDetailsAmlManualPage.initAlertDetailsManualPage();
                break;
            case "WLM__BatchAlertDetails_Subject_EimInt_v47":
                alertDetailsPage = AlertDetailsSaPepBatchPage.initAlertDetailsSaPepBatchPage();
                break;
            case "NORDWLM__RTAlertDetails":
            //            case "NORDWLM__CSSBatchAlertDetails":
            case "NORDWLM_CSSSelectReasonAndComment_Email":
            case "WLM__SelectReasonAndComment_Edit":
            case "WLM__SelectReasonCommentFlags":
            case "NORDWLM_CSSSelectReasonAndComment_ConfirmEmail":
            case "NORDWLM_SecSelectReasonAndComment_ConfirmEmail":
            case "WLM__SelectReasonAndComment_GetNext":
            case "NORDWLM_CSSSelectReasonMandatoryAndCommentMandatory":
            case "NORDWLM_SecSelectReasonMandatoryAndCommentMandatory":
            case "NORDWLM_CSSSelectReasonMandatoryAndCommentMandatory_GetNext":
            case "NORDWLM_SecSelectReasonMandatoryAndCommentMandatory_GetNext":
            case "EIM_Alert_Assign":
            case "WLMCSS__AlertSearch":
                alertDetailsPage = AlertDetailsWlmSepaPage.initAlertDetailsWlmSepaPage();
                break;
            default:
                System.out.println("Can't find alert details page implementation. Actual screen footer: "
                        + commonNetRevealPage.getFooter().getText());
                throw new IllegalStateException();
        }
        return alertDetailsPage;
    }

    public abstract void addNote(String note);

    public abstract boolean isButtonOnToolbarVisible(String buttonName);

    public abstract boolean isTabPresent(String tabName);

    public abstract boolean isElementPresent(String element);

    public abstract boolean findProvidedNotesText(String text);

    public abstract List<WebElement> getRelatedAlerts();

    public abstract String getAlertsId();

    public abstract String getAlertsStatus();

    public abstract String getAssignedToValue();

    public abstract String getOutcome(int rowNumber);

    public abstract int getNumberOfMatches();

    public abstract void maximizeSection(String section);

    public abstract void openAlertsCase();

    public abstract void pickWatchlistEntry(int rowNumber);

    public abstract void setOutcome(String outcome, String comment);

    public void saveAlertsId() {
        scenarioDataContainer.putValue(alertId, getAlertsId());
    }

    public void saveAlertsStatus() {
        scenarioDataContainer.putValue(alertStatus, getAlertsStatus());
    }

    public void saveCompleteSwiftMessage() {
        scenarioDataContainer.putValue(completeSwiftMessage, getCompleteSwiftMessage());
    }

    public abstract String getCompleteSwiftMessage();

    WebElement getKeyActionsSection() {
        waits.waitForElementVisibility(topKeyActionsSection);
        if (utils.isElementPresent(bottomKeyActionsSection)) {
            return bottomKeyActionsSection;
        } else {
            return topKeyActionsSection;
        }
    }

    public boolean isKeyActionButtonDisplayed(String buttonText) {
        waits.waitForElementVisibility(topKeyActionsSection);
        try {
            return utils.isElementPresent(getKeyActionsSection().findElement(By.linkText(buttonText)));
        } catch (Exception e) {
            return false;
        }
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

    public List<String> getListOfVisibleKeyActions() {
        waits.waitForElementVisibility(getKeyActionsSection());
        utils.maximiseSection(getKeyActionsSection());
        return getKeyActionsSection().findElements(By.xpath(".//span[contains(@id,'_spanicon')]")).stream()
                .map(WebElement::getText).collect(Collectors.toList());
    }

    public Boolean isSaveButtonEnabled() {
        return utils.isElementPresent(saveButtonEnabled);
    }

    public boolean isSectionPresent(String sectionName) {
        waits.waitForElementVisibility(getKeyActionsSection());
        return utils.isElementPresent(By.xpath("//div[contains(@id, 'outerSection')]//a[contains(text(), '"
                + sectionName + "')]"));
    }

    public boolean isSectionMaximized(String sectionName) {
        waits.waitForElementVisibility(getKeyActionsSection());
        return utils.isElementPresent(By.xpath("//div[contains(@id, 'outerSection')]//a[contains(text(), '"
                + sectionName + "')]/ancestor::div//a[@title='Minimise']"));
    }

    public void openTab(String tabName) {
        WebElement tab = driver.findElement(By.partialLinkText(tabName));
        waits.waitForElementToBeClickableAndClick(tab);
        tab = driver.findElement(By.partialLinkText((tabName)));
        utils.maximiseParentSection(tab);
        utils.waitForTableProcessingToFinish();
    }

    public void openTabWithoutMaximizing(String tabName) {
        WebElement tab = driver.findElement(By.partialLinkText(tabName));
        waits.waitForElementToBeClickableAndClick(tab);
        tab = driver.findElement(By.partialLinkText((tabName)));
        utils.waitForTableProcessingToFinish();
    }

    public List<String> getListOfEmailDates() {
        utils.maximiseSection(alertDetailsAllMatchesSection);
        return alertEmailDatesList.stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public boolean areEmailAttachmentsPresent() {
        utils.maximiseSection(alertDetailsAllMatchesSection);
        return !utils.isElementPresent(emailAttachmentsNotFound);
    }

    public List<Map<String, String>> getAuditLogEntries() {
        By auditLogRowsXpath = By.xpath("//tr[contains(@id, 'AlertAuditLog')]");
        List<WebElement> auditLogRows = driver.findElements(auditLogRowsXpath);
        List<Map<String, String>> listOfMaps = new ArrayList<>();
        for (int i = 1; i <= auditLogRows.size(); i++) {
            Map<String, String> map = new HashMap<>();

            map.put("Date", driver.findElement(By.xpath(
                    "(//td[@class = 'cell_EIM_AuditActionDate'])[" + i + "]")).getText());

            map.put("Action", driver.findElement(By.xpath(
                    "(//td[@class = 'cell_EIM_AuditAction'])[" + i + "]")).getText());

            map.put("Comment", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'Comment')])[" + i + "]")).getText());

            map.put("Performed By", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'PerformedBy')])[" + i + "]")).getText());

            map.put("From Status", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'FromStatus')])[" + i + "]")).getText());

            map.put("To Status", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'ToStatus')])[" + i + "]")).getText());

            map.put("Reason", driver.findElement(By.xpath(
                    "(//td[contains(@class, 'Reason')])[" + i + "]")).getText());

            listOfMaps.add(map);
        }
        return listOfMaps;
    }

    public List<String> getCommentsFromAuditLogEntries() {
        By xpath = By.xpath("//td[contains(@class, 'Comment')]");
        utils.waitForTableProcessingToFinish();
        return driver.findElements(xpath).stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<String> getAttachmentsList() {
        utils.waitForTableProcessingToFinish();
        By xpath = By.xpath("//td[contains(@class, 'AttachedFiles')]/a");
        return driver.findElements(xpath).stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<String> getColumnNamesFromHistoricalAmlAlertsTable() {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(historicalAmlAlertsTable);
        return historicalAmlAlertsTable.findElements(By.xpath(".//tr/th/div")).stream().map(WebElement::getText)
                .collect(Collectors.toList());
    }

    public void clickOnFirstValueInHistoricalAmlAlertsTable(String value) {
        utils.waitForTableProcessingToFinish();
        switch (value) {
            case "Alert Identifier":
                waits.waitForElementToBeClickableAndClick(firstAlertIdValueInHistoricalAmlAlertsTable);
                break;
            case "Case ID":
                waits.waitForElementToBeClickableAndClick(firstCaseIdValueInHistoricalAmlAlertsTable);
                break;
            case "Case Name":
                waits.waitForElementToBeClickableAndClick(firstCaseNameValueInHistoricalAmlAlertsTable);
                break;
            default:
                break;
        }
    }

    public void storeFirstValueFromHistoricalAmlAlertsTable(String value) {
        utils.waitForTableProcessingToFinish();
        switch (value) {
            case "Alert Identifier":
                scenarioDataContainer.putValue(alertId, firstAlertIdValueInHistoricalAmlAlertsTable.getText());
                break;
            case "Case ID":
                scenarioDataContainer.putValue(caseId, firstCaseIdValueInHistoricalAmlAlertsTable.getText());
                break;
            case "Case Name":
                scenarioDataContainer.putValue(caseName, firstCaseNameValueInHistoricalAmlAlertsTable.getText());
                break;
            default:
                break;
        }
    }

    public List<Map<String, String>> getCommonRowsFromHistoricalAmlAlertsTable(List<Map<String, String>> expected) {
        waits.waitForElementVisibility(historicalAmlAlertsTable);
        List<Map<String, String>> matchesTable = utils.getMapsFromTable(
                historicalAmlAlertsTable.findElement(By.xpath("./tbody")),
                historicalAmlAlertsTable.findElement(By.xpath("./thead/tr[contains(@role,'row')]")));
        return utils.getCommonRowsFromTwoMapLists(matchesTable, expected);
    }

    public boolean isNotePresent(String note) {
        String path = "//td[contains(@class,'AlertNote')]/textarea[contains(text(),'" + note + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public Object getElementWithAttentionToPrefix(String entityId) {
        if (getIsCurrentIterationDelta()) {
            entityId = messagePrefix + entityId;
        }
        return entityId;
    }

    public void selectCompleteSwiftMessageTab() {
        waits.waitForElementVisibility(swiftMsgTab);
        waits.waitForElementToBeClickableAndClick(swiftMsgTab);
    }

    /**
     * javadoc comment
     */
    public void actionCommentSectionAction(String action) {
        switch (action) {
            case "Comment without email":
                waits.waitForElementVisibility(actionCommentSectionTitle);
                waits.waitForElementToBeClickableAndClick(dontSendEmailCheckbox);
                waits.waitForElementToBeClickableAndClick(commentInput);
                commentInput.clear();
                commentInput.sendKeys("Autotest comment");
                break;
            case "Comment and save":
                waits.waitForElementVisibility(actionCommentSectionTitle);
                waits.waitForElementToBeClickableAndClick(commentInputEim);
                commentInputEim.clear();
                commentInputEim.sendKeys("Autotest comment");
                break;
            case "Securities save":
                waits.waitForElementVisibility(actionCommentSectionTitle);
                waits.waitForElementToBeClickableAndClick(commentInputSecurities);
                commentInputSecurities.clear();
                commentInputSecurities.sendKeys("Autotest comment");
                break;
            case "Comment with list choice":
                waits.waitForElementVisibility(actionCommentSectionTitle);
                waits.waitForElementToBeClickableAndClick(onPepListCheckbox);
                waits.waitForElementToBeClickableAndClick(commentInputEim);
                commentInputEim.clear();
                commentInputEim.sendKeys("Autotest comment");
                break;
            case "Comment save and stay":
                waits.waitForElementVisibility(actionCommentSectionTitle);
                waits.waitForElementToBeClickableAndClick(stayOnTheAlertCheckbox);
                stayOnTheAlertCheckbox.click();
                commentInputEim.click();
                commentInputEim.clear();
                commentInputEim.sendKeys("Autotest comment");
                break;
            case "Assign to user and save":
                waits.waitForElementVisibility(searchEimUserTitle);
                waits.waitForElementToBeClickableAndClick(assignToUserNameField);
                assignToUserNameField.clear();
                assignToUserNameField.sendKeys("admin lastname");
                waits.waitForElementToBeClickableAndClick(searchButton);
                waits.waitForElementToBeClickableAndClick(adminUserSearchResultField);
                commentInputEim.click();
                commentInputEim.clear();
                commentInputEim.sendKeys("Autotest comment");
                break;
            default:
                System.out.println(" ");
        }
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void selectOutcomeAndAddComment(String outcome) {
        waits.waitForElementToBeClickableAndClick(outcomeDropdown);
        WebElement outcomeSelection =
                driver.findElement(By.xpath("//select[contains(@id,'MATCH_OUTCOME')]/option[contains(text(), '"
                        + outcome + "')]"));
        waits.waitForElementToBeClickableAndClick(outcomeSelection);
        waits.waitForElementToBeClickableAndClick(outcomeCommentInput);
        outcomeCommentInput.clear();
        outcomeCommentInput.sendKeys(outcome + "auto test");
        waits.waitForElementToBeClickableAndClick(outcomeSaveButton);
    }

    public void performKeyAction(String action) {
        WebElement actionButton = driver.findElement(By.xpath("//span[contains(text(), '" + action + "')][1]"));
        waits.waitForElementToBeClickableAndClick(actionButton);
    }

    public String getCssAlertStatus() {
        waits.waitForElementVisibility(cssAlertStatus);
        return cssAlertStatus.getText();
    }

    public String getSecuritiesAlertStatus() {
        waits.waitForElementVisibility(securitiesAlertStatus);
        return securitiesAlertStatus.getText();
    }

    public boolean statusesInAuditLogs(String action, String statusBefore, String statusAfter) {
        String actionInLog = actionInAuditLog.getText();
        String actionInLog2 = actionInAuditLog2.getText();
        String statusInLogBefore = statusBeforeInAuditLog.getText();
        String statusInLogBefore2 = statusBeforeInAuditLog2.getText();
        String statusInLogAfter = statusAfterInAuditLog.getText();
        String statusInLogAfter2 = statusBeforeInAuditLog2.getText();
        if ((action == actionInLog && statusInLogBefore == statusBefore && statusAfter == statusInLogAfter)
                || (action == actionInLog2 && statusBefore == statusInLogBefore2 && statusAfter == statusInLogAfter2)) {
            return true;
        }
        return false;
    }

    public boolean presentExpectedIdEquals(String expectedId) {
        waits.waitForElementVisibility(customerUniqueId);
        String presentId = customerUniqueId.getText();
        if (presentId.equals(expectedId)) {
            return true;
        }
        return false;
    }

    /**
     * Method to check is all match exclusion flags are correct for specific test alert,
     * should be added end edit manually for each test alert
     *
     * @return
     */
    public boolean excludedFlagIs() {
        String Customer = subjectNameField.getText();
        switch (Customer) {
            case "Robert Frank Mugabe":
                String exclusionFlagValue = exclusionFlagElement.getText();
                exclusionFlagValue.equals("Y");
                break;
            case "Mahamed Al-Sahaf":
            case "Mohamed Il-Sahaf":
                wait.until(ExpectedConditions.elementToBeClickable(exclusionImgElement));
                waits.waitForElementToBeClickableAndClick(exclusionImgElement);
                waits.waitForElementVisibility(matchListExclusionTable);

                exclusionPopUpList0.getText().equals("N");
                exclusionPopUpList1.getText().equals("Y");
                exclusionPopUpList2.getText().equals("Y");
                exclusionPopUpList3.getText().equals("Y");
                exclusionPopUpList4.getText().equals("Y");
                exclusionPopUpList5.getText().equals("Y");
                break;
            case "Mishan Rakin Thamin Al-Jaburi":
                wait.until(ExpectedConditions.elementToBeClickable(exclusionImgElement));
                waits.waitForElementToBeClickableAndClick(exclusionImgElement);
                waits.waitForElementVisibility(matchListExclusionTable);

                exclusionPopUpList0.getText().equals("N");
                exclusionPopUpList1.getText().equals("Y");
                break;
            default:
                return true;
        }
        driver.navigate().refresh();
        waits.waitForElementToBeClickableAndClick(closeMatchExclusionPopUpBtn);
        return false;
    }
}