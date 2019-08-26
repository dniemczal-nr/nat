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

    public void fillCommentField() {
        comment.sendKeys("BEAST comment");
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void selectCaseAction(String action) {
        switch (action) {
            case "Propose as Suspicious":
                keyAction(proposeAsSuspiciousButton);
                break;
            case "Propose as Not Suspicious":
                keyAction(proposeAsNotSuspiciousButton);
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
                    System.out.println(keyActionProposedAsSuspicious.getText());
                    if (keyActionProposedAsSuspicious.getText() == "Proposed as Suspicious %") {
                        return true;
                    } else {
                        return false;
                    }
                case "propose As Not Suspicious":
                    System.out.println(keyActionProposedAsNotSuspicious.getText());
                    if (keyActionProposedAsNotSuspicious.getText() == "Proposed as Not Suspicious %") {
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
}
