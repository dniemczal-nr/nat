package com.netreveal.pages.alert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.stream.Collectors;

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

    public boolean isStepOneDisplayed() {
        waits.waitForElementVisibility(alertDescription);
        return alertDescription.isDisplayed() && continueButton.isDisplayed();
    }

    public void clickNextPageButton() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void selectType(String type) {
        if (isBlank(type)) {
            logger.warn("Type value is empty. Skipping Type dropdown selection.");
            return;
        }
        selectOptionalValue(typeSubTypeDropdown, type, "Type");
    }

    public void selectOrgUnit(String orgunit) {
        if (isBlank(orgunit)) {
            logger.warn("Org Unit value is empty. Falling back to default Org Unit 'Dubai'.");
            selectWithPreferredFallback(orgunitDropdown, "Dubai", "Org Unit");
            return;
        }
        selectWithPreferredFallback(orgunitDropdown, orgunit, "Org Unit");
    }

    private void selectOptionalValue(WebElement dropdown, String value, String dropdownName) {
        try {
            utils.chooseValueFromSelectDropdown(dropdown, value);
            logger.info("Selected '{}' in {} dropdown.", value, dropdownName);
        } catch (NoSuchElementException e) {
            logger.warn("Value '{}' was not found in {} dropdown. Continuing without selecting it. Available options: {}",
                    value, dropdownName, getDropdownOptionsForLog(dropdown));
        }
    }

    private void selectWithPreferredFallback(WebElement dropdown, String requestedValue, String dropdownName) {
        try {
            utils.chooseValueFromSelectDropdown(dropdown, requestedValue);
            logger.info("Selected '{}' in {} dropdown.", requestedValue, dropdownName);
        } catch (NoSuchElementException e) {
            logger.warn("Value '{}' was not found in {} dropdown. Trying fallback 'Dubai'. Available options: {}",
                    requestedValue, dropdownName, getDropdownOptionsForLog(dropdown));
            try {
                utils.chooseValueFromSelectDropdown(dropdown, "Dubai");
                logger.warn("Selected fallback value 'Dubai' in {} dropdown.", dropdownName);
            } catch (NoSuchElementException ex) {
                logger.warn("Fallback value 'Dubai' was not found in {} dropdown. Continuing without selecting it.", dropdownName);
            }
        }
    }

    private String getDropdownOptionsForLog(WebElement dropdown) {
        List<String> options = new Select(dropdown).getOptions().stream()
                .map(WebElement::getText)
                .map(String::trim)
                .filter(text -> !text.isEmpty())
                .collect(Collectors.toList());
        return options.isEmpty() ? "<none>" : String.join(", ", options);
    }

    private boolean isBlank(String value) {
        return value == null || value.trim().isEmpty();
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