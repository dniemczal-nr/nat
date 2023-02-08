package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

public class TransactionDetailsPage extends CommonNetRevealPage<TransactionDetailsPage> {

    public static TransactionDetailsPage initTransactionDetailsPage() {
        return new TransactionDetailsPage().get();
    }

    @FindBy(xpath = "//span[contains(@id,'CreateNewAletAndLink')]/img")
    private WebElement linkTransactionToNewAlertButton;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//span[@class='ab-icon ab-icon-chevron-right']")
    private WebElement goToNextPage;

    @FindBy(xpath = "//input[contains(@id,'Alert_Score')]")
    private WebElement scoreField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//img[@alt='MainActionButton']")
    private WebElement mainActionHover;

    @FindBy(xpath = "//a[contains(@id,'MainActionButton')]/img")
    private WebElement mainActionButton;

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstEntityRow;

    @FindBy(xpath = "//img[@src='/netreveal/imgs/LinkNewCases.png']")
    private WebElement linkTransactionToNewCaseButton;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement caseNameField;

    @FindBy(xpath = "//textarea[contains(@name,'CASE_DESCRIPTION')]")
    private WebElement caseDescriptionField;

    @FindBy(xpath = "//img[contains(@alt,'current case')]")
    private WebElement linkTransactionToCurrentCaseIcon;

    @FindBy(xpath = "//input[contains(@name,'CASE_IDENTIFIER')]")
    private WebElement caseIdField;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CASE')]/a)[1]")
    private WebElement firstCaseName;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    public void clickLinkTransactionToNewAlertButton() {
        waits.waitForElementToBeClickableAndClick(linkTransactionToNewAlertButton);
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

    public void clickMainActionButtonWithOption(String option) {
        Actions actions = new Actions(driver);
        actions.moveToElement(mainActionHover)
                .build()
                .perform();
        String path = "//img[@alt='" + option + "']";
        WebElement element = driver.findElement(By.xpath(path));
        JavascriptExecutor executor = (JavascriptExecutor)driver;
        executor.executeScript("arguments[0].click();", element);
    }

    public boolean isRememberedAlertIdPresent() {
        String path = "//td[contains(@class,'ALERT_IDENTIFIER')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("alertId") + "')]";
        waits.waitForElementVisibility(firstEntityRow);
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickLinkTransactionToNewCaseButton() {
        Actions actions = new Actions(driver);
        actions.moveToElement(mainActionHover)
                .build()
                .perform();
        waits.waitForElementToBeClickable(linkTransactionToNewCaseButton);
        linkTransactionToNewCaseButton.click();
    }

    public void fillRequiredToCreateNewCaseFields() {
        waits.waitForElementVisibility(caseNameField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        caseNameField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("caseName", uniqueText);
        waits.waitForElementVisibility(caseDescriptionField);
        caseDescriptionField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
    }

    public void clickContinue() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isRememberedCaseNamePresent() throws InterruptedException {
        boolean found;
        boolean nextPagePresent = utils.isElementPresent(goToNextPage);
        while (nextPagePresent) {
            String path = "//td[contains(@class,'CASE_NAME')][contains(text(),'"
                    + scenarioDataContainer.getValue("caseName") + "')]";
            waits.waitForElementVisibility(firstEntityRow);
            System.out.println(path);
            found = utils.isElementPresent(By.xpath(path));

            if (found) {
                return true;
            }
            goToNextPage.click();
            waits.waitForProcessingToFinish(processingTable);
            nextPagePresent = utils.isElementPresent(goToNextPage);
        }

        String path = "//td[contains(@class,'CASE_NAME')][contains(text(),'"
                + scenarioDataContainer.getValue("caseName") + "')]";
        waits.waitForElementVisibility(firstEntityRow);
        System.out.println(path);
        found = utils.isElementPresent(By.xpath(path));
        return found;
    }

    public void clickLinkTransactionToCurrentCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkTransactionToCurrentCaseIcon);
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