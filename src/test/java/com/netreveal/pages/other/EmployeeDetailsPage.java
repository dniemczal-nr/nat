package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

public class EmployeeDetailsPage extends CommonNetRevealPage<EmployeeDetailsPage> {
    public static EmployeeDetailsPage initEmployeeDetailsPage() {
        return new EmployeeDetailsPage().get();
    }

    @FindBy(xpath = "//a[contains(@id,'MainActionButton')]/img")
    private WebElement mainActionButton;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//input[contains(@id,'AlertScore')]")
    private WebElement scoreField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//img[@title=\"EIM_Toolbar_MainActionButton\"]")
    private WebElement mainActionHover;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement caseNameField;

    @FindBy(xpath = "//textarea[contains(@name,'CASE_DESCRIPTION')]")
    private WebElement caseDescriptionField;

    @FindBy(xpath = "//input[contains(@name,'CASE_IDENTIFIER')]")
    private WebElement caseIdField;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CASE')]/a)[1]")
    private WebElement firstCaseName;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    public void clickMainActionButtonWithOption(String option) {
        Actions actions = new Actions(driver);
        actions.moveToElement(mainActionHover)
                .build()
                .perform();
        String path = "//img[@alt='" + option + "']";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void fillRequiredToCreateNewAlertFields() {
        waits.waitForElementVisibility(descriptionField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
        waits.waitForElementToBeClickableAndClick(continueButton);
        scoreField.sendKeys("5");
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void fillRequiredToCreateNewCaseFields() {
        waits.waitForElementVisibility(caseNameField);
        caseNameField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
        scenarioDataContainer.putValue("caseName", utils.getTextWithUniqueTimestamp("BEAST text"));
        waits.waitForElementVisibility(caseDescriptionField);
        caseDescriptionField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
    }

    public void clickContinue() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void findCaseById(String caseId) {
        waits.waitForElementVisibility(caseIdField);
        caseIdField.clear();
        caseIdField.sendKeys(caseId);
        searchButton.click();
    }

    public void getFirstCaseName() {
        String caseName = firstCaseName.getText();
        String selectedCaseName = caseName.substring(7);
        scenarioDataContainer.putValue("caseName", selectedCaseName);
    }

    public void selectFirstCase() {
        waits.waitForElementToBeClickableAndClick(firstCaseName);
    }
}