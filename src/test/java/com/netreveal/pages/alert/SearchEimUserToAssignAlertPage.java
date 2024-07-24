package com.netreveal.pages.alert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class SearchEimUserToAssignAlertPage extends CommonNetRevealPage<SearchEimUserToAssignAlertPage> {
    public static SearchEimUserToAssignAlertPage initSearchEimUserToAssignAlertPage() {
        return new SearchEimUserToAssignAlertPage().get();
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

    public SearchEimUserToAssignAlertPage typeUserNameToBeSearched(String user) {
        groupNameTextField.sendKeys(user + "%");
        return this;
    }

    public SearchEimUserToAssignAlertPage clickOnSearch() {
        waits.waitForElementToBeClickableAndClick(search);
        return this;
    }
}