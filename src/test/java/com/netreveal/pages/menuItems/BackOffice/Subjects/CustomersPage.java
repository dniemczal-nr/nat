package com.netreveal.pages.menuItems.BackOffice.Subjects;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CustomersPage extends CommonNetRevealPage<CustomersPage> {
    public static CustomersPage initCustomersPage() {
        return new CustomersPage().get();
    }

    @FindBy(id = "EIM_SearchCustomer_1__EIM_SearchCustomerName_7_1")
    private WebElement customerNameField;

    @FindBy(xpath = "//td[contains(@class,\"CUSTOMER_NAME\")][1]/a")
    private WebElement firstMatchingCustomerName;

    @FindBy(xpath = "//td[contains(@class,\"ALERT_IDENTIFIER\")][1]/a")
    private WebElement firstMatchingAlertIdentifier;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(id = "EIM_SearchCustomer_1__EIM_SearchCustomerSourceRefId_1")
    private WebElement customerIdField;

    @FindBy(id = "EIM_SubjectDetAlertsHeadAlertstab")
    private WebElement alertsTab;

    @FindBy(id = "EIM_CustomerAlerts_AllAlerts_ISP_interactiveListTable_EIM_AlertShortDescription_filterCell_0")
    private WebElement descriptionFilter;

    @FindBy(id = "EIM_CustomerAlerts_AllAlerts_interactiveListTable_processing")
    private WebElement allAlertsTableProcessing;

    @FindBy(xpath = "//a[contains(text(),'Open AML Alerts')]")
    private WebElement openAmlAlertsTab;

    @FindBy(id = "AML_CustomerAlerts_AMLOpen_ISPEIM_CreateNewAlertLinkCustomer25_spanicon")
    private WebElement addAlertIconInOpenAmlAlertsTab;

    @FindBy(id = "EIM_ChangeAlertType_1__EIM_DescriptionCreateAlert_1")
    private WebElement descriptionField;

    @FindBy(id = "Continue_spanicon")
    private WebElement continueButton;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(id = "AML__CreateAlertStep2_v32_2__AML__AlertScore_Edit_v32_2")
    private WebElement scoreField;

    @FindBy(xpath = "//img[@src=\"/netreveal/imgs/toolbar-back.png\"]")
    private WebElement goBackButton;

    @FindBy(xpath = "(//input[@name=\"checkedRow3730\"])[1]")
    private WebElement firstIndividualCheckbox;

    @FindBy(id = "AML_CustomerAlerts_AMLOpen_ISPEIM_AssignAlert_AssignToMeAlert80_dd_icon")
    private WebElement assigneArrow;

    @FindBy(id = "AML_CustomerAlerts_AMLOpen_ISPEIM_AssignAlertToMeEIM_AssignAlert_AssignToMeAlert20_spanicon")
    private WebElement assigneToMeOption;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAvailableAlert;

    @FindBy(id = "outerSectionEIM_CustomerAlerts_AllAlerts_ISP")
    private WebElement additionalAlertSection;

    @FindBy(id = "//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a")
    private WebElement alertHyperlink;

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
    }

    public void openAlertsTab() {
        waits.waitForElementToBeClickableAndClick(alertsTab);
    }

    public void clickOnTheFirstAlert() {
        waits.waitForElementToBeClickableAndClick(firstMatchingAlertIdentifier);
    }

    public void alertTabInsertFilterDescriptionCriteria(String description) {
        waits.waitForElementVisibility(descriptionFilter);
        descriptionFilter.clear();
        descriptionFilter.sendKeys(description);
        descriptionFilter.sendKeys(Keys.ENTER);
        waits.waitForElementInvisibility(allAlertsTableProcessing);
    }

    public void accessFirstAvailableCustomer() {
        waits.waitForElementToBeClickableAndClick(firstMatchingCustomerName);
    }

    public void accessOpenAmlAlertsTab() {
        waits.waitForElementToBeClickableAndClick(openAmlAlertsTab);
    }

    public void assureThatInOpenAMLAlertsTabHasAtLeastOneRecord() {
        waits.waitForElementVisibility(getHeader());
        if (!utils.isElementPresent(firstMatchingAlertIdentifier)) {
            addAlertToOpenAmlAletsTab();
        }
    }

    public void addAlertToOpenAmlAletsTab() {
        waits.waitForElementToBeClickableAndClick(addAlertIconInOpenAmlAlertsTab);
        waits.waitForElementVisibility(descriptionField);
        descriptionField.sendKeys("BEAST comment");
        waits.waitForElementToBeClickableAndClick(continueButton);
        scoreField.sendKeys("5");
        waits.waitForElementToBeClickableAndClick(saveButton);
        waits.waitForElementToBeClickableAndClick(goBackButton);
    }

    public void chooseFirstAlertCheckBox() {
        waits.waitForElementToBeClickableAndClick(firstIndividualCheckbox);
    }

    public void chooseAssignToMeIcon() {
        waits.waitForElementToBeClickableAndClick(assigneArrow);
        waits.waitForElementToBeClickableAndClick(assigneToMeOption);
    }

    public boolean isCorrectStatusPresent(String status) {
        String path = "//a[contains(text(),'" + status + ": Key Actions']";
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectFirstAvailableAlert() {
        waits.waitForElementToBeClickableAndClick(firstAvailableAlert);
    }

    public boolean isAdditionalAlertSectionDisplayedt() {
        return utils.isElementPresent(additionalAlertSection);
    }

    public boolean isAssignIconPresent() {
        return utils.isElementPresent(assigneArrow);
    }

    public boolean isAlesrtIdentifierHyperlinkPresent() {
        return utils.isElementPresent(alertHyperlink);
    }

    public boolean isCorrectStatusPresentInOpenAmlAlertsTab(String status) {
        waits.waitForElementVisibility(firstAvailableAlert);
        String path = "(//td[@class=\" STATUS_RESOURCE_KEY\"][contains(text(),'" + status + "')])[1]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isCorrectAssignmentPresentInOpenAmlAlertsTab(String assignment) {
        String user;
        switch (assignment.toLowerCase()) {
            case "aml_officer":
                user = "ISP AML Officer";
                break;
            case "aml_analyst":
                user = "ISP AML Analyst";
                break;
            case "admin":
                user = "admin lastname";
                break;
            default:
                System.out.println("Action not found");
                user = "error";
                break;
        }
        waits.waitForElementVisibility(firstAvailableAlert);
        String path = "(//td[@class=\" ASSIGNED_TO\"][contains(text(),'" + user + "')])[1]";
        return utils.isElementPresent(By.xpath(path));
    }
}