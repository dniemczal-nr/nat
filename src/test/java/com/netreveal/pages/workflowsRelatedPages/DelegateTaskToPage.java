package com.netreveal.pages.workflowsRelatedPages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class DelegateTaskToPage extends CommonNetRevealPage<DelegateTaskToPage> {

    @FindBy(xpath = "//input[contains(@id,'userName')]")
    private WebElement nameTextField;

    @FindBy(xpath = "//span[contains(@id,'Search')]")
    private WebElement searchButton;

    public static DelegateTaskToPage initDelegateTaskToPage() {
        return new DelegateTaskToPage().get();
    }

    public void searchByUserName(String userName) {
        waits.waitForElementVisibility(nameTextField);
        utils.fillTextField(nameTextField, userName);
        searchButton.click();
        utils.waitForTableProcessingToFinish();
    }

    public void selectFirstMatchedUser() {
        waits.waitForElementToBeClickableAndClick(By.xpath("(//td[contains(@class,'UserName')]/a)[1]"));
    }
}