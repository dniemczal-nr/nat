package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;


public class AlertEntitiesPage extends CommonNetRevealPage<AlertEntitiesPage> {
    public static AlertEntitiesPage initAlertEntitiesPage() {
        return new AlertEntitiesPage().get();
    }

    @FindBy(xpath = "//a[@id = 'EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCase"
            + "Information_Entities_TransactionsEIM_AlertDetailsAssembleViewCaseInformation_Entities40']")
    private WebElement entitiesTransactionDropdownItem;

    public WebElement getEntitiesTransactionDropdownItem() {
        return entitiesTransactionDropdownItem;
    }

    private AlertEntitiesPage alertEntitiesPage;

    public String getAccountingDateByTransactionId(String transactionId) {
        By processing = By.id("EIM_EntityAlertTransactions_interactiveListTable_processing");
        if (utils.isElementPresent(processing) && driver.findElement(processing).isDisplayed()) {
            waits.waitForElementInvisibility(processing);
        }
        WebElement accountingDateByTransactionId =
                driver.findElement(By.xpath("//tr[@id=\"" + transactionId + "\"]/td[@class=\" ORIGINATION_DATE\"]"));
        return accountingDateByTransactionId.getText();
    }

    public String findElementFromEntitiesDropdownList(String value) {
        String elementPath = "";
        switch (value) {
            case "Transactions":
                elementPath = "";
                break;
            default:
                throw new NoSuchElementException("No such element.");
        }
        return elementPath;
    }
}