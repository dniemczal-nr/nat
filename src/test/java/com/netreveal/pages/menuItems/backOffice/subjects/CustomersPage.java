package com.netreveal.pages.menuItems.backOffice.subjects;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.Customers;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class CustomersPage extends CommonNetRevealPage<CustomersPage> {
    public static CustomersPage initCustomersPage() {
        return new CustomersPage().get();
    }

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
    private WebElement backButton;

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

    @FindBy(xpath = "(//td[contains(@class,'check')]/input[contains(@type,'checkbox')])[1]")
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

    @FindBy(xpath = "//a[contains(@id,'OtherCustAttributesPartition')]")
    private WebElement supplementaryAttributesSection;

    @FindBy(xpath = "//select[contains(@name,'RISK_SCORE_NAME')]")
    private WebElement cddRiskNameDropdown;

    @FindBy(xpath = "//input[contains(@id,'CustomerName')]")
    private WebElement customerNameField;

    @FindBy(xpath = "//select[contains(@name,'CUSTOMER_TYPE_CODE')]")
    private WebElement customerTypeDropdown;

    @FindBy(xpath = "//a[contains(@id,'Attributes')]/img[contains(@src,'minus')]")
    private WebElement supplementaryAttributesMinusSign;

    @FindBy(xpath = "//th[contains(@class,'RISK_SOURCE')]/div/span[contains(@class,'1-n')]")
    private WebElement riskSourceSortingAscending;

    @FindBy(xpath = "//th[contains(@class,'RISK_SOURCE')]/div/span[contains(@class,'1-s')]")
    private WebElement riskSourceSortingDescending;

    @FindBy(xpath = "//th[contains(@class,'RISK_SOURCE')]")
    private WebElement riskSourceSorting;

    @FindBy(xpath = "//table[contains(@id,'CustomersMatching')]")
    private WebElement matchingCustomersTable;

    @FindBy(xpath = "//div[contains(text(), 'locked')]")
    private WebElement lockedWarning;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_next')]")
    private WebElement nextButton;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable')]/a[contains(@id,'previous')]")
    private WebElement endOfInteractiveTable;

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
        waits.waitForElementToBeClickableAndClick(backButton);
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
        waits.waitForElementVisibility(firstCustomerName);
        scenarioDataContainer.putValue("customerName", firstCustomerName.getText());
    }

    public void chooseFirstCustomerCheckbox() {
        waits.waitForElementToBeClickableAndClick(firstCheckboxButton);
    }

    public void clickLinkCustomerToNewAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkCustomerToNewAlertIcon);
    }

    public void fillRequiredToCreateNewAlertFields() {
        Thread currentThread = Thread.currentThread();
        waits.waitForElementVisibility(descriptionField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        descriptionField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText" + currentThread.getId(), uniqueText);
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

    public void maximiseSupplementaryAttributesSection() {
        if (!utils.isElementPresent(supplementaryAttributesMinusSign)) {
            waits.waitForElementToBeClickableAndClick(supplementaryAttributesSection);
        }
    }

    public void fillAllCustomerFields(Customers customers, List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Customer ID":
                        waits.waitForElementVisibility(customerIdField);
                        customerIdField.clear();
                        customerIdField.sendKeys(customers.getCustomerId());
                        break;
                    case "Customer Name":
                        waits.waitForElementVisibility(customerNameField);
                        customerNameField.clear();
                        customerNameField.sendKeys(customers.getCustomerName());
                        break;
                    case "Customer Type":
                        waits.waitForElementVisibility(customerTypeDropdown);
                        utils.selectElementByVisibleText(customerTypeDropdown, customers.getCustomerType());
                        break;
                    case "CDD Risk":
                        waits.waitForElementVisibility(cddRiskNameDropdown);
                        utils.selectElementByVisibleText(cddRiskNameDropdown, customers.getCddRisk());
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void makeSureThatTheSortIsRiskSourceAscending() {
        waits.waitForElementVisibility(matchingCustomersTable);
        if (!utils.isElementPresent(riskSourceSortingAscending)) {
            waits.waitForElementToBeClickableAndClick(riskSourceSorting);
        }
    }

    public int countDisplayedRows() {
        int counter = 0;
        String path = "//div[contains(@id,'CustomersMatching_interactiveListTable')]//tr"
                + "/td[contains(@class,'CUSTOMER_NAME')]/a[contains(text(),'')]";
        counter = driver.findElements(By.xpath(path)).size();
        return counter;
    }

    public void selectTheFirstNotLockedCustomer() {
        boolean found = false;
        waits.waitForElementVisibility(endOfInteractiveTable);
        int amountOfRows = countDisplayedRows();
        while (!found) {
            waits.waitForElementVisibility(endOfInteractiveTable);
            for (int i = 1; i < amountOfRows; i++) {
                By customer = By.xpath("(//td[contains(concat(' ',normalize-space(@class),' '),"
                        + "'CUSTOMER_NAME')]/a)[" + i + "]");
                waits.waitForElementToBeClickableAndClick(customer);
                if (utils.isElementPresent(lockedWarning)) {
                    backButton.click();
                    if (i == 20 && utils.isElementPresent(nextButton)) {
                        nextButton.click();
                        amountOfRows = countDisplayedRows();
                    }
                } else {
                    found = true;
                    break;
                }
            }
        }
    }

    public void selectFirstNotLockedCustomerCheckboxAndLinkCustomerToNewAlertMassAction() {
        boolean found = false;
        int counter = 1;
        while (!found) {
            for (int i = 1; i < 21; i++) {
                waits.waitForElementVisibility(firstCustomerName);
                if (utils.isElementPresent(nextButton)) {
                    String currentPage = "//span/a[contains(@class,'ui-state-disabled')][contains(text(),'"
                            + counter + "')]";
                    waits.waitForElementVisibility(By.xpath(currentPage));
                }
                By checkboxPath = By.xpath("//table/tbody/tr[" + i + "][not(.//img)]/td[1]/input");
                found = utils.isElementPresent(checkboxPath);
                if (found) {
                    getCustomerName(i);
                    waits.waitForElementToBeClickableAndClick(checkboxPath);
                    clickLinkCustomerToNewAlertIcon();
                    fillRequiredToCreateNewAlertFields();
                    if (isErrorOrWarningMessagePresent()) {
                        clickCancelButton();
                    } else {
                        break;
                    }
                } else if (utils.isElementPresent(nextButton) && i == 20) {
                    waits.waitForElementToBeClickableAndClick(nextButton);
                    counter++;
                }
            }
        }
    }

    private void getCustomerName(int i) {
        Thread currentThread = Thread.currentThread();
        String customerName = driver.findElement(By.xpath("//table/tbody/tr[" + i + "]/td[4]/a")).getText();
        scenarioDataContainer.putValue("customerName" + currentThread.getId(), customerName);
    }

    public void accessFirstNotLockedCustomer() {
        boolean found = false;
        int counter = 1;
        while (!found) {
            for (int i = 1; i < 21; i++) {
                waits.waitForElementVisibility(firstCustomerName);
                if (utils.isElementPresent(nextButton)) {
                    String currentPage = "//span/a[contains(@class,'ui-state-disabled')][contains(text(),'"
                            + counter + "')]";
                    waits.waitForElementVisibility(By.xpath(currentPage));
                }
                By customerPath = By.xpath("//table/tbody/tr[" + i + "][not(.//img)]/td[4]/a");
                found = utils.isElementPresent(customerPath);
                if (found) {
                    System.out.println("RRR found");
                    getCustomerName(i);
                    waits.waitForElementToBeClickableAndClick(customerPath);
                    if (isErrorOrWarningMessagePresent()) {
                        System.out.println("RRR WarningMessagePresent");
                        clickBackButton();
                    } else {
                        System.out.println("RRR break");
                        break;
                    }
                } else if (utils.isElementPresent(nextButton) && i == 20) {
                    waits.waitForElementToBeClickableAndClick(nextButton);
                    counter++;
                }
            }
        }
    }
}