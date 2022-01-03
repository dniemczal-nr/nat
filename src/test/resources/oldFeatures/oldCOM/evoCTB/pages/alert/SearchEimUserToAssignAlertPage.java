package com.netreveal.pages.alert;

import com.evoCTB.pages.CommonEvoCTBPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class SearchEimUserToAssignAlertPage extends CommonEvoCTBPage<com.evoCTB.pages.alert.SearchEimUserToAssignAlertPage> {
    public static com.evoCTB.pages.alert.SearchEimUserToAssignAlertPage initSearchEimUserToAssignAlertPage() {
        return new com.evoCTB.pages.alert.SearchEimUserToAssignAlertPage().get();
    }

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement search;

    @FindBy(xpath = "(//td[contains(@class,'AlertUserNameResults')]/a)[1]")
    private WebElement firstUserOnList;

    @FindBy(xpath = "//input[contains(@id,'userName')]")
    private WebElement groupNameTextField;

    public void chooseUserGroup(String userGroup) {
        String group = "%" + userGroup + "%";
        groupNameTextField.sendKeys(group);
        waits.waitForElementToBeClickableAndClick(search);
    }

    public void chooseUser() {
        waits.waitForElementToBeClickableAndClick(firstUserOnList);
    }

}