package com.netreveal.pages.menuItems.backOffice;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

import static com.util.Config.getCurrentIterationNumber;
import static com.util.Config.getIsCurrentIterationDelta;

public class CustomersPage extends CommonNetRevealPage<CustomersPage> {

    @FindBy(id = "EIM_SearchCustomer__EIM_SearchCustomerName_7")
    private WebElement customerNameField;

    @FindBy(xpath = "//td[contains(@class,\"CUSTOMER_NAME\")][1]/a")
    private WebElement firstMatchingCustomerName;

    @FindBy(xpath = "(//td[contains(@class,\"ALERT_IDENTIFIER\")][1]/a)[1]")
    private WebElement firstMatchingAlertIdentifier;

    @FindBy(xpath = "(//td[contains(@class,\"ALERT_IDENTIFIER\")][1]/a)[2]")
    private WebElement secondMatchingAlertIdentifier;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//input[contains(@name,'CUSTOMER_SOURCE_REF_ID')]")
    private WebElement customerIdField;

    @FindBy(id = "EIM_SubjectDetAlertsHeadAlertstab")
    private WebElement alertsTab;

    @FindBy(id = "NORDEIM_CustomerAlerts_AllAlerts_interactiveListTable_EIM_AlertShortDescription_filterCell_0")
    private WebElement descriptionFilter;

    @FindBy(id = "EIM_CustomerAlerts_AllAlerts_interactiveListTable_processing")
    private WebElement allAlertsTableProcessing;

    @FindBy(xpath = "//select[contains(@id, \"ORGUNIT_ID\")]")
    private WebElement orgUnitDropdown;

    @FindBy(xpath = "//a[contains(@id, \"OtherCustAttributes\") and img[contains(@src, \"plus\")]]")
    private WebElement revealSuppAttrButton;

    @FindBy(xpath = "//table[contains(@id, 'Disclosure')]//tbody")
    private WebElement disclosuresTableBody;

    @FindBy(xpath = "//input[contains(@title, 'Alert Identifier')]")
    private WebElement alertIdentifierFilter;

    @FindBy(xpath = "(//span[contains(@class, 'TopLevel')]/a[contains(@id, 'EIM_Toolbar_Item_GoToAlertDetails')])[1]")
    private WebElement lastOpenedAlert;

    @FindBy(xpath = "//table[contains(@id, 'Disclosure')]//tr[contains(@id, 'Header')]")
    private WebElement disclosuresTableHead;

    private static final String messagePrefix = getCurrentIterationNumber() + "_";

    public static CustomersPage initCustomersPage() {
        return new CustomersPage().get();
    }

    public boolean verifyCustomerExists(String customerName) {
        waits.waitForElementToBeClickable(customerNameField);
        customerNameField.clear();
        customerNameField.sendKeys(customerName.toUpperCase());
        searchButton.click();
        waits.waitForElementVisibility(firstMatchingCustomerName);
        return firstMatchingCustomerName.getText().equals(customerName.toUpperCase());
    }

    public void findCustomerById(String customerId) {
        customerId = getElementWithAttentionToPrefix(customerId);
        waits.waitForElementVisibility(customerIdField);
        customerIdField.clear();
        customerIdField.sendKeys(customerId);
        searchButton.click();
        waits.waitForElementToBeClickableAndClick(firstMatchingCustomerName);
    }

    public void openAlertsTab() {
        waits.waitForElementToBeClickableAndClick(alertsTab);
    }

    public void openLastOpenedAlert() {
        waits.waitForElementToBeClickableAndClick(lastOpenedAlert);
    }

    public void clickOnTheFirstAlert() {
        waits.waitForElementVisibility(firstMatchingAlertIdentifier);
        waits.waitForElementToBeClickableAndClick(firstMatchingAlertIdentifier);
    }

    public void clickOnTheSecondAlert() {
        waits.waitForElementToBeClickableAndClick(secondMatchingAlertIdentifier);
    }

    public void alertTabInsertFilterCriteria(String description) throws InterruptedException {
        waits.waitForElementVisibility(descriptionFilter);
        descriptionFilter.clear();
        descriptionFilter.sendKeys(description);
        descriptionFilter.sendKeys(Keys.ENTER);
        Thread.sleep(5000);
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

    public List<String> getDisclosuresTableColumns() {
        waits.waitForElementVisibility(disclosuresTableHead);
        return utils.getColumnNamesFromTable(disclosuresTableHead);
    }

    public List<Map<String, String>> getCommonRowsFromDisclosureTable(List<Map<String, String>> expected) {
        waits.waitForElementVisibility(disclosuresTableBody);
        List<Map<String, String>> tableAsMaps = utils.getMapsFromTable(disclosuresTableBody, disclosuresTableHead);
        return utils.getCommonRowsFromTwoMapLists(tableAsMaps, expected);
    }

    public String getElementWithAttentionToPrefix(String entityId) {
        if (getIsCurrentIterationDelta()) {
            entityId = messagePrefix + entityId;
        }
        return entityId;
    }

    public void filterByAlertIdentifier(String alertId) {
        waits.waitForElementToBeClickableAndClick(alertIdentifierFilter);
        alertIdentifierFilter.clear();
        alertIdentifierFilter.sendKeys(alertId);
        waitProcessingToFinish();
    }
}