package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class TransactionWorklistPage extends CommonNetRevealPage<TransactionWorklistPage> {
    public static TransactionWorklistPage initTransactionWorklistPage() {
        return new TransactionWorklistPage().get();
    }

    @FindBy(className = "minMaxButton")
    private WebElement maximiseButton;

    @FindBy(id = "acq_send_realtime_message_section__acq_message_text")
    private WebElement messageText;

    @FindBy(id = "Send_spanicon")
    private WebElement sendButton;

    @FindBy(id = "WLM_TransactionWorklist_Parameters__WLM_Work_TransRef_EimInt_v46")
    private WebElement transactionReference;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//div[@class='DataTables_sort_wrapper' and contains(text(), "
            + "'Alert Date/Time')]/span[@class='DataTables_sort_icon css_right ui-icon ui-icon-triangle-1-n']")
    private WebElement sortByAlertDateTimeButton;

    @FindBy(xpath = "//td[@class='NO_OF_ALERTS' and contains(text(), 'WSR']")
    private WebElement firstAlert;

    @FindBy(xpath = "//tr[@id='3195']/td[5]")
    private WebElement firstMatch;

    private String sepaTestMessageText = "message number 1";

    private String txID = "T05+2916/2685489";

    public void clickMaximiseButton() {
        waits.waitForElementInvisibility(maximiseButton);
        waits.waitForElementToBeClickable(maximiseButton);
        maximiseButton.click();
    }

    public void sendTestMessage() {
        messageText.sendKeys(sepaTestMessageText);
        sendButton.click();
    }

    public void filterByTxIDAndSelectTheLatestAlert() {
        clickMaximiseButton();
        waits.waitForElementInvisibility(transactionReference);
        transactionReference.sendKeys(txID);
        searchButton.click();
    }

    public void sortAlertsByAlertDateTimeAndSelectFirstAlert() {
        sortByAlertDateTimeButton.click();
        firstAlert.click();
    }
}