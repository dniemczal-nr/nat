package com.netreveal.pages.menuItems.backOffice;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.Accounts;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class AccountsPage extends CommonNetRevealPage<AccountsPage> {

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//input[contains(@id, 'SearchAccountName')]")
    private WebElement accountNameTextField;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ACCOUNT_SOURCE_REF_ID')]/a)[1]")
    private WebElement firstAvailableAccount;

    @FindBy(xpath = "(//td[contains(@class,'check')]/input[contains(@type,'checkbox')])[1]")
    private WebElement firstCheckboxButton;

    @FindBy(xpath = "//span[contains(@id,'CreateAlert')]/img")
    private WebElement linkCustomerToNewAlertIcon;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//input[contains(@id,'Score')]")
    private WebElement scoreField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//span[contains(@id,'LinkAccToCurrentAlert')]/img")
    private WebElement linkAccountToCurrentAlertIcon;

    @FindBy(xpath = "//span[contains(@id,'CreateCase')]/img")
    private WebElement linkAccountToNewCaseIcon;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement caseNameField;

    @FindBy(xpath = "//textarea[contains(@name,'CASE_DESCRIPTION')]")
    private WebElement caseDescriptionField;

    @FindBy(xpath = "//span[contains(@id,'LinkAccToCurrentCase')]/img")
    private WebElement linkAccountToCurrentCaseIcon;

    @FindBy(xpath = "//span[contains(@id,'LinkToExistingCase')]/img")
    private WebElement linkAccountToExistingCaseIcon;

    @FindBy(xpath = "//input[contains(@name,'CASE_IDENTIFIER')]")
    private WebElement caseIdField;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CASE')]/a)[1]")
    private WebElement firstCaseName;

    @FindBy(xpath = "//a[contains(@id,'Attributes')]/img[contains(@src,'minus')]")
    private WebElement otherAccountAttributesMinusSign;

    @FindBy(xpath = "//a[contains(@id,'Attributes')]")
    private WebElement otherAccountAttributesSection;

    @FindBy(xpath = "//input[contains(@name,'ACCOUNT_NAME')]")
    private WebElement accountNameField;

    @FindBy(xpath = "//input[contains(@name,'CUSTOMER_NAME')]")
    private WebElement customerNameField;

    @FindBy(xpath = "//input[contains(@name,'BRANCH_NAME')]")
    private WebElement branchNameField;

    @FindBy(xpath = "//input[contains(@name,'RELATIONSHIP_MANAGER')]")
    private WebElement relationshipManagerField;

    @FindBy(xpath = "//input[contains(@name,'ACCOUNT_SOURCE_REF_ID')]")
    private WebElement accountNumberField;

    @FindBy(xpath = "//input[contains(@name,'CUSTOMER_SOURCE_REF_ID')]")
    private WebElement customerIdField;

    @FindBy(xpath = "//input[contains(@name,'SORT_CODE')]")
    private WebElement sortCodeField;

    @FindBy(xpath = "//select[contains(@name,'ACCOUNT_TYPE_CODE')]")
    private WebElement accountTypeDropdown;

    @FindBy(xpath = "//select[contains(@name,'OPEN_FOR_RANGE')]")
    private WebElement openForDropdown;

    @FindBy(xpath = "//select[contains(@name,'ORGUNIT_ID')]")
    private WebElement organizationUnitDropdown;

    public static AccountsPage initAccountsPage() {
        return new AccountsPage().get();
    }

    public void fillSearchAccountNameField(String accountName) {
        waits.waitForElementVisibility(getHeader());
        accountNameTextField.sendKeys(accountName);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectFirstAvailableAccount() {
        waits.waitForElementToBeClickableAndClick(firstAvailableAccount);
    }

    public void getFirstAccountName() {
        waits.waitForElementVisibility(firstAvailableAccount);
        scenarioDataContainer.putValue("accountId", firstAvailableAccount.getText());
    }

    public void chooseFirstAccountCheckbox() {
        waits.waitForElementToBeClickableAndClick(firstCheckboxButton);
    }

    public void clickLinkAccountToNewAlertIcon() {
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

    public void clickLinkAccountToCurrentAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkAccountToCurrentAlertIcon);
    }

    public void clickContinue() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void clickLinkAccountToNewCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkAccountToNewCaseIcon);
    }

    public void fillRequiredToCreateNewCaseFields() {
        waits.waitForElementVisibility(caseNameField);
        caseNameField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
        scenarioDataContainer.putValue("caseName", utils.getTextWithUniqueTimestamp("BEAST text"));
        waits.waitForElementVisibility(caseDescriptionField);
        caseDescriptionField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
    }

    public void clickLinkAccountToCurrentCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkAccountToCurrentCaseIcon);
    }

    public void clickLinkAccountToExistingCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkAccountToExistingCaseIcon);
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

    public void maximiseOtherAccountAttributesSection() {
        if (!utils.isElementPresent(otherAccountAttributesMinusSign)) {
            waits.waitForElementToBeClickableAndClick(otherAccountAttributesSection);
        }
    }

    public void fillAllAccountFields(Accounts accounts, List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Account Name":
                        waits.waitForElementVisibility(accountNameField);
                        accountNameField.clear();
                        accountNameField.sendKeys(accounts.getAccountName());
                        break;
                    case "Customer Name":
                        waits.waitForElementVisibility(customerNameField);
                        customerNameField.clear();
                        customerNameField.sendKeys(accounts.getCustomerName());
                        break;
                    case "Branch Name":
                        waits.waitForElementVisibility(branchNameField);
                        branchNameField.clear();
                        branchNameField.sendKeys(accounts.getBranchName());
                        break;
                    case "Relationship Manager":
                        waits.waitForElementVisibility(relationshipManagerField);
                        relationshipManagerField.clear();
                        relationshipManagerField.sendKeys(accounts.getRelationshipManager());
                        break;
                    case "Account Number":
                        waits.waitForElementVisibility(accountNumberField);
                        accountNumberField.clear();
                        accountNumberField.sendKeys(accounts.getAccountNumber());
                        break;
                    case "Customer ID":
                        waits.waitForElementVisibility(customerIdField);
                        customerIdField.clear();
                        customerIdField.sendKeys(accounts.getCustomerId());
                        break;
                    case "Sort Code":
                        waits.waitForElementVisibility(sortCodeField);
                        sortCodeField.clear();
                        sortCodeField.sendKeys(accounts.getSortCode());
                        break;
                    case "Account Type":
                        waits.waitForElementVisibility(accountTypeDropdown);
                        utils.selectElementByVisibleText(accountTypeDropdown, accounts.getAccountType());
                        break;
                    case "Open for":
                        waits.waitForElementVisibility(openForDropdown);
                        utils.selectElementByVisibleText(openForDropdown, accounts.getOpenFor());
                        break;
                    case "Organization Unit":
                        waits.waitForElementVisibility(organizationUnitDropdown);
                        utils.selectElementByVisibleText(organizationUnitDropdown, accounts.getOrganizationUnit());
                        break;
                    default:
                        break;
                }
            }
        }
    }
}