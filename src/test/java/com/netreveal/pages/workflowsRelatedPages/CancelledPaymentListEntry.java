package com.netreveal.pages.workflowsRelatedPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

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
        List<WebElement> cplEntryInfoBody = cplEntryInfo.findElements(By.xpath("//tr"));


//        List<String> leftSideValues = cplEntryInfo.findElements(By.xpath(".//span[contains(@class,'pairLeft')]"))
//                .stream().map(WebElement::getText).collect(Collectors.toList());
//        List<String> rightSideValues = cplEntryInfo.findElements(By.xpath(".//span[contains(@class,'pairRight')]"))
//                .stream().map(WebElement::getText).collect(Collectors.toList());
//
//        Map<String,String> entryMap = new HashMap<>();
//        for (int i = 0; i < cplEntryInfoBody.size(); i++) {
//            entryMap.put(cplEntryInfoBody.get(i).getText(), rightSideValues.get(i));
//        }

        return entryMap;
    }
}
