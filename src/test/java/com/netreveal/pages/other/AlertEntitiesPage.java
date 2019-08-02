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

    @FindBy(xpath = "(//td[@class=\" ORIGINATION_DATE\"])[1]")
    private WebElement firsTransactiontOriginDate;

    private AlertEntitiesPage alertEntitiesPage;

    public WebElement getEntitiesTransactionDropdownItem() {
        return entitiesTransactionDropdownItem;
    }

    public String getAccountingDateByTransactionId(String transactionId) {
        try {
            Thread.sleep(2000);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
        return driver.findElement(By.xpath(
                "//tr[@id=\"" + transactionId + "\"]/td[@class=\" ORIGINATION_DATE\"]")).getText();
    }

    public String getFirstAccountingOriginDate() {
        waits.waitForElementVisibility(firsTransactiontOriginDate);
        return firsTransactiontOriginDate.getText();
    }

    public String getValueDateByTransactionId(String transactionId) {
        return driver.findElement(By.xpath(
                "//tr[@id=\"" + transactionId + "\"]/td[@class = \" VALUE_DATE\"]")).getText();
    }

    public void waitForTransactionToBeDisplayed() {
        if (!utils.isElementPresent(firsTransactiontOriginDate)) {
            if (utils.isElementPresent(processing)) {
                waits.waitForElementInvisibility(processing);
            }
        }
    }
}