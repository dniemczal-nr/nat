package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class TransactionWorklistPage extends CommonNetRevealPage {

    public static TransactionWorklistPage initTransactionWorklistPage() {
        return (TransactionWorklistPage) new TransactionWorklistPage().get();
    }

    @FindBy(xpath = "//a[@class=\"minMaxButton\"]")
    private WebElement maximizeButton;

    @FindBy(id = "WLM_TransactionWorklist_Parameters__WLM_Work_AlertDateBetween_EimInt_v46__FROM")
    private WebElement alertDateFrom;

    public String getAlertDateValue() {
        waits.waitForElementToBeClickable(maximizeButton);
        maximizeButton.click();
        waits.waitForElementVisibility(alertDateFrom);
        return alertDateFrom.getAttribute("Value");
    }
}
