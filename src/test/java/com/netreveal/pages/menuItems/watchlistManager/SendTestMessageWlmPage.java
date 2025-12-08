package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CommonDataHolder;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.By;

import java.util.HashMap;
import java.util.List;

public class SendTestMessageWlmPage extends CommonNetRevealPage<SendTestMessageWlmPage> {

    @FindBy(xpath = "//select[@id='SYSWLMAP_TestMessage__DATA_SOURCE']")
    private WebElement dataSourceDropdown;
    @FindBy(xpath = "//textArea[@id='SYSWLMAP_TestMessage__SYSWLMAP_TestMessage_MessageInput']")
    private WebElement textArea;
    @FindBy(xpath = "//a[@id='Submit']")
    private WebElement submitButton;
    @FindBy(xpath = "//table[@class='ab-map-field']")
    private WebElement parsedFieldsTable;

    public static SendTestMessageWlmPage initSendTestMessageWlmPage() {
        return new SendTestMessageWlmPage().get();
    }

    public void selectDataSourceDropdown(String option) {
        waits.waitForElementToBeClickable(dataSourceDropdown);
        utils.chooseValueFromSelectDropdown(dataSourceDropdown, option);
    }

    public void enterSwiftMessageToTextArea(String swiftMessage) {
        utils.putTextIntoField(textArea, swiftMessage);
    }

    public void clickSubmitButton() {
        // waits.waitForElementToBeClickable(submitButton);
        utils.clickUsingJavascript(submitButton);
        // submitButton.click();
    }

    public void readAndRememberAllParsedFields() {
        HashMap<String, String> parsedFields = new HashMap<>(); 
        List<WebElement> rows = parsedFieldsTable.findElements(By.xpath(".//tr"));
        for (WebElement row : rows) {
            List<WebElement> cells = row.findElements(By.xpath(".//td"));
            String key = cells.get(0).getText();
            String value = cells.get(1).getText();
            if (parsedFields.containsKey(key)) {
                parsedFields.put(key, parsedFields.get(key) + value);
            } else {
                parsedFields.put(key, value);
            }
        }
        CommonDataHolder.getInstance().setParsedFields(parsedFields);
    }

    public void readAndPrintAllParsedFields() {
        HashMap<String, String> parsedFields = new HashMap<>();
        List<WebElement> rows = parsedFieldsTable.findElements(By.xpath(".//tr"));
        for (WebElement row : rows) {
            List<WebElement> cells = row.findElements(By.xpath(".//td"));
            String key = cells.get(0).getText();
            String value = cells.get(1).getText();
            if (parsedFields.containsKey(key)) {
                parsedFields.put(key, parsedFields.get(key) + value);
            } else {
                parsedFields.put(key, value);
            }
        }
        System.out.println(parsedFields);
    }
}
