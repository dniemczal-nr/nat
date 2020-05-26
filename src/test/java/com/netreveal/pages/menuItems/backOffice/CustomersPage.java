package com.netreveal.pages.menuItems.backOffice;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CustomersPage extends CommonNetRevealPage<CustomersPage> {
    public static CustomersPage initCustomersPage() {
        return new CustomersPage().get();
    }

    @FindBy(id = "EIM_SearchCustomer__EIM_SearchCustomerName_7")
    private WebElement customerNameField;

    @FindBy(xpath = "//tr[1]/td[contains(@class,\"CUSTOMER_NAME\")]/a")
    private WebElement firstMatchingCustomerName;

    @FindBy(xpath = "//tr[1]/td[contains(@class,\"ALERT_IDENTIFIER\")]/a")
    private WebElement firstMatchingAlertIdentifier;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(id = "EIM_SearchCustomer__EIM_SearchCustomerSourceRefId")
    private WebElement customerIdField;

    @FindBy(id = "EIM_SubjectDetAlertsHeadAlertstab")
    private WebElement alertsTab;

    @FindBy(id = "EIM_CustomerAlerts_AllAlerts_interactiveListTable_EIM_AlertShortDescription_filterCell_0")
    private WebElement descriptionFilter;

    @FindBy(id = "EIM_CustomerAlerts_AllAlerts_interactiveListTable_processing")
    private WebElement allAlertsTableProcessing;

    @FindBy(xpath = "//select[contains(@id, \"ORGUNIT_ID\")]")
    private WebElement orgUnitDropdown;

    @FindBy(xpath = "//a[contains(@id, \"OtherCustAttributes\") and img[contains(@src, \"plus\")]]")
    private WebElement revealSuppAttrButton;

    public boolean verifyCustomerExists(String customerName) {
        waits.waitForElementToBeClickable(customerNameField);
        customerNameField.clear();
        customerNameField.sendKeys(customerName.toUpperCase());
        searchButton.click();
        waits.waitForElementVisibility(firstMatchingCustomerName);
        return firstMatchingCustomerName.getText().equals(customerName.toUpperCase());
    }

    public void findCustomerById(String customerId) {
        waits.waitForElementVisibility(customerIdField);
        customerIdField.clear();
        customerIdField.sendKeys(customerId);
        searchButton.click();
        waits.waitForElementToBeClickableAndClick(firstMatchingCustomerName);
    }

    public void openAlertsTab() {
        waits.waitForElementToBeClickableAndClick(alertsTab);
    }

    public void clickOnTheFirstAlert() {
        waits.waitForElementToBeClickableAndClick(firstMatchingAlertIdentifier);
    }

    public void alertTabInsertFilterCriteria(String description) {
        waits.waitForElementVisibility(descriptionFilter);
        descriptionFilter.clear();
        descriptionFilter.sendKeys(description);
        descriptionFilter.sendKeys(Keys.ENTER);
        waits.waitForElementInvisibility(allAlertsTableProcessing);
    }

    public void chooseElementFromOrgUnitDropdown(String value) {
        utils.selectElementByVisibleText(orgUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(orgUnitDropdown);
    }

    public void locateOrgUnitDropdown() {
        if (utils.isElementPresent(revealSuppAttrButton)) {
            revealSuppAttrButton.click();
        }
        waits.waitForElementToBeClickable(orgUnitDropdown);
    }
}