package com.netreveal.pages.menuItems.backOffice;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.Transactions;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class TransactionsPage extends CommonNetRevealPage<TransactionsPage> {

    public static TransactionsPage initTransactionsPage() {
        return new TransactionsPage().get();
    }

    @FindBy(xpath = "//input[contains(@id,'TransactionsSearch')]")
    private WebElement searchTransactionId;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class,'check')]/input[contains(@type,'checkbox')])[1]")
    private WebElement firstAvailableCheckbox;

    @FindBy(xpath = "(//td[contains(@class,'TXN_NUM')]/a)[1]")
    private WebElement firstAvailableTransactionId;

    @FindBy(xpath = "//span[contains(@id,'NewAlert')]/img")
    private WebElement linkCustomerToNewAlertIcon;

    @FindBy(xpath = "//textarea[contains(@id,'DescriptionCreateAlert')]")
    private WebElement descriptionField;

    @FindBy(xpath = "//span[contains(@id,'Continue')]")
    private WebElement continueButton;

    @FindBy(xpath = "//input[contains(@id,'AlertScore')]")
    private WebElement scoreField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstAlertRow;

    @FindBy(xpath = "(//td[contains(@class,'SOURCE_TXN_NUM')]/a)[1]")
    private WebElement firstAvailableTransaction;

    @FindBy(xpath = "//span[contains(@id,'LinkTransactionsToCurrentAlert')]/img")
    private WebElement linkAccountToCurrentAlertIcon;

    @FindBy(xpath = "//a[contains(@id,'ContextSwitch_Trans')]/img[contains(@alt,'Select View')]")
    private WebElement transactionViewDropdownArrow;

    @FindBy(xpath = "//span[contains(@id,'TxnNewCase')]/img")
    private WebElement linkTransactionToNewCaseIcon;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement caseNameField;

    @FindBy(xpath = "//textarea[contains(@name,'CASE_DESCRIPTION')]")
    private WebElement caseDescriptionField;

    @FindBy(xpath = "//span[contains(@id,'LinkToCase')]/img[contains(@alt,'existing')]")
    private WebElement linkTransactionToExistingCaseIcon;

    @FindBy(xpath = "//input[contains(@name,'CASE_IDENTIFIER')]")
    private WebElement caseIdField;

    @FindBy(xpath = "(//td[contains(@class,'SELECT_CASE')]/a)[1]")
    private WebElement firstCaseId;

    @FindBy(xpath = "//a[contains(@title,'Select View')]/img")
    private WebElement selectTransactionViewArrow;

    @FindBy(xpath = "//a[contains(@title,'Select Transactions')]/span")
    private WebElement standardTransactionOption;

    @FindBy(xpath = "//a[contains(@title,'Correspondent Banking Transactions')]/span")
    private WebElement cbTransactionOption;

    @FindBy(xpath = "//a[contains(@id,'Attributes')]/img[contains(@src,'minus')]")
    private WebElement otherTransactionAttributesMinusSign;

    @FindBy(xpath = "//a[contains(@id,'Attributes')]")
    private WebElement otherTransactionAttributesSection;

    @FindBy(xpath = "//input[contains(@name,'SOURCE_TXN_NUM')]")
    private WebElement transactionIdField;

    @FindBy(xpath = "//input[contains(@name,'TRANSACTION_DATE_FROM')]")
    private WebElement transactionDateFromField;

    @FindBy(xpath = "//input[contains(@name,'TRANSACTION_DATE_TO')]")
    private WebElement transactionDateToField;

    @FindBy(xpath = "//input[contains(@name,'AMOUNT_FROM')]")
    private WebElement valueFromField;

    @FindBy(xpath = "//input[contains(@name,'AMOUNT_TO')]")
    private WebElement valueToField;

    @FindBy(xpath = "//input[contains(@name,'ORIGINATING_CUSTOMER')]")
    private WebElement originatingCustomerField;

    @FindBy(xpath = "//input[contains(@name,'ACCOUNT_SOURCE_REF_ID')]")
    private WebElement accountIdField;

    @FindBy(xpath = "//input[contains(@name,'TXN_DATE_FROM')]")
    private WebElement originationDateFromField;

    @FindBy(xpath = "//input[contains(@name,'TXN_DATE_TO')]")
    private WebElement originationDateToField;

    @FindBy(xpath = "//input[contains(@name,'BENEFICIARY_NAME')]")
    private WebElement beneficiaryCustomerField;

    @FindBy(xpath = "//input[contains(@name,'TELLER_ID')]")
    private WebElement tellerIdField;

    @FindBy(xpath = "//input[contains(@name,'ORIGINATING_BANK')]")
    private WebElement originatingBankField;

    @FindBy(xpath = "//select[contains(@name,'TXN_TYPE')]")
    private WebElement transactionTypeDropdown;

    @FindBy(xpath = "//select[contains(@name,'CURRENCY_ORIG')]")
    private WebElement originalCurrencyDropdown;

    @FindBy(xpath = "//select[contains(@name,'CREDIT_DEBIT_CODE')]")
    private WebElement debitCreditDropdown;

    @FindBy(xpath = "//input[contains(@name,'BRANCH_ID')]")
    private WebElement branchIdField;

    @FindBy(xpath = "//input[contains(@name,'BENEFICIARY_BANK')]")
    private WebElement beneficiaryBankField;

    @FindBy(xpath = "//select[contains(@name,'SCOPE')]")
    private WebElement scopeDropdown;

    @FindBy(xpath = "//select[contains(@name,'INSTRUMENT')]")
    private WebElement instrumentDropdown;

    @FindBy(xpath = "//select[contains(@name,'TXN_CHANNEL_CODE')]")
    private WebElement transactionChannelDropdown;


    public void fillSearchCardholderNameField(String id) {
        searchTransactionId.clear();
        searchTransactionId.sendKeys(id);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectFirstCheckbox() {
        waits.waitForElementToBeClickableAndClick(firstAvailableCheckbox);
    }

    public void getFirstAvailableTransactionId() {
        scenarioDataContainer.putValue("transactionId", firstAvailableTransactionId.getText());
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

    public void navigateToTab(String tab) {
        String path = "//a[contains(@id,'tab')][contains(text(),'" + tab + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public boolean isRememberedAlertDescriptionPresent() {
        String path = "//td[contains(@class,'DESCRIPTION')][contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementVisibility(firstAlertRow);
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectFirstAvailableTransaction() {
        waits.waitForElementToBeClickableAndClick(firstAvailableTransaction);
    }

    public void clickLinkCardToCurrentAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkAccountToCurrentAlertIcon);
    }

    public void clickLinkTransactionToNewCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkTransactionToNewCaseIcon);
    }

    public void fillRequiredToCreateNewCaseFields() {
        waits.waitForElementVisibility(caseNameField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        caseNameField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("caseName", uniqueText);
        waits.waitForElementVisibility(caseDescriptionField);
        caseDescriptionField.sendKeys(utils.getTextWithUniqueTimestamp("BEAST text"));
    }

    public void clickContinue() {
        waits.waitForElementToBeClickableAndClick(continueButton);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void clickLinkTransactionToExistingCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkTransactionToExistingCaseIcon);
    }

    public void findCaseById(String caseId) {
        waits.waitForElementVisibility(caseIdField);
        caseIdField.clear();
        caseIdField.sendKeys(caseId);
        searchButton.click();
    }

    public void getFirstCaseId() {
        String caseId = firstCaseId.getText();
        String selectedCaseId = caseId.substring(7);
        scenarioDataContainer.putValue("caseId", selectedCaseId);
        System.out.println("RRR caseId:" + scenarioDataContainer.getValue("caseId") + ".");
    }

    public void selectFirstCase() {
        waits.waitForElementToBeClickableAndClick(firstCaseId);
    }

    public void makeSureThatTransactionViewIsSetTo(String view) {
        waits.waitForElementToBeClickableAndClick(selectTransactionViewArrow);
        if (view.equals("Transactions")) {
            waits.waitForElementToBeClickableAndClick(standardTransactionOption);
        } else if (view.equals("CB Transactions")) {
            waits.waitForElementToBeClickableAndClick(cbTransactionOption);
        }
    }

    public void maximiseOtherTransactionAttributesSection() {
        if (!utils.isElementPresent(otherTransactionAttributesMinusSign)) {
            waits.waitForElementToBeClickableAndClick(otherTransactionAttributesSection);
        }
    }

    public void fillAllTransactionFields(Transactions transactions, List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Transaction Id":
                        waits.waitForElementVisibility(transactionIdField);
                        transactionIdField.clear();
                        transactionIdField.sendKeys(transactions.getTransactionId());
                        break;
                    case "Transaction Date From":
                        waits.waitForElementVisibility(transactionDateFromField);
                        transactionDateFromField.clear();
                        transactionDateFromField.sendKeys(transactions.getTransactionDateFrom());
                        break;
                    case "Transaction Date To":
                        waits.waitForElementVisibility(transactionDateToField);
                        transactionDateToField.clear();
                        transactionDateToField.sendKeys(transactions.getTransactionDateTo());
                        break;
                    case "Value From":
                        waits.waitForElementVisibility(valueFromField);
                        valueFromField.clear();
                        valueFromField.sendKeys(transactions.getValueFrom());
                        break;
                    case "Value To":
                        waits.waitForElementVisibility(valueToField);
                        valueToField.clear();
                        valueToField.sendKeys(transactions.getValueTo());
                        break;
                    case "Originating Customer":
                        waits.waitForElementVisibility(originatingCustomerField);
                        originatingCustomerField.clear();
                        originatingCustomerField.sendKeys(transactions.getOriginatingCustomer());
                        break;
                    case "Account ID":
                        waits.waitForElementVisibility(accountIdField);
                        accountIdField.clear();
                        accountIdField.sendKeys(transactions.getAccountId());
                        break;
                    case "Origination Date From":
                        waits.waitForElementVisibility(originationDateFromField);
                        originationDateFromField.clear();
                        originationDateFromField.sendKeys(transactions.getOriginationDateFrom());
                        break;
                    case "Origination Date To":
                        waits.waitForElementVisibility(originationDateToField);
                        originationDateToField.clear();
                        originationDateToField.sendKeys(transactions.getOriginationDateTo());
                        break;
                    case "Beneficiary Customer":
                        waits.waitForElementVisibility(beneficiaryCustomerField);
                        beneficiaryCustomerField.clear();
                        beneficiaryCustomerField.sendKeys(transactions.getBeneficiaryCustomer());
                        break;
                    case "Teller ID":
                        waits.waitForElementVisibility(tellerIdField);
                        tellerIdField.clear();
                        tellerIdField.sendKeys(transactions.getTellerId());
                        break;
                    case "Originating Bank":
                        waits.waitForElementVisibility(originatingBankField);
                        originatingBankField.clear();
                        originatingBankField.sendKeys(transactions.getOriginatorBank());
                        break;
                    case "Transaction Type":
                        waits.waitForElementVisibility(transactionTypeDropdown);
                        utils.selectElementByVisibleText(transactionTypeDropdown, transactions.getTransactionType());
                        break;
                    case "Original Currency":
                        waits.waitForElementVisibility(originalCurrencyDropdown);
                        utils.selectElementByVisibleText(originalCurrencyDropdown, transactions.getOriginalCurrency());
                        break;
                    case "Debit Credit":
                        waits.waitForElementVisibility(debitCreditDropdown);
                        utils.selectElementByVisibleText(debitCreditDropdown, transactions.getDebitCredit());
                        break;
                    case "Branch ID":
                        waits.waitForElementVisibility(branchIdField);
                        branchIdField.clear();
                        branchIdField.sendKeys(transactions.getBranchId());
                        break;
                    case "Beneficiary Bank":
                        waits.waitForElementVisibility(beneficiaryBankField);
                        beneficiaryBankField.clear();
                        beneficiaryBankField.sendKeys(transactions.getBeneficiaryBank());
                        break;
                    case "Scope":
                        waits.waitForElementVisibility(scopeDropdown);
                        utils.selectElementByVisibleText(scopeDropdown, transactions.getScope());
                        break;
                    case "Instrument":
                        waits.waitForElementVisibility(instrumentDropdown);
                        utils.selectElementByVisibleText(instrumentDropdown, transactions.getInstrument());
                        break;
                    case "Transaction Channel":
                        waits.waitForElementVisibility(transactionChannelDropdown);
                        utils.selectElementByVisibleText(transactionChannelDropdown,
                                transactions.getTransactionChannel());
                        break;
                    default:
                        break;
                }
            }
        }
    }
}