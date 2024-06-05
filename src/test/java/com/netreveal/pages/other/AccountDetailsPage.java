package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

public class AccountDetailsPage extends CommonNetRevealPage<AccountDetailsPage> {
    public static AccountDetailsPage initAccountDetailsPage() {
        return new AccountDetailsPage().get();
    }

    @FindBy(xpath = "//input[contains(@id,'EIM_NewExpiryDate')]")
    private WebElement newExpiryDateTextFieldExemptions;

    @FindBy(xpath = "//textarea[contains(@id,'EIM_Comments')]")
    private WebElement commentsTextFieldExemptions;

    @FindBy(xpath = "//span[contains(@id,'AddOrUpdate')]")
    private WebElement addOrUpdateButton;

    @FindBy(xpath = "//input[contains(@id,'MonAccountExpiryDate')]")
    private WebElement newExpiryDateTextFieldMonitors;

    @FindBy(xpath = "//span[@class=' cs-icon cs-icon-chevron-right']")
    private WebElement goToNextPage;

    @FindBy(xpath = "//textarea[contains(@id,'MonAccountComments')]")
    private WebElement commentsTextFieldMonitors;

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstAlertRow;

    @FindBy(xpath = "//td[contains(@id,'EIM_InvestigatAlert')]/input[contains(@id,'AlertId')]")
    private WebElement alertIdFilterField;

    @FindBy(xpath = "//span[contains(@id,'CreateNewAlertLinkToAccounts2')]")
    private WebElement linkAccountToNewAlertButton;

    @FindBy(xpath = "(//div[contains(@id,'EIM_InvestigatAlertLinkAccounts')]"
            + "//span[contains(@class,'right iconButtonDropdown ')])]")
    private WebElement linkAccountToNewAlertDropdownButton;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//input[contains(@id,'AlertScore')]")
    private WebElement scoreField;

    @FindBy(xpath = "//a[contains(@id,'MainActionButton')]/img")
    private WebElement mainActionButton;

    @FindBy(xpath = "//img[@alt='MainActionButton']")
    private WebElement mainActionButtonHover;

    @FindBy(xpath = "//span[contains(@id,'CreateCaseAndLink')]/img")
    private WebElement linkAccountToNewCaseButton;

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

    @FindBy(xpath = "//a[contains(@class,'disabled')][contains(@id,'interactiveListTable')][contains(text(),'Next')]")
    private WebElement disabledNextPageButton;

    @FindBy(xpath = "//div[contains(@id, 'EntityAlertsSearch')]//span[contains(@class, 'collapse')]")
    private WebElement expandAlertsSearchArrow;

    @FindBy(xpath = "//input[contains(@id,'AlertSubjectSearch')]")
    private WebElement searchAlertIdField;

    @FindBy(xpath = "//span[contains(@id,'clear')]")
    private WebElement clearButton;

    public void expandAlertsSearchSection() {
        if (!searchAlertIdField.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(expandAlertsSearchArrow);
        }
    }

    public void searchRememberedAlertIdOnAccountDetails() {
        waits.waitForElementVisibility(searchAlertIdField);
        waits.waitForElementToBeClickable(searchAlertIdField);
        searchAlertIdField.clear();
        searchAlertIdField.sendKeys(scenarioDataContainer.getValue("alertId"));
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
            waits.waitForProcessingToFinish(processingTable);
        }
    }

    public void clickClearButtonToClearSearchCriteria() {
        waits.waitForElementToBeClickableAndClick(clearButton);
    }

    public void navigateToTab(String tab) {
        String path = "//a[contains(@id,'tab')][contains(text(),'" + tab + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void overwriteTheExemptionsData() {
        newExpiryDateTextFieldExemptions.clear();
        newExpiryDateTextFieldExemptions.sendKeys(utils.getSampleDate());
        commentsTextFieldExemptions.clear();
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        commentsTextFieldExemptions.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public void addOrUpdateChanges() {
        waits.waitForElementToBeClickableAndClick(addOrUpdateButton);
    }

    public boolean isUpdatedExemptionsDataPresent() {
        String updatedCommentPath = "//td[contains(@class,'ActionComments')]/textarea[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        return utils.isElementPresent(By.xpath(updatedCommentPath));
    }

    public void overwriteTheMonitorsData() {
        newExpiryDateTextFieldMonitors.clear();
        newExpiryDateTextFieldMonitors.sendKeys(utils.getSampleDate());
        commentsTextFieldMonitors.clear();
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        commentsTextFieldMonitors.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public boolean isUpdatedMonitorsDataPresent() {
        String updatedCommentPath = "//td[contains(@class,'CurrentMonitorsComment')]/textarea[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        return utils.isElementPresent(By.xpath(updatedCommentPath));
    }

    public boolean isRememberedAlertDescriptionPresent() throws InterruptedException {
        String path = "//td[contains(@class,'DESCRIPTION')][contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementVisibility(firstAlertRow);
        boolean isNextPagePresent = utils.isElementPresent(
                driver.findElement(By.xpath("//span[@title='Go To Next Page']")));
        while (isNextPagePresent) {
            if (utils.isElementPresent(By.xpath(path))) {
                return true;
            }
            driver.findElement(By.xpath("//span[@title='Go To Next Page']")).click();
            Thread.sleep(3000);
            isNextPagePresent = utils.isElementPresent(
                    driver.findElement(By.xpath("//span[@title='Go To Next Page']")));
        }
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickLinkAccountToNewAlertButton() {
        waits.waitForElementToBeClickableAndClick(linkAccountToNewAlertButton);
    }

    public void fillRequiredToCreateNewAlertFields() {
        waits.waitForElementVisibility(descriptionField);
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
        waits.waitForElementToBeClickableAndClick(continueButton);
        scoreField.sendKeys("5");
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void clickMainActionButtonWithOption(String option) {
        String path = "//img[@alt='" + option + "']";
        Actions actions = new Actions(driver);
        actions.moveToElement(mainActionButtonHover)
                .build()
                .perform();
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public boolean isRememberedAlertIdPresent() {
        waits.waitForElementVisibility(firstAlertRow);
        alertIdFilterField.sendKeys(scenarioDataContainer.getValue("alertId"));
        waits.waitForElementVisibility(firstAlertRow);
        String path = "//td[contains(@class,'ALERT_IDENTIFIER')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("alertId") + "')]";
        waits.waitForElementVisibility(By.xpath(path));
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickLinkAccountToNewCaseButton() {
        waits.waitForElementToBeClickable(linkAccountToNewCaseButton);
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].click();", linkAccountToNewCaseButton);
    }

    public void fillRequiredToCreateNewCaseFields() {
        waits.waitForElementVisibility(caseNameField);
        caseNameField.sendKeys(utils.getTextWithUniqueTimestamp("Test text"));
        scenarioDataContainer.putValue("caseName", utils.getTextWithUniqueTimestamp("Test text"));
        waits.waitForElementVisibility(caseDescriptionField);
        caseDescriptionField.sendKeys(utils.getTextWithUniqueTimestamp("Test text"));
    }

    public boolean isRememberedCaseNamePresent() throws InterruptedException {
        String caseName = scenarioDataContainer.getValue("caseName");
        boolean found = false;
        String nextPageNumberButton = "//nav[contains(@class,'btn-group cs-pagination-btn-group ')]"
                + "/span/following-sibling::a";
        boolean nextPagePresent = utils.isElementPresent(By.xpath(nextPageNumberButton));
        while (nextPagePresent && !found) {
            if (caseName.length() > 25) {
                String displayedCaseName = caseName.substring(0, 25);
                String path = "//td[contains(@class,'Case_Name')]//span[contains(text(),'" + displayedCaseName + "')]";
                found = utils.isElementPresent(By.xpath(path));
            } else {
                String path = "//td[contains(@class,'Case_Name')]//span[contains(text(),'" + caseName + "')]";
                found = utils.isElementPresent(By.xpath(path));
            }
            if (!found) {
                goToNextPage.click();
                Thread.sleep(3000);
                nextPagePresent = utils.isElementPresent(By.xpath(nextPageNumberButton));
            }
        }
        if (caseName.length() > 25) {
            String displayedCaseName = caseName.substring(0, 25);
            String path = "//td[contains(@class,'Case_Name')]//span[contains(text(),'" + displayedCaseName + "')]";
            found = utils.isElementPresent(By.xpath(path));
        } else {
            String path = "//td[contains(@class,'Case_Name')]//span[contains(text(),'" + caseName + "')]";
            found = utils.isElementPresent(By.xpath(path));
        }
        return found;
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