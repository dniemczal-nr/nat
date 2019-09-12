package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.NoSuchElementException;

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

    @FindBy(id = "AML_CaseDetails_v32__CASE_RISK")
    private WebElement riskDropdown;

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

    @FindBy(id = "AML__uAML__uStoreAsNotSuspicious2_spanicon")
    private WebElement storeAsNotSuspiciousButtonProposedAsSuspicious;

    @FindBy(id = "EIM__uCloseCaseQA_spanicon")
    private WebElement closeButton;

    @FindBy(id = "AML__uConfirmSuspicious_spanicon")
    private WebElement confirmSuspiciousButton;

    @FindBy(id = "EIM_ReasonAndCommentEdit__EIM_Comment")
    private WebElement commentField;

    @FindBy(id = "EIM_ReasonAndCommentEdit_1__EIM_Comment_4")
    private WebElement reopenCommentField;

    @FindBy(xpath = "//span[@id=\"EIM__uAssignCase_spanicon\"]")
    private WebElement firstAction;

    @FindBy(id = "Save_spanicon")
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

    private String succesLabelCorrect = "CFG-20009 - Workflow action completed. ";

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

    public WebElement hoverOverDropdown(String dropdownName) {
        WebElement dropdown;
        switch (dropdownName.toLowerCase()) {
            case "category":
                dropdown = categoryDropdown;
                break;
            case "risk":
                dropdown = riskDropdown;
                break;
            case "organization unit":
                dropdown = organizationUnitDropdown;
                break;
            default:
                throw new NoSuchElementException("Incorrect dropdown name. Please try French name of dropdown.");
        }
        new Actions(driver)
                .moveToElement(dropdown)
                .pause(1000)
                .build().perform();
        return dropdown;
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

    /**
     *
     */
    public void selectCaseAction(String action, String status) {
        switch (action.toLowerCase()) {
            case "propose as suspicious":
                keyAction(proposeAsSuspiciousButton);
                break;
            case "propose as not suspicious":
                keyAction(proposeAsNotSuspiciousButton);
                break;
            case "close":
                if (utils.isElementPresent(firstAction)) {
                    keyAction(closeButton);
                } else {
                    waits.waitForElementToBeClickableAndClick(closeButton);
                }
                break;
            case "confirm suspicious":
                keyAction(confirmSuspiciousButton);
                break;
            case "store as not suspicious":
                if (status.toLowerCase().equals("proposed as suspicious")) {
                    keyAction(storeAsNotSuspiciousButtonProposedAsSuspicious);
                } else if (status.toLowerCase().equals("proposed as not suspicious")) {
                    keyAction(storeAsNotSuspiciousButton);
                }
                break;
            case "reopen":
                if (status.toLowerCase().equals("proposed as suspicious")) {
                    keyAction(reopenButtonStatusProposedAsSuspicious);
                } else if (status.toLowerCase().equals("proposed as not suspicious")) {
                    keyAction(reopenButtonStatusProposedAsNotSuspicious);
                }
                break;
            default:
                System.out.println("Action not found");
                break;
        }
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
            case "Confirmed Suspicious":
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
        try {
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
                default:
                    System.out.println("Action not found");
            }
            return false;
        } catch (Exception e) {
            return false;
        }
    }

    public void getCaseIdFromMainContent() {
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
            } else {
                row++;
                if (row == 21) {
                    return false;
                }
            }
        }
        return false;
    }

    private String sampleText = "BEAST edit";

    public void fillDescriptionField() {
        descriptionField.sendKeys(sampleText);
        waits.waitForElementToBeClickableAndClick(updateCaseDetailsButton);
    }

    public boolean isTextEnteredDuringEditionPresent() {
        String updatedDescriptionFieldPath = "//textarea[contains(text(),'" + sampleText + "')]";
        try {
            if (utils.isElementPresent(By.xpath(updatedDescriptionFieldPath))) {
                return true;
            }
            return false;
        } catch (Exception e) {
            return false;
        }

    }

    public boolean isUpdateCaseDetailsButtonPresent() {
        try {
            if (utils.isElementPresent(updateCaseDetailsButton)) {
                return true;
            }
            return false;
        } catch (Exception e) {
            return false;
        }
    }
}