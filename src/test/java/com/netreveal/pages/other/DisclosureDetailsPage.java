package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.DatabaseDataHandler;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;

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

    @FindBy(xpath = "//td[contains(@class,'Validation_required') and ./span[contains(text(),'Yes')]]/following-sibling::td/a")
    private List<WebElement> validationRequiredSteps;

    @FindBy(xpath = "//select[contains(@id, 'SelectFinAndFilingInstitutions')]")
    private WebElement filingInstitutionSelect;

    @FindBy(xpath = "//a[@title='Validate And Save']")
    private WebElement validateAndSaveButton;

    @FindBy(xpath = "//select[@name='FIN_INS_TYPE_CODE']")
    private WebElement filingInstitutionTypeSelect;

    @FindBy(xpath = "//select[@name='PFR_CODE']")
    private WebElement primaryFederalRegulatorSelect;

    @FindBy(xpath = "//select[@name='FIN_INST_IDENT_TYPE_CODE']")
    private WebElement filingInstitutionIdTypeSelect;

    @FindBy(xpath = "//div[text() = 'no rows found']")
    private WebElement noRowsFound;

    @FindBy(xpath = "//a[contains(@id, 'FinancialInstAdd')]")
    private WebElement financialInstAddButton;

    public void getDisclosureId() {
        String disclosureIdStr = disclosureId.getText().split(": ")[1];
        scenarioDataContainer.putValue("disclosureId", disclosureIdStr);
    }

    public void clickEditFirstStartingActionButton() {
        waits.waitForElementToBeClickableAndClick(editFirstStartingActionButton);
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

    public void validateDisclosureForRTM() {
        for (WebElement step : validationRequiredSteps) {
            String stepName = step.getText().trim();
            waits.waitForElementToBeClickableAndClick(step);
            validateStepForRTM(stepName);
        }
    }

    private void isValidationRequiredChangedToNo(String stepName) {
        String xpath = "//td[contains(@class, 'StepName') and ./a[text()='" + stepName + "']]/preceding-sibling::td/span";
        String value = driver.findElement(By.xpath(xpath)).getText();
        if (!"No".equals(value)) {
            throw new RuntimeException("Validation required for step '" + stepName + "' is not changed to 'No'. Current value: " + value);
        }
    }

    private void clickValidateAndSaveAndVerifyStepValidation(String stepName) {
        waits.waitForElementToBeClickableAndClick(validateAndSaveButton);
        verifyWorkflowActionCompletion();
        isValidationRequiredChangedToNo(stepName);
    }

    private void validateStepForRTM(String stepName) {
        switch (stepName) {
            case "B: Select Financial and Filing Institutions":
                validateSelectFinancialAndFilingInstitutions();
                break;
            case "C: Filing Institution Details":
                validateFilingInstitutionDetails();
                break;
            case "D: Financial Institution Details":
                validateFinancialInstitutionDetails();
                break;
            default:
                throw new IllegalArgumentException("Step not configured in method validateStepForRTM: " + stepName);
        }
    }

    private void validateSelectFinancialAndFilingInstitutions() {
        waits.waitForElementVisibility(filingInstitutionSelect);
        String selectedFI = new Select(filingInstitutionSelect).getFirstSelectedOption().getText();
        if (selectedFI == null || selectedFI.trim().isEmpty()) {
            new Select(filingInstitutionSelect).selectByVisibleText("Visa Global Services Inc.");
        }
        clickValidateAndSaveAndVerifyStepValidation("B: Select Financial and Filing Institutions");
    }

    private void validateFilingInstitutionDetails() {
        waits.waitForElementVisibility(filingInstitutionTypeSelect);
        new Select(filingInstitutionTypeSelect).selectByVisibleText("Securities/Futures");
        new Select(filingInstitutionIdTypeSelect).selectByIndex(0);
        clickValidateAndSaveAndVerifyStepValidation("C: Filing Institution Details");
    }

    private void validateFinancialInstitutionDetails() {
        if (utils.isElementPresent(noRowsFound)) {
            waits.waitForElementToBeClickableAndClick(financialInstAddButton);
            new Select(filingInstitutionTypeSelect).selectByVisibleText("Insurance company");
            new Select(primaryFederalRegulatorSelect).selectByVisibleText("Internal Revenue Service (IRS)");
            clickValidateAndSaveAndVerifyStepValidation("D: Financial Institution Details");
        }
    }
}