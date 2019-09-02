package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.io.IOException;
import java.util.NoSuchElementException;

import static java.util.concurrent.TimeUnit.*;


public class CaseDetailsPage extends CommonNetRevealPage<CaseDetailsPage> {
    public static CaseDetailsPage initCaseDetailsPage() {
        return new CaseDetailsPage().get();
    }

    @FindBy(id = "AML_CaseDetails_v32__ORGANIZATION_UNIT")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//div[contains(@class, 'success')]")
    private WebElement successLabel;

    @FindBy(xpath = "//*[@id=\"outerSectionEIM_CaseFilter_ISP\"]/ul/li[1]/a")
    private WebElement maximiseButton;

    @FindBy(id = "AML_CaseDetails_v32__DOM_REP_REASON_CODE_PARENT")
    private WebElement categoryDropdown;

    @FindBy(id = "AML_CaseDetails_v32__CASE_RISK")
    private WebElement riskDropdown;

    @FindBy(id = "AML_CaseDetails_v32__ORGANIZATION_UNIT")
    private WebElement organizationUnitDropdown;

    @FindBy(id = "AML_CaseDetails_v32__DOM_REP_REASON_CODE")
    private WebElement subCategoryDropdown;

    @FindBy(xpath = "//*[@id=\"AML_CaseDetails_v32__AML__CaseDetails_CaseManagement_RO_v32\"]/table/tbody/tr[1]/"
            + "td[1]/span[2]")
    private WebElement assign;

    @FindBy(xpath = "//*[@id=\"AML_CaseDetails_v32__AML__CaseDetails_CaseManagement_RO_v32\"]/table/tbody/tr[1]/"
            + "td[1]/span[2]")
    private WebElement assignedTo;

    @FindBy(id = "AML__CaseDetails_CaseManagement_RO_v32")
    private WebElement caseManagementLabel;

    @FindBy(xpath = "//*[@id=\"sectionContent-section2556\"]/form/div[2]/div")
    private WebElement backgroundButton;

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

    @FindBy(id = "EIM_ReasonAndCommentEdit__EIM_Comment")
    private WebElement proposeAsCommentField;

    @FindBy(id = "EIM_ReasonAndCommentEdit_1__EIM_Comment_4")
    private WebElement reopenCommentField;

    @FindBy(id = "EIM_ReasonAndCommentEdit__EIM_Comment")
    private WebElement closeCommentField;

    @FindBy(id = "EIM_ReasonAndCommentEdit__EIM_Comment")
    private WebElement storeAsNotSuspiciousCommentField;

    @FindBy(id = "EIM_ReasonAndCommentEdit__EIM_Comment")
    private WebElement comment;

    @FindBy(xpath = "//*[@id=\"EIM__uAssignCase_spanicon\"]")
    private WebElement firstAction;

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    @FindBy(xpath = "//*[contains(text(),'Proposed as Not Suspicious')]")
    private WebElement keyActionProposedAsNotSuspicious;

    @FindBy(xpath = "//*[contains(text(),'Proposed as Suspicious')]")
    private WebElement keyActionProposedAsSuspicious;

    @FindBy(xpath = "//*[contains(text(),'Under Investigation')]")
    private WebElement keyActionUnderInvestigation;

    @FindBy(xpath = "//*[contains(text(),'Stored as Not Suspicious')]")
    private WebElement keyStoredAsNotSuspicious;

    @FindBy(id = "main-content")
    private WebElement mainContent;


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

    public void maximiseSearchWindow() {
        waits.waitForElementToBeClickableAndClick(maximiseButton);
    }

    public void selectElementFromDropdown(WebElement dropdown, String value) {
        dropdown.findElement(By.xpath("//*[@id=\"sectionContent-section3208\""
                + "]/form/table/tbody/tr[4]/td[1]/span[1]/label")).click();

    }

    public WebElement hoverOverDropdown(String dropdownName) {
        WebElement dropdown;
        switch (dropdownName) {
            case "Category":
                dropdown = categoryDropdown;
                break;
            case "Risk":
                dropdown = riskDropdown;
                break;
            case "Organization Unit":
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

    public Object getAssignedTo() {
        return assign.getText();
    }

    public String getAssignedToValue() {
        return assignedTo.getText();
    }

    public void openCaseManagementSection() {
        caseManagementLabel.click();
    }

    public void clickOnProposeAsSuspiciousButton() {
        waits.waitForElementToBeClickableAndClick(proposeAsSuspiciousButton);
    }

    /**
     *
     */
    public void fillCommentField(String action) {
        switch (action) {
            case "Propose as Suspicious":
                proposeAsCommentField.sendKeys("BEAST comment");
                break;
            case "Propose as Not Suspicious":
                proposeAsCommentField.sendKeys("BEAST comment");
                break;
            case "Reopen":
                reopenCommentField.sendKeys("BEAST comment");
                break;
            case "Close":
                closeCommentField.sendKeys("BEAST comment");
                break;
            case "Store as Not Suspicious":
                storeAsNotSuspiciousCommentField.sendKeys("BEAST comment");
                break;
            default:
                System.out.println("Action not found");
                break;
        }
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    /**
     *
     */
    public void selectCaseAction(String action, String status) {
        switch (action) {
            case "Propose as Suspicious":
                keyAction(proposeAsSuspiciousButton);
                break;
            case "Propose as Not Suspicious":
                keyAction(proposeAsNotSuspiciousButton);
                break;
            case "Close":
                keyAction(closeButton);
                break;
            case "Store as Not Suspicious":
                if (status.equals("Proposed as Suspicious")) {
                    keyAction(storeAsNotSuspiciousButtonProposedAsSuspicious);
                } else if (status.equals("Proposed as Not Suspicious")) {
                    keyAction(storeAsNotSuspiciousButton);
                }
                break;
            case "Reopen":
                if (status.equals("Proposed as Suspicious")) {
                    keyAction(reopenButtonStatusProposedAsSuspicious);
                } else if (status.equals("Proposed as Not Suspicious")) {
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
        new Actions(driver).pause(3000)
                .moveToElement(firstAction)
                .pause(3000)
                .moveToElement(action)
                .click(action)
                .build()
                .perform();
    }

    public boolean isCorrectStatusPresent(String status) {
        try {
            switch (status) {
                case "Propose as Suspicious":
                    if (keyActionProposedAsSuspicious.getText().equals("Proposed as Suspicious: Key Actions")) {
                        return true;
                    } else {
                        return false;
                    }
                case "Propose as Not Suspicious":
                    if (keyActionProposedAsNotSuspicious.getText().equals("Proposed as Not Suspicious: Key Actions")) {
                        return true;
                    } else {
                        return false;
                    }
                case "Under Investigation":
                    if (keyActionUnderInvestigation.getText().equals("Under Investigation: Key Actions")) {
                        return true;
                    } else {
                        return false;
                    }
                case "Stored as Not Suspicious":
                    if (keyStoredAsNotSuspicious.getText().equals("Stored as Not Suspicious: Key Actions")) {
                        return true;
                    } else {
                        return false;
                    }
                default:
                    System.out.println("Action not found");
                    return false;
            }
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isCorrectButtonUnpresent(String action) {
        try {
            switch (action) {
                case "Propose as Suspicious":
                    if (proposeAsSuspiciousButton.isEnabled()) {
                        return false;
                    } else {
                        return true;
                    }
                case "Propose as Not Suspicious":
                    if (proposeAsNotSuspiciousButton.isEnabled()) {
                        return false;
                    } else {
                        return true;
                    }
                case "Reopen":
                    if (reopenButtonStatusProposedAsSuspicious.isEnabled()
                            || reopenButtonStatusProposedAsNotSuspicious.isEnabled()) {
                        return false;
                    } else {
                        return true;
                    }
                case "Store as Not Suspicious":
                    if (storeAsNotSuspiciousButton.isEnabled()) {
                        return false;
                    } else {
                        return true;
                    }
                default:
                    System.out.println("Action not found");
                    return true;
            }
        } catch (Exception e) {
            return true;
        }
    }

    public void getCaseIdFromMainContent() throws IOException {
        waits.waitForElementVisibility(mainContent);
        String caseId = mainContent.getText().substring(37,47);
        scenarioDataContainer.putValue("caseId", caseId);
    }

    public void letSleep(int seconds) throws InterruptedException {
        SECONDS.sleep(seconds);
    }
}
