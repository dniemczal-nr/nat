package com.netreveal.pages.menuItems.backOffice;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.List;

public class TransactionsPage extends CommonNetRevealPage<TransactionsPage> {

    public static TransactionsPage initTransactionsPage() {
        return new TransactionsPage().get();
    }

    @FindBy(xpath = "//input[contains(@id,'TransactionsSearch')]")
    private WebElement searchTransactionId;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class,'check')]/label)[1]")
    private WebElement firstAvailableCheckbox;

    @FindBy(xpath = "(//td[contains(@class,'TXN_NUM')]/a)[1]")
    private WebElement firstAvailableTransactionId;

    @FindBy(xpath = "//span[contains(@id,'NewAlert')]/img")
    private WebElement linkCustomerToNewAlertIcon;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//input[contains(@id,'AlertShortDescription')]")
    private WebElement transactionAlertDescriptionField;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//input[contains(@id,'AlertScore')]")
    private WebElement scoreField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstAlertRow;

    @FindBy(xpath = "(//td[contains(@class,'SOURCE_TXN_NUM')]/a)[1]")
    private WebElement firstAvailableTransaction;

    @FindBy(xpath = "//span[contains(@id,'LinkTransactionsToCurrentAlert')]/img")
    private WebElement linkAccountToCurrentAlertIcon;

    @FindBy(xpath = "//a[contains(@id,'ContextSwitch_Trans')]/img[contains(@alt,'Select View')]")
    private WebElement transactionViewDropdownArrow;

    @FindBy(xpath = "//span[contains(@id,'TxnNewCase')]/img")
    private WebElement linkTransactionToNewCaseIcon;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement caseNameField;

    @FindBy(xpath = "//textarea[contains(@name,'CASE_DESCRIPTION')]")
    private WebElement caseDescriptionField;

    @FindBy(xpath = "//span[contains(@id,'LinkToCase')]/img[contains(@alt,'existing')]")
    private WebElement linkTransactionToExistingCaseIcon;

    @FindBy(xpath = "//input[contains(@name,'CASE_IDENTIFIER')]")
    private WebElement caseIdField;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CASE')]/a)[1]")
    private WebElement firstCaseName;

    @FindBy(xpath = "//a[contains(@title,'Select View')]/span")
    private WebElement selectTransactionViewArrow;

    @FindBy(xpath = "//a[contains(@title,'Select Transactions')]/span")
    private WebElement standardTransactionOption;

    @FindBy(xpath = "//a[contains(@title,'Correspondent Banking Transactions')]/span")
    private WebElement cbTransactionOption;

    public void fillSearchCardholderNameField(String id) {
        searchTransactionId.clear();
        searchTransactionId.sendKeys(id);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectFirstCheckbox() {
        waits.waitForElementToBeClickable(firstAvailableCheckbox);
        firstAvailableCheckbox.click();
    }

    public void selectAvailableTransactionCheckboxesAndRememberIds(int transactionCount) {
        waits.waitForElementToBeClickable(firstAvailableCheckbox);
        List<WebElement> transactionIds = driver.findElements(By.xpath("//td[contains(@class,'TXN_NUM')]/a"));
        List<WebElement> transactionCheckboxes = driver.findElements(By.xpath("//td[contains(@class,'check')]/label"));

        if (transactionIds.size() < transactionCount || transactionCheckboxes.size() < transactionCount) {
            throw new NoSuchElementException("Expected at least " + transactionCount
                    + " transactions available for current alert link mass action, but found "
                    + Math.min(transactionIds.size(), transactionCheckboxes.size()));
        }

        List<String> selectedTransactionIds = new ArrayList<>();
        for (int i = 0; i < transactionCount; i++) {
            selectedTransactionIds.add(transactionIds.get(i).getText().trim());
            waits.waitForElementToBeClickable(transactionCheckboxes.get(i));
            transactionCheckboxes.get(i).click();
        }
        scenarioDataContainer.putList("transactionIds", selectedTransactionIds);
        scenarioDataContainer.putValue("transactionId", selectedTransactionIds.get(0));
    }

    public void getFirstAvailableTransactionId() {
        scenarioDataContainer.putValue("transactionId", firstAvailableTransactionId.getText());
    }

    public void clickLinkAccountToNewAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkCustomerToNewAlertIcon);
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

    public void navigateToTab(String tab) {
        String path = "//a[contains(@id,'tab')][contains(text(),'" + tab + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public boolean isRememberedAlertDescriptionPresent() {
        transactionAlertDescriptionField.clear();
        String path = "//td[contains(@class,'DESCRIPTION')][contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementVisibility(firstAlertRow);
        transactionAlertDescriptionField.sendKeys(scenarioDataContainer.getValue("sampleText")
                + Keys.ENTER);
        waits.waitForElementVisibility(By.xpath(path));
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectFirstAvailableTransaction() {
        waits.waitForElementToBeClickableAndClick(firstAvailableTransaction);
    }

    public void clickLinkCardToCurrentAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkAccountToCurrentAlertIcon);
    }

    public void clickLinkTransactionToNewCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkTransactionToNewCaseIcon);
    }

    public void fillRequiredToCreateNewCaseFields() {
        waits.waitForElementVisibility(caseNameField);
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        caseNameField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("caseName", uniqueText);
        waits.waitForElementVisibility(caseDescriptionField);
        caseDescriptionField.sendKeys(utils.getTextWithUniqueTimestamp("Test text"));
    }

    public void clickContinue() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void clickLinkTransactionToExistingCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkTransactionToExistingCaseIcon);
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

    public void makeSureThatTransactionViewIsSetTo(String view) {
        waits.waitForElementToBeClickableAndClick(selectTransactionViewArrow);
        if (view.equals("Transactions")) {
            waits.waitForElementToBeClickableAndClick(standardTransactionOption);
        } else if (view.equals("CB Transactions")) {
            waits.waitForElementToBeClickableAndClick(cbTransactionOption);
        }
    }
}