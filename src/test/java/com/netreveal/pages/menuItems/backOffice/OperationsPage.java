package com.netreveal.pages.menuItems.backOffice;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.OperationSearch;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class OperationsPage extends CommonNetRevealPage<OperationsPage> {
    public static OperationsPage initOperationsPage() {
        return new OperationsPage().get();
    }

    @FindBy(xpath = "//input[contains(@name, 'OPERATION_ID')]")
    private WebElement operationId;

    @FindBy(xpath = "//input[contains(@name, 'ORIG_BENE_REF_ID')]")
    private WebElement customerId;

    @FindBy(xpath = "//select[contains(@name, 'TXN_TYPE_CODE')]")
    private WebElement operationType;

    @FindBy(xpath = "//input[contains(@name, 'ORIG_BENE_NAME')]")
    private WebElement customerName;

    @FindBy(xpath = "//select[contains(@name, 'TXN_CHANNEL_CODE')]")
    private WebElement operationChannel;

    @FindBy(xpath = "//select[contains(@name, 'CURRENCY_CODE_BASE')]")
    private WebElement originalCurrency;

    @FindBy(xpath = "//select[contains(@name, 'POLICY_ID')]")
    private WebElement includePolicy;

    @FindBy(xpath = "//input[contains(@name, 'RUN_TIMESTAMP_FROM')]")
    private WebElement operationDateBetweenFrom;

    @FindBy(xpath = "//input[contains(@name, 'RUN_TIMESTAMP_TO')]")
    private WebElement operationDateBetweenTo;

    @FindBy(xpath = "//select[contains(@name, 'CREDIT_DEBIT_CODE')]")
    private WebElement debitCredit;

    @FindBy(xpath = "//input[contains(@name, 'TXN_AMOUNT_BASE_FROM')]")
    private WebElement valueFrom;

    @FindBy(xpath = "//input[contains(@name, 'TXN_AMOUNT_BASE_TO')]")
    private WebElement valueTo;

    @FindBy(xpath = "//span[@id = 'Search_spanicon']")
    private WebElement searchButton;

    public void openFirstOperationFromList() {
        String path = "(//tr[@role = 'row' and @class]/child::td/a)[1]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public int getCountOfErrorMessages() {
        By xpath = By.xpath("//div[contains(@class, 'error')]");
        return driver.findElements(xpath).size();
    }

    /**
     * @param operationSearch - separate object of Operation Search
     * @param mapList - mapping list
     */
    public void fillOperationSearchFields(OperationSearch operationSearch, List<Map<String, String>> mapList) {
        expandAllCollapsedElementsOnPage();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Operation ID":
                        waits.waitForElementVisibility(operationId);
                        operationId.clear();
                        operationId.sendKeys(operationSearch.getOperationId());
                        break;
                    case "Customer ID":
                        waits.waitForElementVisibility(customerId);
                        customerId.clear();
                        customerId.sendKeys(operationSearch.getCustomerId());
                        break;
                    case "Operation Type":
                        waits.waitForElementVisibility(operationType);
                        utils.selectElementByVisibleText(operationType, operationSearch.getOperationType());
                        break;
                    case "Customer Name":
                        waits.waitForElementVisibility(customerName);
                        customerName.clear();
                        customerName.sendKeys(operationSearch.getCustomerName());
                        break;
                    case "Operation Channel":
                        waits.waitForElementVisibility(operationChannel);
                        utils.selectElementByVisibleText(operationChannel, operationSearch.getOperationChannel());
                        break;
                    case "Original Currency":
                        waits.waitForElementVisibility(originalCurrency);
                        utils.selectElementByVisibleText(originalCurrency, operationSearch.getOriginalCurrency());
                        break;
                    case "Include Policy":
                        waits.waitForElementVisibility(includePolicy);
                        utils.selectElementByVisibleText(includePolicy, operationSearch.getIncludePolicy());
                        break;
                    case "Operation Date Between From":
                        waits.waitForElementVisibility(operationDateBetweenFrom);
                        operationDateBetweenFrom.clear();
                        operationDateBetweenFrom.sendKeys(operationSearch.getOperationDateBetweenFrom());
                        break;
                    case "Operation Date Between To":
                        waits.waitForElementVisibility(operationDateBetweenTo);
                        operationDateBetweenTo.clear();
                        operationDateBetweenTo.sendKeys(operationSearch.getOperationDateBetweenTo());
                        break;
                    case "Debit/Credit":
                        waits.waitForElementVisibility(debitCredit);
                        utils.selectElementByVisibleText(debitCredit, operationSearch.getDebitCredit());
                        break;
                    case "Value From":
                        waits.waitForElementVisibility(valueFrom);
                        valueFrom.clear();
                        valueFrom.sendKeys(operationSearch.getValueFrom());
                        break;
                    case "Value To":
                        waits.waitForElementVisibility(valueTo);
                        valueTo.clear();
                        valueTo.sendKeys(operationSearch.getValueTo());
                        break;
                    default:
                        break;
                }
            }
        }
    }
}
