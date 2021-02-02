package com.netreveal.pages.workflowsRelatedPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Scanner;

public class CancelledPaymentListEntry extends CommonNetRevealPage<CancelledPaymentListEntry> {

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id,'EntryKeyActions')]")
    private WebElement cplKeyActionsSection;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id,'EntryOriginalMessage')]")
    private WebElement originalSwiftMessageSection;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id,'EntryRequestorsComment')]")
    private WebElement requestorsCommentSection;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id,'CPL_EntryInfo')]")
    private WebElement cplEntryInfoSection;

    @FindBy(xpath = "//span[text()='Reject']")
    private WebElement rejectButton;

    @FindBy(xpath = "//span[text()='Add']")
    private WebElement addButton;

    public static CancelledPaymentListEntry initCancelledPaymentListEntry() {
        return new CancelledPaymentListEntry().get();
    }

    public void perfomAction(String actionButton) {
        waits.waitForElementToBeClickableAndClick(cplEntryInfoSection.findElement(By.xpath(".//span[text()='"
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

    public Map<String, String> getCancelledPaymentListEntryInfoMappedMessageWithoutAtIdAndValidToDate() {
        waits.waitForElementVisibility(cplEntryInfoSection);
        List<WebElement> cplEntryInfoKeys = cplEntryInfoSection.findElements(By.xpath(".//span[contains(@class,"
                + "'pairLeft')]/label[not(contains(text(),'AT_ID')) and not(contains(text(),'VALID_TO_DATE'))]"));
        List<WebElement> cplEntryInfoValues = cplEntryInfoSection.findElements(By.xpath(".//span[contains(@class,"
                + "'pairRight')]/input[not(contains(@name,'AT_ID')) and not(contains(@name,'VALID_TO_DATE'))]"));
        Map<String, String> mappedMessage = new HashMap<>();
        for (int i = 0; i < cplEntryInfoKeys.size(); i++) {
            if (!cplEntryInfoValues.get(i).getAttribute("value").isEmpty()) {
                mappedMessage.put(cplEntryInfoKeys.get(i).getText(),
                        cplEntryInfoValues.get(i).getAttribute("value"));
            }
        }
        return mappedMessage;
    }

    public String getValueFromFieldFromCplEntryInfoSection(String fieldName) {
        waits.waitForElementVisibility(cplEntryInfoSection);
        return cplEntryInfoSection.findElement(By.xpath(".//input[@name='" + fieldName + "']"))
                .getAttribute("value");
    }

    public void clearField(String fieldCaption) {
        WebElement field = cplEntryInfoSection.findElement(By.xpath(".//input[@name = '" + fieldCaption + "']"));
        field.clear();
    }

    public String getAmountFromOriginalMessageSection() {
        String originalSwiftMessage = getOriginalSwiftMessage();
        System.out.println(originalSwiftMessage);
        Scanner scanner = new Scanner(originalSwiftMessage);
        while (scanner.hasNextLine()) {
            String line = scanner.nextLine();
            if (line.contains("amount")) {
                String[] strings = line.split("amount = ");
                scanner.close();
                return strings[1].trim();
            }
        }
        scanner.close();
        return "something went bad";
    }
}