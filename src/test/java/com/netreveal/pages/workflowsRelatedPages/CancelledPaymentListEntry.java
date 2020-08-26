package com.netreveal.pages.workflowsRelatedPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CancelledPaymentListEntry extends CommonNetRevealPage<CancelledPaymentListEntry> {

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id,'EntryKeyActions')]")
    private WebElement cplKeyActionsSection;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id,'EntryOriginalMessage')]")
    private WebElement originalSwiftMessageSection;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id,'EntryRequestorsComment')]")
    private WebElement requestorsCommentSection;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id,'CPL_EntryInfo')]")
    private WebElement cplEntryInfo;

    @FindBy(xpath = "//span[text()='Reject']")
    private WebElement rejectButton;

    @FindBy(xpath = "//span[text()='Add']")
    private WebElement addButton;

    public static CancelledPaymentListEntry initCancelledPaymentListEntry() {
        return new CancelledPaymentListEntry().get();
    }

    public void perfomAction(String actionButton) {
        waits.waitForElementToBeClickableAndClick(cplKeyActionsSection.findElement(By.xpath(".//span[text()='"
                + actionButton + "']")));
    }

    public String getComment() {
        waits.waitForElementVisibility(requestorsCommentSection);
        return requestorsCommentSection.findElement(By.xpath(".//span[contains(@class,'pairRight')")).getText();
    }

    public String getOriginalSwiftMessage() {
        waits.waitForElementVisibility(originalSwiftMessageSection);
        return originalSwiftMessageSection.findElement(By.xpath(".//span[contains(@class,'pairRight')")).getText();
    }
}
