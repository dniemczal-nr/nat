package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class CaseReassignUserSearchPage extends CommonNetRevealPage<CaseReassignUserSearchPage> {
    public static CaseReassignUserSearchPage initCaseReassignUserSearchPage() {
        return new CaseReassignUserSearchPage().get();
    }

    @FindBy(xpath = "//span/input[contains(@id,'EIM_searchEIMUser_userName')]")
    private WebElement userNameInput;

    @FindBy(xpath = "//div[contains(@id,'EIM_Results_3')]/div/div[@class='nodata']")
    private WebElement noRowsFound;

    @FindBy(xpath = "//div[contains(@id,'outerSectionEIM_Results_3')]")
    private WebElement matchingUsersSection;

    public void findUser(String userName) throws Exception {
        waits.waitForElementVisibility(userNameInput);
        userNameInput.sendKeys(userName + Keys.ENTER);
        if (userName.contains("*")) {
            userName = userName.replace("*", "");
        }
        waits.waitForElementVisibility(matchingUsersSection);
        System.out.println("!!!!!!!!!!!!!!!!!!!!!!!!!test!!!!!!!!!!!!!!!!!!!!!!!");
        List<WebElement> userNames = driver.findElements(
                By.xpath("//tr/td/a[contains(text(),\"" + userName + "\")]"));
        if (!userNames.isEmpty()) {
            waits.waitForElementToBeClickableAndClick(userNames.get(0));
        } else {
            throw new Exception("There is no matching user!");
        }
    }
}