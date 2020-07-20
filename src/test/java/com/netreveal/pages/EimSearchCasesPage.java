package com.netreveal.pages;

import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.pages.EimSearchCases;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import static com.netreveal.support.ScenarioDataContainer.Property.caseId;

public class EimSearchCasesPage extends CommonNetRevealPage<EimSearchCasesPage> {

    @FindBy(xpath = "//select[contains(@id,'DOMAIN')]")
    private WebElement typeSubTypeDropDown;

    @FindBy(xpath = "//input[contains(@id, 'CaseName')]")
    private WebElement caseName;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//input[@name=\"CASE_IDENTIFIER\"]")
    private WebElement caseIdentifierTextbox;

    @FindBy(xpath = "//input[@name=\"CASE_NAME\"]")
    private WebElement caseNameTextbox;

    @FindBy(xpath = "//select[@name=\"STATUS_ID\"]")
    private WebElement caseStatusDropdown;

    @FindBy(xpath = "//select[@name=\"DOMAIN_ID\"]")
    private WebElement caseTypeDropdown;

    @FindBy(xpath = "//select[@name=\"ORGUNIT_ID\"]")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//a[contains(@id,\"SearchCases_LinkedTo\")]")
    private WebElement linkedToLabel;

    @FindBy(xpath = "//a[contains(@id,\"SearchCases_CaseDetails\")]")
    private WebElement caseDetailsLabel;

    public static EimSearchCasesPage initEimSearchCasesPage() {
        return new EimSearchCasesPage().get();
    }

    public void selectFirstCaseAndSaveItsId() {
        waits.waitForElementToBeClickable(By.xpath("(//td[contains(@class, 'SELECT_CASE')])[1]//a"));
        WebElement caseLink = driver.findElement(By.xpath("(//td[contains(@class, 'SELECT_CASE')])[1]//a"));
        saveCaseId(caseLink.getText());
        caseLink.click();
    }

    public void selectFirstCase() {
        waits.waitForElementToBeClickable(By.xpath("(//td[contains(@class, 'SELECT_CASE')])[1]//a"));
        WebElement caseLink = driver.findElement(By.xpath("(//td[contains(@class, 'SELECT_CASE')])[1]//a"));
        caseLink.click();
    }

    private void openLinkedToSection() {
        if (utils.isElementPresent(By.xpath("//a[contains(@id, 'Linked')]//img[contains(@src, 'plus')]"))) {
            linkedToLabel.click();
        }
    }

    private void openCaseDetailsSection() {
        waits.waitForElementVisibility(By.xpath("//a[contains(@id, 'SearchCases_CaseDetails')]//img"));
        if (utils.isElementPresent(By.xpath("//a[contains(@id, 'SearchCases_CaseDetails')]"
                + "//img[contains(@src, 'plus')]"))) {
            caseDetailsLabel.click();
        }
    }

    private void saveCaseId(String id) {
        ScenarioDataContainer.getInstance().putValue(caseId, id.replace("Select:", "").trim());
    }

    public void fillSearchForCase(EimSearchCases eimSearchCases) {
        openCaseDetailsSection();
        openLinkedToSection();
        waits.waitForElementVisibility(typeSubTypeDropDown);
        utils.fillTextField(caseNameTextbox, eimSearchCases.getCaseName());
        utils.fillTextField(caseIdentifierTextbox, eimSearchCases.getCaseIdentifier());
        utils.selectElementByVisibleText(caseStatusDropdown, eimSearchCases.getStatus());
        utils.selectElementByVisibleText(organizationUnitDropDown, eimSearchCases.getOrgUnit());
        utils.selectElementByVisibleText(typeSubTypeDropDown, eimSearchCases.getTypeSubType());
        caseName.sendKeys(eimSearchCases.getCaseName());
        searchButton.click();
    }
}