package com.netreveal.pages.alert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateAlertStepOnePage extends CommonNetRevealPage<CreateAlertStepOnePage> {
    public static CreateAlertStepOnePage initCreateAlertStepOnePage() {
        return new CreateAlertStepOnePage().get();
    }

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement alertDescription;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(id = "EIM_ChangeAlertType__DOMAIN_ID")
    private WebElement typeSubTypeDropdown;

    @FindBy(id = "EIM_ChangeAlertType__ORGUNIT_ID")
    private WebElement orgunitDropdown;

    @FindBy(xpath = "//input[contains(@id, 'CustomerSearch') or contains(@name, 'MANDATE_CUSTOMER')]")
    private WebElement mandateCustomerSearchField;

    @FindBy(xpath = "//button[contains(text(), 'Search')] | //span[contains(@id, 'Search') and contains(text(), 'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class, 'CUSTOMER_ID')] | //td[contains(@class, 'customer')])[1]/a")
    private WebElement firstSearchResultCustomer;

    @FindBy(xpath = "//input[contains(@id, 'SubjectSearch') or contains(@name, 'SUBJECT_CUSTOMER')]")
    private WebElement subjectCustomerSearchField;

    public void fillAlertDescription(String description) {
        waits.waitForElementVisibility(alertDescription);
        alertDescription.sendKeys(description);
    }

    public void clickNextPageButton() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void selectType(String type) {
        selectValueIfPresent(typeSubTypeDropdown, type, "Type");
    }

    public void selectOrgUnit(String orgunit) {
        selectValueIfPresent(orgunitDropdown, orgunit, "Org Unit");
    }

    private void selectValueIfPresent(WebElement dropdown, String value, String dropdownName) {
        try {
            utils.chooseValueFromSelectDropdown(dropdown, value);
        } catch (NoSuchElementException e) {
            logger.warn("Value '{}' was not found in {} dropdown. Continuing without selecting it.", value, dropdownName);
        }
    }

    public void searchAndSelectMandateCustomer(String mandateCustomerId) {
        waits.waitForElementVisibility(mandateCustomerSearchField);
        mandateCustomerSearchField.clear();
        mandateCustomerSearchField.sendKeys(mandateCustomerId);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(firstSearchResultCustomer);
    }

    public void searchAndSelectSubjectCustomer(String subjectCustomerId) {
        waits.waitForElementVisibility(subjectCustomerSearchField);
        subjectCustomerSearchField.clear();
        subjectCustomerSearchField.sendKeys(subjectCustomerId);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(firstSearchResultCustomer);
    }

}