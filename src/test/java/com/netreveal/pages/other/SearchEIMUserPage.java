package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class SearchEIMUserPage extends CommonNetRevealPage<SearchEIMUserPage> {
    public static SearchEIMUserPage initSearchCasePage() {
        return new SearchEIMUserPage().get();
    }

    @FindBy(id = "GI__SearchUser__EIM_searchEIMUser_userName_3")
    private WebElement userName;

    @FindBy(id = "GI__SearchUser__GROUP_ID")
    private WebElement inGroupSelect;

    @FindBy(id = "Search")
    private WebElement searchButton;

    public boolean isInGroupOptionPresent(String option) {
        try {
            new Select(inGroupSelect).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void selectInGroup(String group) {
        waits.waitForElementToBeClickable(inGroupSelect);
        utils.selectElementByVisibleText(inGroupSelect, group);
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void searchForUser(String group) {
        selectInGroup(group);
    }

    public void assignAlertToUser(String user) {
        String path = "(//td[contains(@class,'')]/a[contains(text(),\'" + user + "\')])";
        waits.waitForElementVisibility(By.xpath(path));
        WebElement firstAlert = driver.findElement(By.xpath(path));
        firstAlert.click();
    }


}
