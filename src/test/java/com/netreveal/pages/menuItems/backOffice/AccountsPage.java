package com.netreveal.pages.menuItems.backOffice;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.Accounts;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class AccountsPage extends CommonNetRevealPage<AccountsPage> {

    @FindBy(id = "EIM_SearchAccount__EIM_SearchAccountName")
    private WebElement accountNameField;

    @FindBy(xpath = "//td[@class=\" ACCOUNT_NAME\"][1]")
    private WebElement firstMatchingAccountName;

    @FindBy(id = "EIM_SearchAccount__EIM_SearchAccountSourceRefId")
    private WebElement accountNumber;

    @FindBy(id = "Rechercher_spanicon")
    private WebElement rechercherButton;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//input[contains(@id, 'SearchAccountName')]")
    private WebElement accountNameTextField;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ACCOUNT_SOURCE_REF_ID')]/a)[1]")
    private WebElement firstAvailableAccount;

    @FindBy(xpath = "(//td[contains(@class,'check')]/label)[1]")
    private WebElement firstCheckboxButton;

    @FindBy(xpath = "//span[contains(@id,'CreateAlert')]/img")
    private WebElement linkCustomerToNewAlertIcon;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//input[contains(@id,'Score')]")
    private WebElement scoreField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//span[contains(@id,'LinkAccToCurrentAlert')]/img")
    private WebElement linkAccountToCurrentAlertIcon;

    @FindBy(xpath = "//span[contains(@id,'CreateCase')]/img")
    private WebElement linkAccountToNewCaseIcon;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement caseNameField;

    @FindBy(xpath = "//textarea[contains(@name,'CASE_DESCRIPTION')]")
    private WebElement caseDescriptionField;

    @FindBy(xpath = "//span[contains(@id,'LinkAccToCurrentCase')]/img")
    private WebElement linkAccountToCurrentCaseIcon;

    @FindBy(xpath = "//span[contains(@id,'LinkToExistingCase')]/img")
    private WebElement linkAccountToExistingCaseIcon;

    @FindBy(xpath = "//input[contains(@name,'CASE_IDENTIFIER')]")
    private WebElement caseIdField;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CASE')]/a)[1]")
    private WebElement firstCaseName;

    public static AccountsPage initAccountsPage() {
        return new AccountsPage().get();
    }

    public boolean verifyCustomerExists(String accountName) {
        waits.waitForElementToBeClickable(accountNameField);
        accountNameField.clear();
        accountNameField.sendKeys(accountName.toUpperCase());
        searchButton.click();
        waits.waitForElementVisibility(firstMatchingAccountName);
        return firstMatchingAccountName.getText().equals(accountName.toUpperCase());
    }

    public void clickSearch() {
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
        } else {
            rechercherButton.click();
        }
    }

    public void fillAccountsFields(Accounts accounts, List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Account Number":
                    case "Numéro de Compte":
                        waits.waitForElementVisibility(accountNumber);
                        accountNumber.sendKeys(accounts.getAccountNumber());
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void openAccountFromListWithRow(String row) {
        String path =
                "(//td[contains(concat(' ',normalize-space(@class),' '),'ACCOUNT_SOURCE_REF_ID')]/a[" + row + "])";
        waits.waitForElementVisibility(By.xpath(path));
        WebElement selectedAccount = driver.findElement(By.xpath(path));
        selectedAccount.click();
    }

    public void fillSearchAccountNameField(String accountName) {
        waits.waitForElementVisibility(getHeader());
        accountNameTextField.sendKeys(accountName);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectFirstAvailableAccount() {
        waits.waitForElementToBeClickableAndClick(firstAvailableAccount);
    }

    public void getFirstAccountName() {
        waits.waitForElementVisibility(firstAvailableAccount);
        scenarioDataContainer.putValue("accountId", firstAvailableAccount.getText());
    }

    public void chooseFirstAccountCheckbox() {
        waits.waitForElementToBeClickable(firstCheckboxButton);
        firstCheckboxButton.click();
    }

    public void clickLinkAccountToNewAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkCustomerToNewAlertIcon);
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

    public void clickLinkAccountToCurrentAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkAccountToCurrentAlertIcon);
    }

    public void clickContinue() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void clickLinkAccountToNewCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkAccountToNewCaseIcon);
    }

    public void fillRequiredToCreateNewCaseFields() {
        waits.waitForElementVisibility(caseNameField);
        caseNameField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
        scenarioDataContainer.putValue("caseName", utils.getTextWithUniqueTimestamp("BEAST text"));
        waits.waitForElementVisibility(caseDescriptionField);
        caseDescriptionField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
    }

    public void clickLinkAccountToCurrentCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkAccountToCurrentCaseIcon);
    }

    public void clickLinkAccountToExistingCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkAccountToExistingCaseIcon);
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