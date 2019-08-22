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
}
