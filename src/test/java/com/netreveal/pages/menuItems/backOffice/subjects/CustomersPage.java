package com.netreveal.pages.menuItems.backOffice.subjects;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.List;

public class CustomersPage extends CommonNetRevealPage<CustomersPage> {
    public static CustomersPage initCustomersPage() {
        return new CustomersPage().get();
    }

    @FindBy(xpath = "(//td[contains(@class,'CUSTOMER_NAME')][not(preceding-sibling::td/img[@alt='Row locked'])])[1]/a")
    private WebElement firstMatchingCustomerName;

    @FindBy(xpath = "//td[contains(@class,'ALERT_IDENTIFIER')][1]/a")
    private WebElement firstMatchingAlertIdentifier;

    @FindBy(xpath = "(//td[contains(@class,'CUSTOMER_SOURCE_REF_ID')])[1]")
    private WebElement firstAvailableToSelectCustomerId;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//input[contains(@id,'SearchCustomerSourceRefId')]")
    private WebElement customerIdField;

    @FindBy(xpath = "//input[contains(@id,'SearchCustomerName')]")
    private WebElement customerNameField;

    @FindBy(xpath = "//span[contains(@id,'CreateNewAlertLinkCustomer')]/img")
    private WebElement addAlertIconInOpenAmlAlertsTab;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//input[contains(@name,'SCORE')]")
    private WebElement scoreField;

    @FindBy(xpath = "//input[contains(@name,'DUE_DATE')]")
    private WebElement dueDate;

    @FindBy(xpath = "//a[contains(@id,'back')]/img")
    private WebElement goBackButton;

    @FindBy(xpath = "(//td[contains(@class,'check')]/input[contains(@type,'checkbox')])[1]")
    private WebElement firstIndividualCheckbox;

    @FindBy(xpath = "//a[contains(@id,'AssignAlert')]/img")
    private WebElement assignArrow;

    @FindBy(xpath = "//span[contains(@id,'AssignToMeAlert')][contains(text(),'Assign to me')]")
    private WebElement assignToMeOption;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAvailableAlert;

    @FindBy(xpath = "//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a")
    private WebElement alertHyperlink;

    @FindBy(xpath = "//table[contains(@id,'CustomerAlerts_AMLOpen')]")
    private WebElement openAmlAlertTable;

    @FindBy(xpath = "(//td[contains(@class,'CUSTOMER_NAME')]/a)[1]")
    private WebElement firstCustomerName;

    @FindBy(xpath = "(//td[contains(@class,'check')][not(following-sibling::td/img[@alt='Row locked'])]/label)[1]")
    private WebElement firstCheckboxButton;

    @FindBy(xpath = "//span[contains(@id,'CustomerSearchCreateNewAlert')]/img")
    private WebElement linkCustomerToNewAlertIcon;

    @FindBy(xpath = "//span[contains(@id,'LinkToCurrentAlert')]/img")
    private WebElement linkCustomerToCurrentAlertIcon;

    @FindBy(xpath = "//select[contains(@id,'DOMAIN_ID')]")
    private WebElement domainType;

    @FindBy(xpath = "//span[contains(@id,'CreateCase')]/img")
    private WebElement linkCustomerToNewCaseIcon;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement caseNameField;

    @FindBy(xpath = "//textarea[contains(@name,'CASE_DESCRIPTION')]")
    private WebElement caseDescriptionField;

    @FindBy(xpath = "//span[contains(@id,'LinkToExistingCase')]/img[contains(@alt,'current')]")
    private WebElement linkCustomerToCurrentCaseIcon;

    @FindBy(xpath = "//span[contains(@id,'LinkToExistingCase')]/img[contains(@alt,'existing')]")
    private WebElement linkCustomerToExistingCaseIcon;

    @FindBy(xpath = "//input[contains(@name,'CASE_IDENTIFIER')]")
    private WebElement caseIdField;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CASE')]/a)[1]")
    private WebElement firstCaseName;

    @FindBy(xpath = "//select[contains(@name,'CUSTOMER_TYPE_CODE')]")
    private WebElement customerTypeSelect;

    @FindBy(xpath = "//select[contains(@name,'PARTNER_TYPE')]")
    private WebElement partnerTypeSelect;

    @FindBy(xpath = "//select[contains(@name,'ORGUNIT_ID')]")
    private WebElement organizationUnitSelect;

    @FindBy(xpath = "//a[contains(@id,'CustAttributes')]")
    private WebElement supplementaryAttributesLabel;

    @FindBy(xpath = "//select[contains(@name,'CUSTOMER_CATEGORY_CODE')]")
    private WebElement customerCategorySelect;

    public void findCustomerById(String customerId) {
        waits.waitForElementVisibility(customerIdField);
        customerIdField.clear();
        customerIdField.sendKeys(customerId);
        searchButton.click();
    }

    public void findCustomerByIdAndType(String customerId, String customerType, String customerCategoryType) {
        waits.waitForElementVisibility(customerIdField);
        expandSupplementaryAttributesLabel();
        customerIdField.clear();
        customerIdField.sendKeys(customerId);
        utils.chooseValueFromSelectDropdown(customerTypeSelect, customerType);
        utils.chooseValueFromSelectDropdown(customerCategorySelect, customerCategoryType);
        searchButton.click();
    }

    public void findCustomerByIdAndType(String customerId, String customerType) {
        waits.waitForElementVisibility(customerIdField);
        expandSupplementaryAttributesLabel();
        customerIdField.clear();
        customerIdField.sendKeys(customerId);
        utils.chooseValueFromSelectDropdown(customerTypeSelect, customerType);
        searchButton.click();
    }

    public void findCustomerByNameAndType(String customerName, String customerType) {
        waits.waitForElementVisibility(customerNameField);
        expandSupplementaryAttributesLabel();
        customerNameField.clear();
        customerNameField.sendKeys(customerName);
        utils.chooseValueFromSelectDropdown(customerTypeSelect, customerType);
        searchButton.click();
    }

    public void findCustomerByIdAndPartnerTypeAndCategory(String customerId, String customerType, String partnerType,
                                                          String customerCategoryType) {
        waits.waitForElementVisibility(customerIdField);
        expandSupplementaryAttributesLabel();
        customerIdField.clear();
        customerIdField.sendKeys(customerId);
        utils.chooseValueFromSelectDropdown(customerTypeSelect, customerType);
        utils.chooseValueFromSelectDropdown(partnerTypeSelect, partnerType);
        utils.chooseValueFromSelectDropdown(customerCategorySelect, customerCategoryType);
        searchButton.click();
    }

    public void findCustomerByIdAndTypeAndUnit(String customerId, String customerType, String partnerType,
                                               String organizationUnit) {
        waits.waitForElementVisibility(customerIdField);
        expandSupplementaryAttributesLabel();
        customerIdField.clear();
        customerIdField.sendKeys(customerId);
        utils.chooseValueFromSelectDropdown(customerTypeSelect, customerType);
        utils.chooseValueFromSelectDropdown(partnerTypeSelect, partnerType);
        utils.chooseValueFromSelectDropdown(organizationUnitSelect, organizationUnit);
        searchButton.click();
    }

    public void findCustomerByPartnerType(String customerId, String partnerType) {
        waits.waitForElementVisibility(customerIdField);
        expandSupplementaryAttributesLabel();
        customerIdField.clear();
        customerIdField.sendKeys(customerId);
        utils.chooseValueFromSelectDropdown(partnerTypeSelect, partnerType);
        searchButton.click();
    }

    private void expandSupplementaryAttributesLabel() {
        if (!customerCategorySelect.isDisplayed()) {
            supplementaryAttributesLabel.click();
        }
    }

    public void accessFirstAvailableCustomer() {
        waits.waitForElementToBeClickableAndClick(firstMatchingCustomerName);
    }

    public void assureThatInOpenAMLAlertsTabHasAtLeastOneRecord() {
        waits.waitForElementVisibility(getHeader());
        if (!utils.isElementPresent(firstMatchingAlertIdentifier)) {
            addAlertToOpenAmlAlertsTab();
        }
    }

    public void addAlertToOpenAmlAlertsTab() {
        waits.waitForElementToBeClickableAndClick(addAlertIconInOpenAmlAlertsTab);
        waits.waitForElementVisibility(descriptionField);
        descriptionField.sendKeys("Test comment");
        waits.waitForElementToBeClickableAndClick(continueButton);
        waits.waitForElementVisibility(scoreField);
        scoreField.sendKeys("5");
        waits.waitForElementToBeClickableAndClick(saveButton);
        waits.waitForElementToBeClickableAndClick(goBackButton);
    }

    public void chooseFirstAlertCheckBox() {
        waits.waitForElementToBeClickableAndClick(firstIndividualCheckbox);
    }

    public void chooseAssignToMeIcon() {
        waits.waitForElementToBeClickableAndClick(assignArrow);
        waits.waitForElementToBeClickableAndClick(assignToMeOption);
    }

    public boolean isCorrectStatusPresent(String status) {
        String path = "//a[contains(text(),'" + status + ": Key Actions')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectFirstAvailableAlert() {
        waits.waitForElementToBeClickableAndClick(firstAvailableAlert);
    }

    public boolean isAssignIconPresent() {
        return utils.isElementPresent(assignArrow);
    }

    public boolean isAlertIdentifierHyperlinkPresent() {
        waits.waitForElementVisibility(openAmlAlertTable);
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

    public void getFirstCustomerName() {
        waits.waitForElementVisibility(firstMatchingCustomerName);
        scenarioDataContainer.putValue("customerName", firstMatchingCustomerName.getText());
    }

    public void chooseFirstCustomerCheckbox() {
        waits.waitForElementToBeClickable(firstCheckboxButton);
        firstCheckboxButton.click();
    }

    public void selectAvailableCustomerCheckboxesAndRememberDetails(int customerCount) {
        waits.waitForElementToBeClickable(firstCheckboxButton);
        List<WebElement> customerNames = driver.findElements(By.xpath("//td[contains(@class,'CUSTOMER_NAME')]/a"));
        List<WebElement> customerIds = driver.findElements(By.xpath("//td[contains(@class,'CUSTOMER_SOURCE_REF_ID')]"));
        List<WebElement> customerCheckboxes = driver.findElements(By.xpath("//td[contains(@class,'check')]"
                + "[not(following-sibling::td/img[@alt='Row locked'])]/label"));

        int availableCustomersCount = Math.min(customerNames.size(), customerCheckboxes.size());
        if (availableCustomersCount < customerCount || customerIds.size() < customerCount) {
            throw new NoSuchElementException("Expected at least " + customerCount
                    + " customers available for current alert link mass action, but found "
                    + Math.min(availableCustomersCount, customerIds.size()));
        }

        List<String> selectedCustomerNames = new ArrayList<>();
        List<String> selectedCustomerIds = new ArrayList<>();
        for (int i = 0; i < customerCount; i++) {
            selectedCustomerNames.add(customerNames.get(i).getText().trim());
            selectedCustomerIds.add(customerIds.get(i).getText().trim());
            waits.waitForElementToBeClickableAndClick(customerCheckboxes.get(i));
        }
        scenarioDataContainer.putList("customerNames", selectedCustomerNames);
        scenarioDataContainer.putList("customerIds", selectedCustomerIds);
        scenarioDataContainer.putValue("customerName", selectedCustomerNames.get(0));
        scenarioDataContainer.putValue("customerId", selectedCustomerIds.get(0));
    }

    public void clickLinkCustomerToNewAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkCustomerToNewAlertIcon);
    }

    public void fillRequiredToCreateNewAlertFields() {
        waits.waitForElementVisibility(descriptionField);
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
        waits.waitForElementToBeClickableAndClick(continueButton);
        scoreField.sendKeys("5");
        dueDate.click();
        dueDate.clear();
        dueDate.sendKeys(utils.getSampleDueDate());
        dueDate.sendKeys(Keys.ENTER);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void clickLinkCustomerToCurrentAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkCustomerToCurrentAlertIcon);
    }

    public void clickLinkCustomerToNewCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkCustomerToNewCaseIcon);
    }

    public void fillRequiredToCreateNewCaseFields(String caseType) {
        waits.waitForElementVisibility(caseNameField);
        caseNameField.sendKeys(utils.getTextWithUniqueTimestamp("Test text"));
        scenarioDataContainer.putValue("caseName", utils.getTextWithUniqueTimestamp("Test text"));
        waits.waitForElementVisibility(caseDescriptionField);
        caseDescriptionField.sendKeys(utils.getTextWithUniqueTimestamp("Test text"));
        utils.chooseValueFromSelectDropdown(domainType, caseType);
        clickContinue();
        dueDate.click();
        dueDate.clear();
        dueDate.sendKeys(utils.getSampleDueDate());
        clickSave();
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void clickContinue() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void clickLinkCustomerToCurrentCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkCustomerToCurrentCaseIcon);
    }

    public void clickLinkCustomerToExistingCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkCustomerToExistingCaseIcon);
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

    public void getSecondCaseName() {
        waits.waitForElementVisibility(caseNameField);
        String caseName = caseNameField.getAttribute("value");
        scenarioDataContainer.putValue("caseNameDetails", caseName);
    }

    public void getFirstAvailableCustomerId() {
        String firstCustomerId = firstAvailableToSelectCustomerId.getText();
        scenarioDataContainer.putValue("customerId", firstCustomerId);
    }
}