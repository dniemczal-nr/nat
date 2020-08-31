package com.netreveal.pages.workflowsRelatedPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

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
        return requestorsCommentSection.findElement(By.xpath(".//span[contains(@class,'pairRight')]")).getText();
    }

    public String getOriginalSwiftMessage() {
        waits.waitForElementVisibility(originalSwiftMessageSection);
        return originalSwiftMessageSection.findElement(By.xpath(".//span[contains(@class,'pairRight')]")).getText();
    }

    public Map<String, String> getCancelledPaymentListEntryInfoMappedMessage() {
        waits.waitForElementVisibility(cplEntryInfo);

        @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id,'CPL_EntryInfo')]")
        private ;

        @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id,'CPL_EntryInfo')]//span[contains("
                + "//input")
        private List<WebElement> cplEntryInfoValues;

        List<WebElement> cplEntryInfoKeys = cplEntryInfo.findElements(By.xpath(".//span[contains(@class,'pairLeft')]"));
        List<WebElement> cplEntryInfoValues = cplEntryInfo.findElements(By.xpath(".//span[contains(@class,'pairRight')]"));


        Map<String, String> mappedMessage = new HashMap<>();
        for (int i = 0; i < cplEntryInfoKeys.size(); i++) {
            mappedMessage.put(cplEntryInfoKeys.get(i).getText(), cplEntryInfoValues.get(i).getText());
        }
        return mappedMessage;
    }
}
