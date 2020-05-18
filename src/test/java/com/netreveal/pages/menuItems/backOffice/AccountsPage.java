package com.netreveal.pages.menuItems.backOffice;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.sql.Timestamp;

public class AccountsPage extends CommonNetRevealPage<AccountsPage> {

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//input[contains(@id, 'SearchAccountName')]")
    private WebElement accountNameTextField;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ACCOUNT_SOURCE_REF_ID')]/a)[1]")
    private WebElement firstAvailableAccount;

    @FindBy(xpath = "(//td[contains(@class,'check')]/input[contains(@type,'checkbox')])[1]")
    private WebElement firstCheckboxButton;

    @FindBy(xpath = "//span[contains(@id,'CreateAlert')]/img")
    private WebElement linkCustomerToNewAlertIcon;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//input[contains(@id,'AlertScore')]")
    private WebElement scoreField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//span[contains(@id,'LinkAccToCurrentAlert')]/img")
    private WebElement linkAccountToCurrentAlertIcon;

    private Timestamp timestamp = new Timestamp(System.currentTimeMillis());

    private String sampleText = "BEAST text " + timestamp;

    public static AccountsPage initAccountsPage() {
        return new AccountsPage().get();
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
        waits.waitForElementToBeClickableAndClick(firstCheckboxButton);
    }

    public void clickLinkAccountToNewAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkCustomerToNewAlertIcon);
    }

    public void fillRequiredToCreateNewAlertFields() {
        waits.waitForElementVisibility(descriptionField);
        descriptionField.sendKeys(sampleText);
        scenarioDataContainer.putValue("sampleText", sampleText);
        waits.waitForElementToBeClickableAndClick(continueButton);
        scoreField.sendKeys("5");
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void clickLinkAccountToCurrentAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkAccountToCurrentAlertIcon);
    }
}