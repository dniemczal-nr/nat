package com.netreveal.pages.menuItems.backOffice.subjects;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.Customers;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;

public class CustomersPage extends CommonNetRevealPage<CustomersPage> {
    public static CustomersPage initCustomersPage() {
        return new CustomersPage().get();
    }

    @FindBy(xpath = "//input[contains(@id, 'SearchCustomerName')]")
    private WebElement customerNameField;

    @FindBy(id = "Rechercher_spanicon")
    private WebElement rechercherButton;

    @FindBy(id = "EIM_SearchCustomer__CUSTOMER_TYPE_CODE")
    private WebElement customerType;

    @FindBy(id = "EIM_SearchCustomer__ACTIVE_FLAG")
    private WebElement activeFlag;

    @FindBy(xpath = "//div[@class=\"warning\"]")
    private WebElement warning;

    private static final String sBack = "back";
    @FindBy(id = sBack)
    private WebElement backButton;

    @FindBy(id = "EIM_ListCustomersMatching_interactiveListTable_next")
    private WebElement nextResultPage;

    @FindBy(xpath = "//td[contains(concat(' ',normalize-space(@class),' '),\"CUSTOMER_NAME\")]/a[1]")
    private WebElement firstCustomerLink;

    @FindBy(xpath = "//input[@name = 'RUN_TIMESTAMP_FROM']")
    private WebElement dateFrom;

    @FindBy(xpath = "//a[contains(@id, 'CustAttributes')]")
    private WebElement supplementaryAttributes;

    @FindBy(xpath = "(//tr[td[contains(@class,'CUSTOMER_CATEGORY')][contains(text(),'Retail')]]"
            + "/td[contains(@class,'CUSTOMER_NAME')][not(preceding-sibling::td/img[@alt='Row locked'])])[1]/a")
    private WebElement firstMatchingCustomerName;

    @FindBy(xpath = "//td[contains(@class,'ALERT_IDENTIFIER')][1]/a")
    private WebElement firstMatchingAlertIdentifier;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//input[contains(@id,'SearchCustomerSourceRefId')]")
    private WebElement customerIdField;

    @FindBy(xpath = "//span[contains(@id,'CreateNewAlertLinkCustomer')]/img")
    private WebElement addAlertIconInOpenAmlAlertsTab;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//input[contains(@id,'Score')]")
    private WebElement scoreField;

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

    /**
     * @param customers - separate object for Customers
     * @param mapList   - mapping list
     */
    public void fillAccountsFields(Customers customers, List<Map<String, String>> mapList) {
        expandSupplementaryAttributes();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Customer ID":
                        waits.waitForElementVisibility(customerIdField);
                        customerIdField.sendKeys(customers.getCustomerId());
                        break;
                    case "Customer Name":
                        waits.waitForElementVisibility(customerNameField);
                        customerNameField.sendKeys(customers.getCustomerName());
                        break;
                    case "Customer Type":
                        waits.waitForElementVisibility(customerType);
                        utils.selectElementByVisibleText(customerType, customers.getCustomerType());
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void clickSearch() {
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
        } else {
            rechercherButton.click();
        }
    }

    public void openCustomerFromListWithRow(String row) {
        String path =
                "(//td[contains(concat(' ',normalize-space(@class),' '),' CUSTOMER_NAME')]/a[" + row + "])";
        waits.waitForElementVisibility(By.xpath(path));
        WebElement selectedAccount = driver.findElement(By.xpath(path));
        selectedAccount.click();
    }

    public void selectTab(String tab) {
        WebElement element = driver.findElement(
                By.xpath("//ul[@class=\"tabs multipleTabs\"]//a[contains(text(),\"" + tab + "\")]"));
        waits.waitForElementToBeClickableAndClick(element);
    }

    /**
     *
     */
    public void openFirstAvailableCustomer() {
        boolean found = false;
        int row = 1;
        while (!found) {
            while (row <= 20 && !found) {
                String path =
                        "(//td[contains(concat(' ',normalize-space(@class),' '),'CUSTOMER_NAME')]/a)[" + row + "]";
                waits.waitForElementToBeClickableAndClick(By.xpath(path));
                if (utils.isElementPresent(warning) && warning.isDisplayed()) {
                    new Actions(driver).pause(2000)
                            .moveToElement(driver.findElement(By.id(sBack)))
                            .click()
                            .build()
                            .perform();
                    row++;
                } else {
                    found = true;
                }
            }
            if (!found) {
                nextResultPage.click();
                row = 1;
            }
        }
    }

    public void searchForCustomerUsingId(String idValue) {
        waits.waitForElementVisibility(customerIdField);
        customerIdField.clear();
        customerIdField.sendKeys(idValue);
        rechercherButton.click();
    }

    public void openCustomerWithId(String idValue) {
        waits.waitForElementToBeClickable(firstCustomerLink);
        driver.findElement(By.xpath("//td/a[contains(text(),\"" + idValue + "\")]")).click();
    }

    public void searchCustomerIdField(String customerId) {
        waits.waitForElementToBeClickable(customerIdField);
        customerIdField.click();
        customerIdField.sendKeys(customerId);
        searchButton.click();
    }

    public void iOpenDetailsOfCustomerFromFirstRow() {
        String path = "(//tr[@role = 'row' and @class]/child::td/a)[1]";
        try {
            waits.waitForElementToBeClickableAndClick(By.xpath(path));
        } catch (Exception e) {
            throw new NoSuchElementException(e.toString());
        }
    }

    public void selectCustomerType(String type) {
        if (supplementaryAttributes.getAttribute("class").contains("collapsed")) {
            expandSupplementaryAttributes();
        }
        utils.selectElementByVisibleText(customerType, type);
    }

    public void searchForCustomerUsingRefIdAndName(String customerRefId, String name) {
        waits.waitForElementVisibility(customerIdField);
        waits.waitForElementVisibility(customerNameField);
        if (!dateFrom.isDisplayed()) {
            expandSupplementaryAttributes();
        }

        dateFrom.clear();
        customerIdField.sendKeys(customerRefId);
        customerNameField.sendKeys(name);

        searchButton.click();
    }

    private void expandSupplementaryAttributes() {
        waits.waitForElementToBeClickableAndClick(supplementaryAttributes);
    }

    public int getNumberOfRecordsFound() {
        By resultsFirstRow = By.xpath("(//tr[@role = 'row' and @class])[1] | //td[@class = 'dataTables_empty']");
        waits.waitForElementVisibility(resultsFirstRow);
        By xpath = By.xpath("//tr[@role = 'row' and @class]");
        List<WebElement> foundRecords = driver.findElements(xpath);
        return foundRecords.size();
    }

    public void openDetailsOfFirstNotLockedCustomer() {
        By xpath = By.xpath("(//div[contains(@id, 'CustomersMatching_interactiveListTable')]//tbody//tr[not(.//img)]"
                + "//td[contains(concat(' ',normalize-space(@class),' '),' CUSTOMER_NAME')]/a)[1]");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public void findCustomerById(String customerId) {
        waits.waitForElementVisibility(customerIdField);
        customerIdField.clear();
        customerIdField.sendKeys(customerId);
        searchButton.click();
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
        waits.waitForElementToBeClickableAndClick(assignArrow);
        waits.waitForElementToBeClickableAndClick(assignToMeOption);
    }

    public boolean isCorrectStatusPresent(String status) {
        String path = "//a[contains(text(),'" + status + ": Key Actions']";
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

    public void clickLinkCustomerToNewAlertIcon() {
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

    public void clickLinkCustomerToCurrentAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkCustomerToCurrentAlertIcon);
    }

    public void clickLinkCustomerToNewCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkCustomerToNewCaseIcon);
    }

    public void fillRequiredToCreateNewCaseFields() {
        waits.waitForElementVisibility(caseNameField);
        caseNameField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
        scenarioDataContainer.putValue("caseName", utils.getTextWithUniqueTimestamp("BEAST text"));
        waits.waitForElementVisibility(caseDescriptionField);
        caseDescriptionField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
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
}