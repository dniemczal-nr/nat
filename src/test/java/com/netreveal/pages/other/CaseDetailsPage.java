package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.sql.Timestamp;

public class CaseDetailsPage extends CommonNetRevealPage<CaseDetailsPage> {
    public static CaseDetailsPage initCaseDetailsPage() {
        return new CaseDetailsPage().get();
    }

    @FindBy(id = "AML_CaseDetails_v32__ORGANIZATION_UNIT")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//div[contains(@class, 'success')]")
    private WebElement successLabel;

    @FindBy(id = "AML_CaseDetails_v32__DOM_REP_REASON_CODE_PARENT")
    private WebElement categoryDropdown;

    @FindBy(id = "AML_CaseDetails_v32__ORGANIZATION_UNIT")
    private WebElement organizationUnitDropdown;

    @FindBy(id = "AML_CaseDetails_v32__DOM_REP_REASON_CODE")
    private WebElement subCategoryDropdown;

    @FindBy(xpath = "//span[@class=\"pairRight fieldspan_AML__AssignedTo_RO_v32 \"]")
    private WebElement assignedTo;

    @FindBy(id = "AML__CaseDetails_CaseManagement_RO_v32")
    private WebElement caseManagementLabel;

    @FindBy(id = "AML__uProposeAsSuspicious2_spanicon")
    private WebElement proposeAsSuspiciousButton;

    @FindBy(id = "AML__uProposeAsNotSuspicious_spanicon")
    private WebElement proposeAsNotSuspiciousButton;

    @FindBy(id = "AML__uReopenFromProposedAsSuspicious_spanicon")
    private WebElement reopenButtonStatusProposedAsSuspicious;

    @FindBy(id = "AML__uReopenFromNotSuspicious_spanicon")
    private WebElement reopenButtonStatusProposedAsNotSuspicious;

    @FindBy(id = "AML__uStoreAsNotSuspicious_spanicon")
    private WebElement storeAsNotSuspiciousButton;

    @FindBy(id = "EIM_CaseEntitiesAlertsEIM_CaseEntitiesAlerts_LinkToCase3_spanicon")
    private WebElement linkAnAlertToTheCaseButton;

    @FindBy(id = "AML__uAML__uStoreAsNotSuspicious2_spanicon")
    private WebElement storeAsNotSuspiciousButtonProposedAsSuspicious;

    @FindBy(id = "EIM__uCloseCaseQA_spanicon")
    private WebElement closeButton;

    @FindBy(id = "AML__uConfirmSuspicious_spanicon")
    private WebElement confirmSuspiciousButton;

    @FindBy(xpath = "//textarea[@id='EIM_ReasonAndCommentEdit__EIM_Comment']")
    private WebElement commentField;

    @FindBy(id = "EIM_ReasonAndCommentEdit_1__EIM_Comment_4")
    private WebElement reopenCommentField;

    @FindBy(xpath = "//span[@id=\"EIM__uAssignCase_spanicon\"]")
    private WebElement firstAction;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//a[contains(text(),'Proposed as Not Suspicious')]")
    private WebElement keyActionProposedAsNotSuspicious;

    @FindBy(xpath = "//a[contains(text(),'Proposed as Suspicious')]")
    private WebElement keyActionProposedAsSuspicious;

    @FindBy(xpath = "//a[contains(text(),'Under Investigation')]")
    private WebElement keyActionUnderInvestigation;

    @FindBy(xpath = "//a[contains(text(),'Stored as Not Suspicious')]")
    private WebElement keyStoredAsNotSuspicious;

    @FindBy(xpath = "//a[contains(text(),'Confirmed Suspicious')]")
    private WebElement keyConfirmedSuspicious;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_next")
    private WebElement nextResultPage;

    @FindBy(xpath = "//input[@name = \"CURRENT_CASE_IDENTIFIER\"]")
    private WebElement caseIdentifier;

    @FindBy(id = "AML_CaseDetails_v32__AML__CaseDescription_SpellCheck_Edit_v32")
    private WebElement descriptionField;

    @FindBy(id = "AML_CaseDetails_v32AML__CaseSummary_Update_v3210_spanicon")
    private WebElement updateCaseDetailsButton;

    @FindBy(id = "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities_CardsEIM_btnEntities60_spanicon")
    private WebElement cardsTab;

    private static final String sEentitiesButtonIdString = "EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities3"
            + "_dd_icon";
    @FindBy(id = sEentitiesButtonIdString)
    private WebElement entitiesButton;

    @FindBy(xpath = "//span[@id='EIM_ViewAssembleCaseInformationCaseDetailsEIM_btnEntities3_spanicon']")
    private WebElement entitiesOverlap;

    @FindBy(xpath = "//a[@id='EIM_CaseEntitiesCardstab']")
    private WebElement cardEntitiesOverlap;

    @FindBy(id = "EIM_CaseEntitiesCards_interactiveListTable_info")
    private WebElement endOfTableWithMatchingCards;

    @FindBy(id = "EIM_buttonSection_1EIM_Toolbar_Item_GoToAlertDetails110_spanicon")
    private WebElement currentAlertButton;

    @FindBy(id = "EIM_CaseEntitiesAlertsEIM_CaseEntitiesAlerts_LinkToCase3_spanicon")
    private WebElement linkAlestToCurrentCaseButton;

    @FindBy(id = "EIM_SearchAlertsToLink__EIM_LinkAlertId_1")
    private WebElement searchAlertId;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'SELECT_ALERT')]/a)[1]")
    private WebElement firstAvailableAlert;

    @FindBy(xpath = "//textarea[contains(@id,'EIM_ReasonAndCommentEdit')]")
    private WebElement commentFields;

    @FindBy(id = "EIM_CaseEntitiesRelatedAlertstab")
    private WebElement relatedAlertsTab;

    @FindBy(xpath = "//input[@value=\"status.ToBeEscalatedToCase.resource_key\"]")
    private WebElement toBeEscalatedToCaseOptionInRelatedAlertsTab;

    @FindBy(xpath = "(//input[@name=\"checkedRow2780\"])[1]")
    private WebElement firstCheckboxInRelatedAlertsTab;

    @FindBy(xpath = "//img[@alt=\"Link selected alert(s) to the current case\"]")
    private WebElement linkAlertToCurrentCaseIcon;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAlert;

    @FindBy(id = "EIM_CaseEntitiesAlertstab")
    private WebElement currentAlertTab;

    @FindBy(id = "EIM_CaseEntitiesAlerts_interactiveListTable_EIM_CaseEntitiesAlerts_AlertID_filterCell_0")
    private WebElement searchFieldInRelatedAlertsSection;

    @FindBy(xpath = "//td[@id='EIM_CaseEntitiesRelatedAlerts_interactiveListTable_EIM_AlertStatusResourceKey_"
            + "filterCell']/span[@class='ui-combobox']/input[@class='ui-widget ui-widget-content ui-corner-left "
            + "ui-combobox-input ui-autocomplete-input']")
    private WebElement statusSubsearcher;

    @FindBy(xpath = "//td[@id='EIM_CaseEntitiesRelatedAlerts_interactiveListTable_EIM_AlertStatusResourceKey_filter"
            + "Cell']/span[@class='ui-combobox']/button[@class='ui-button ui-widget ui-button-icon-only "
            + "ui-corner-right ui-button-icon ui-combobox-button']"
            + "/span[@class='ui-button-icon ui-icon ui-icon-triangle-1-s']")
    private WebElement statusSubsearcherArrow;

    @FindBy(xpath = "//input[@name='checkedRow2721']")
    private WebElement checkboxButtonImRelatedAlertsSection;

    @FindBy(xpath = "//img[@alt='Link selected alert(s) to the current case']")
    private WebElement linkAlertToCurrentCaseButton;

    @FindBy(xpath = "//a[contains(text(),'Current Alerts')]")
    private WebElement currentAlertsTab;

    @FindBy(id = "EIM_CaseEntitiesAlerts_interactiveListTable_paginate")
    private WebElement previousNextButton;

    @FindBy(id = "EIM_CaseEntitiesSimilarCasestab")
    private WebElement relatedCasesTab;

    @FindBy(id = "EIM_CaseEntitiesRelatedAlerts_interactiveListTable_paginate")
    private WebElement previousNextButtonRelatedAlertsTab;

    @FindBy(xpath = "//input[contains(@id,'CreateMinorGroupDetails_Name')]")
    private WebElement minorGroupNameField;

    @FindBy(xpath = "//div[contains(@id,'CaseEntitiesCards_interactiveListTable')][contains(text(),'Showing')]")
    private WebElement endOfCardsTable;

    private String succesLabelCorrect = "CFG-20009 - Workflow action completed. ";

    private Timestamp timestamp = new Timestamp(System.currentTimeMillis());

    private String sampleText = "BEAST text " + timestamp;

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public boolean verifyCaseCreatedSuccessfully() {
        return successLabel.getText().matches(succesLabelCorrect);
    }

    public String getAssignedToValue() {
        return assignedTo.getText();
    }

    public void openCaseManagementSection() {
        caseManagementLabel.click();
    }

    /**
     *
     */
    public void fillCommentField(String action) {
        WebElement element;
        switch (action.toLowerCase()) {
            case "propose as suspicious":
            case "propose as not suspicious":
            case "close":
            case "store as not suspicious":
            case "confirm suspicious":
            case "link alert to current case":
                element = commentField;
                break;
            case "reopen":
                element = reopenCommentField;
                break;
            default:
                System.out.println("Action not found");
                element = commentField;
                break;
        }
        element.sendKeys("BEAST comment");
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void fillCommentField() {
        commentFields.sendKeys("BEAST comment");
    }

    private void keyAction(WebElement action) {
        waits.waitForElementToBeClickable(firstAction);
        new Actions(driver)
                .moveToElement(firstAction)
                .pause(3000)
                .moveToElement(action)
                .click(action)
                .build()
                .perform();
    }

    public boolean isCorrectStatusPresent(String status) {
        switch (status.toLowerCase()) {
            case "propose as suspicious":
                if (keyActionProposedAsSuspicious.getText().equals("Proposed as Suspicious: Key Actions")) {
                    return true;
                }
                break;
            case "propose as not suspicious":
                if (keyActionProposedAsNotSuspicious.getText().equals("Proposed as Not Suspicious: Key Actions")) {
                    return true;
                }
                break;
            case "under investigation":
                if (keyActionUnderInvestigation.getText().equals("Under Investigation: Key Actions")) {
                    return true;
                }
                break;
            case "stored as not suspicious":
                if (keyStoredAsNotSuspicious.getText().equals("Stored as Not Suspicious: Key Actions")) {
                    return true;
                }
                break;
            case "confirmed suspicious":
                if (keyConfirmedSuspicious.getText().equals("Confirmed Suspicious: Key Actions")) {
                    return true;
                }
                break;
            default:
                System.out.println("Action not found");
                break;
        }
        return false;
    }

    public boolean isCorrectButtonPresent(String action) {
        switch (action.toLowerCase()) {
            case "propose as suspicious":
                if (utils.isElementPresent(proposeAsSuspiciousButton)) {
                    return true;
                }
                break;
            case "propose as not suspicious":
                if (utils.isElementPresent(proposeAsNotSuspiciousButton)) {
                    return true;
                }
                break;
            case "reopen":
                if (utils.isElementPresent(reopenButtonStatusProposedAsSuspicious)
                        || utils.isElementPresent(reopenButtonStatusProposedAsNotSuspicious)) {
                    return true;
                }
                break;
            case "store as not suspicious":
                if (utils.isElementPresent(storeAsNotSuspiciousButton)) {
                    return true;
                }
                break;
            case "link an alert to the case":
                if (utils.isElementPresent(linkAnAlertToTheCaseButton)) {
                    return true;
                }
                break;
            case "link alert to current case":
                if (utils.isElementPresent(linkAlertToCurrentCaseButton)) {
                    return true;
                }
                break;
            default:
                System.out.println("Action not found");
        }
        return false;
    }

    public void getCaseIdFromMainContent() {
        waits.waitForElementVisibility(getHeader());
        String caseId = caseIdentifier.getAttribute("value");
        scenarioDataContainer.putValue("caseId", caseId);
    }

    public boolean isAppropriateLinkdAlertStatusPresent(String status) {
        int row = 1;
        while (row <= 20) {
            String path = "(//tr/td[contains(text(),'" + status + "')]/preceding-sibling::td[contains(concat('"
                    + " ',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a[contains(text(),'"
                    + scenarioDataContainer.getValue("alertId") + "')])[" + row + "]";
            waits.waitForElementVisibility(By.xpath(path));
            if (utils.isElementPresent(By.xpath(path))) {
                return true;
            }
            row++;
        }
        return false;
    }

    public void fillDescriptionField() {
        descriptionField.sendKeys(sampleText);
        scenarioDataContainer.putValue("sampleText", sampleText);
        waits.waitForElementToBeClickableAndClick(updateCaseDetailsButton);
    }

    public boolean isTextEnteredDuringEditionPresent() {
        String updatedDescriptionFieldPath = "//textarea[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        return utils.isElementPresent(By.xpath(updatedDescriptionFieldPath));
    }

    public boolean isUpdateCaseDetailsButtonPresent() {
        return utils.isElementPresent(updateCaseDetailsButton);
    }

    public void getIntoCardsTab() {
        waits.waitForElementToBeClickableAndClick(entitiesOverlap);
        waits.waitForElementToBeClickableAndClick(cardEntitiesOverlap);
    }

    private void selectOverlapFromEntitiesTab(WebElement action) {
        waits.waitForElementToBeClickable(entitiesButton);
        new Actions(driver)
                .moveToElement(driver.findElement(By.id(sEentitiesButtonIdString)))
                .click(action)
                .build().perform();
    }

    public boolean isAppropriateCardIdPresent() {
        String path = "//a[contains(text(),'" + scenarioDataContainer.getValue("cardId") + "')]";
        waits.waitForElementVisibility(getHeader());
        waits.waitForElementVisibility(endOfTableWithMatchingCards);
        if (utils.isElementPresent(By.xpath(path))) {
            return true;
        }
        return false;
    }

    public void clickCurrentAlertButton() {
        waits.waitForElementToBeClickableAndClick(currentAlertButton);
    }

    public void clickLinkAlertToCurrentCaseButton() {
        waits.waitForElementToBeClickableAndClick(linkAlestToCurrentCaseButton);
    }

    public void fillSearchAlertIdField(String id) {
        searchAlertId.clear();
        searchAlertId.sendKeys(id);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectFirstAvailableAlert() {
        waits.waitForElementToBeClickableAndClick(firstAvailableAlert);
    }

    public void fillSearchAlertIdFieldWithSpecificId() {
        searchAlertId.clear();
        searchAlertId.sendKeys(scenarioDataContainer.getValue("alertId"));
    }

    public void clickOnRelatedAlertsTab() {
        waits.waitForElementToBeClickableAndClick(relatedAlertsTab);
    }

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        new Select(elementDropdown).selectByVisibleText(value);
    }

    public void clickOnFirstCheckboxInRelatedAlertsTab() {
        waits.waitForElementToBeClickableAndClick(firstCheckboxInRelatedAlertsTab);
    }

    public void clickLinkAlertToCurrentCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkAlertToCurrentCaseIcon);
    }

    public void getAlertIdFromFirstAlertInRelatedAlertsTab() {
        waits.waitForElementVisibility(previousNextButtonRelatedAlertsTab);
        String alertId = firstAlert.getText();
        scenarioDataContainer.putValue("alertId", alertId);
    }

    public boolean isStoredAlerIdPresent() {
        String xpath = "//td[contains(concat('',normalize-space(@class),''),'ALERT_IDENTIFIER')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("alertId") + "')]";
        return utils.isElementPresent(By.xpath(xpath));
    }

    public void clickCurrentAlertTab() {
        waits.waitForElementToBeClickableAndClick(currentAlertTab);
    }

    public void clickOnSearchFieldInRelatedAlertsSection() {
        waits.waitForElementToBeClickableAndClick(searchFieldInRelatedAlertsSection);
    }

    public void provideStoredIdToSearchFieldInRelatedAlertsSection() {
        searchFieldInRelatedAlertsSection.sendKeys(scenarioDataContainer.getValue("alertId"));
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void searchAlertInStatusUsingSubsearcher(String status) {
        waits.waitForElementVisibility(previousNextButtonRelatedAlertsTab);
        waits.waitForElementVisibility(statusSubsearcher);
        statusSubsearcher.sendKeys(status);
        waits.waitForElementToBeClickableAndClick(statusSubsearcherArrow);
    }

    public void chooseFirstAlertCheckBox() {
        waits.waitForElementToBeClickableAndClick(checkboxButtonImRelatedAlertsSection);
    }

    public void chooseLinkAlertToCurentCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkAlertToCurrentCaseButton);
    }

    public void getFirstAlertId() {
        waits.waitForElementVisibility(previousNextButton);
        String alertId = firstAlert.getText();
        scenarioDataContainer.putValue("alertId", alertId);
    }

    public void clickOnCurrentAlertsTab() {
        waits.waitForElementToBeClickableAndClick(currentAlertsTab);
    }

    public boolean isAppropriateAlertIdPresent() {
        waits.waitForElementVisibility(previousNextButton);
        String path = "//a[contains(text(),'" + scenarioDataContainer.getValue("alertId") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectFirstAvailableAlertinRelatedAlertTab() {
        waits.waitForElementToBeClickableAndClick(firstAlert);
    }

    public void clickOnRelatedCasesTab() {
        waits.waitForElementToBeClickableAndClick(relatedCasesTab);
    }

    public void selectCaseAction(String action) {
        String path = "//a[contains(@class,'textbutton')]/span[contains(text(),'" + action + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void fillRequiredToLinkCaseToNewMinorGroupField() {
        waits.waitForElementVisibility(minorGroupNameField);
        minorGroupNameField.sendKeys(sampleText);
        scenarioDataContainer.putValue("sampleText", sampleText);
    }

    public boolean isCardLinkedCase() {
        String path = "//td[contains(@class,'CARD_NUMBER')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("cardNumber") + "')]";
        waits.waitForElementVisibility(endOfCardsTable);
        return utils.isElementPresent(By.xpath(path));
    }
}