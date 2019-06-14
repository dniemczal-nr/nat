package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AlertEntitiesPage extends CommonNetRevealPage<AlertEntitiesPage> {
    public static AlertEntitiesPage initAlertEntitiesPage() {
        return new AlertEntitiesPage().get();
    }

    @FindBy(xpath = "//a[@id = 'EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCase"
            + "Information_Entities_TransactionsEIM_AlertDetailsAssembleViewCaseInformation_Entities40']")
    private WebElement entitiesTransactionDropdownItem;

    @FindBy(id = "//div[@id=\"EIM_EntityAlertTransactions_interactiveListTable_processing\"]")
    private WebElement processing;

    private AlertEntitiesPage alertEntitiesPage;

    public WebElement getEntitiesTransactionDropdownItem() {
        return entitiesTransactionDropdownItem;
    }

    public String getAccountingDateByTransactionId(String transactionId) {
        By processing = By.id("EIM_EntityAlertTransactions_interactiveListTable_processing");
        waits.waitForElementVisibility(processing);
        if (utils.isElementPresent(processing) && driver.findElement(processing).isDisplayed()) {
            waits.waitForElementInvisibility(processing);
        }
        WebElement accountingDateByTransactionId =
                driver.findElement(By.xpath("//tr[@id=\"" + transactionId + "\"]/td[@class=\" ORIGINATION_DATE\"]"));
        return accountingDateByTransactionId.getText();
    }

    public String getValueDateByTransactionId(String transactionId) {
        WebElement valueDateByTransactionId =
                driver.findElement(By.xpath("//tr[@id=\"" + transactionId + "\"]/td[@class = \" VALUE_DATE\"]"));
        return valueDateByTransactionId.getText();
    }

    public void waitForTransactionToBeDisplayed(String transactionId) {
        if (!utils.isElementPresent(By.xpath(
                "//td[contains(concat(' ',normalize-space(@class),' '),'SOURCE_TXN_NUM')]"
                        + "/a[contains(text(),'" + transactionId + "')]"))) {
            if (utils.isElementPresent(By.id(
                    "//div[@id=\"EIM_EntityAlertTransactions_interactiveListTable_processing\"]"))) {
                waits.waitForElementInvisibility(this.processing);
            }
        }
    }
}