package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.DatabaseDataHandler;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class DisclosureDetailsPage extends CommonNetRevealPage<DisclosureDetailsPage> {
    DatabaseDataHandler databaseDataHandler;

    public static DisclosureDetailsPage initDisclosureDetailsPage() {
        return new DisclosureDetailsPage().get();
    }

    @FindBy(xpath = "//h1")
    private WebElement disclosureId;

    @FindBy(xpath = "//a[contains(text(), 'Addresses')]")
    private WebElement addressesLink;

    @FindBy(xpath = "//div[contains(@id, 'Addresses')]//a")
    private WebElement addedAddressLink;

    @FindBy(xpath = "(//td[contains(@class, 'cell_DSTR_Edit_Txn_StartAction')]//a)[1]")
    private WebElement editFirstStartingActionButton;

    @FindBy(xpath = "(//td[contains(@class, 'cell_DSTR_Edit_Txn_CompleteAction')]//a)[1]")
    private WebElement editFirstCompletingActionButton;
    @FindBy(xpath = "//tr[contains(@id, 'DISC_step2_AddressListrow0')]//label")
    private WebElement addressCheckbox;

    @FindBy(xpath = "//a[contains(@title, 'Select Checked Address')]")
    private WebElement selectCheckedAddressButton;

    @FindBy(xpath = "//a[contains(text(), 'Main Party')]")
    private WebElement mainPartyLink;

    @FindBy(xpath = "//input[contains(@type, 'checkbox') and contains(@id, 'KnownLEAInteres')]"
            + "//following-sibling::label")
    private WebElement knownLeaInterestCheckbox;

    @FindBy(xpath = "//input[contains(@type, 'checkbox') and contains(@id, 'IsPEP')]//following-sibling::label")
    private WebElement isPepCheckbox;

    @FindBy(xpath = "(//td[contains(@class, 'Start_action_Delete')]//a)[1]")
    private WebElement deleteAccountHolderIconBtn;

    @FindBy(xpath = "(//td[contains(@class, 'Complete_action_Delete')]//a)[1]")
    private WebElement deleteInvolvementAccountHolderIconBtn;

    @FindBy(xpath = "(//td[contains(@class, 'Edit_StartAction')]//a)[1]")
    private WebElement editAccountHolderIconBtn;

    @FindBy(xpath = "(//td[contains(@class, 'Edit_AccountInfo')]//a)[1]")
    private WebElement editInvolvementAccountHolderIconBtn;

    public void getDisclosureId() {
        String disclosureIdStr = disclosureId.getText().split(": ")[1];
        scenarioDataContainer.putValue("disclosureId", disclosureIdStr);
    }

    public void clickEditFirstStartingActionButton() {
        waits.waitForElementToBeClickableAndClick(editFirstStartingActionButton);
    }

    public void clickDeleteAccountHolderIconBtn() {
        waits.waitForElementToBeClickableAndClick(deleteAccountHolderIconBtn);
    }

    public void clickDeleteInvolvementAccountHolderIconBtn() {
        waits.waitForElementToBeClickableAndClick(deleteInvolvementAccountHolderIconBtn);
    }

    public void clickEditAccountHolderIconBtn() {
        waits.waitForElementToBeClickableAndClick(editAccountHolderIconBtn);
    }

    public void clickEditInvolvementAccountHolderIconBtn() {
        waits.waitForElementToBeClickableAndClick(editInvolvementAccountHolderIconBtn);
    }

    public boolean isNoRowsFoundTextInTabWithNamePresent(String tabName) throws InterruptedException {
        waits.waitForSeconds("5");
        String xpath = String.format("//div[contains(text(), 'no rows found')]//ancestor::div//preceding-sibling::div"
                + "//span[contains(text(), '%s')]", tabName);
        return utils.isElementPresent(driver.findElement(By.xpath(xpath)));
    }

    public String getErrorTextFromField(String fieldName) {
        // has to be '=', because it returns few xpaths with use of 'Currency' fieldName
        String xpath = String.format("//label[text()= \"%s\"]//ancestor::span//following-sibling::span//span",
                fieldName);
        String errorText = driver.findElement(By.xpath(xpath)).getAttribute("data-content");
        if (errorText == null) {
            // workaround, for field Date Account Opened, there 2 elements are found
            xpath = String.format("(//label[text()= \"%s\"]//ancestor::span//following-sibling::span//span)[2]",
                    fieldName);
            errorText = driver.findElement(By.xpath(xpath)).getAttribute("data-content");
        }
        return errorText;
    }

    public void storeSelectedValueInDropdownInScenarioDataContainer(String dropdownName) {
        String xpath = String.format("//select[contains(@name, '%s')]", dropdownName);
        String value = new Select(driver.findElement(By.xpath(xpath))).getFirstSelectedOption().getText();
        scenarioDataContainer.putValue(dropdownName, value);
    }

    public void storeValueInTextFieldInScenarioDataContainer(String fieldName) {
        String xpath = String.format("//input[contains(@name, '%s')]", fieldName);
        String value = driver.findElement(By.xpath(xpath)).getAttribute("value");
        scenarioDataContainer.putValue(fieldName, value);
    }

    public void setValueFromScenarioContainerInDropdown(String dropdownName) {
        String xpath = String.format("//select[contains(@name, '%s')]", dropdownName);
        String value = scenarioDataContainer.getValue(dropdownName);
        Select select = new Select(driver.findElement(By.xpath(xpath)));
        select.selectByVisibleText(value);
    }

    public void setValueFromScenarioContainerInTextfield(String fieldName) {
        String xpath = String.format("//input[contains(@name, '%s')]", fieldName);
        String value = scenarioDataContainer.getValue(fieldName);
        waits.waitForElementVisibility(By.xpath(xpath));
        WebElement element = driver.findElement(By.xpath(xpath));
        element.clear();
        element.sendKeys(value);
    }

    public void clickEditFirstCompletingActionButton() {
        waits.waitForElementToBeClickableAndClick(editFirstCompletingActionButton);
    }

    public boolean isAddressAdded() {
        return utils.isElementPresent(addedAddressLink);
    }

    public void addAddressIfThereIsNoAdded() {
        if (!(utils.isElementPresent(addedAddressLink))) {
            waits.waitForElementToBeClickableAndClick(addressesLink);
            waits.waitForElementToBeClickableAndClick(addressCheckbox);
            waits.waitForElementToBeClickableAndClick(selectCheckedAddressButton);
        }
    }

    public void clickAddedAddressLink() {
        waits.waitForElementToBeClickableAndClick(addedAddressLink);
    }

    public void clickMainPartyLink() {
        waits.waitForElementToBeClickableAndClick(mainPartyLink);
    }

    public void checkIsPepCheckbox() {
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].click();", isPepCheckbox);
    }

    public void checkKnownLeaInterestCheckbox() {
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].click();", knownLeaInterestCheckbox);
    }
}
