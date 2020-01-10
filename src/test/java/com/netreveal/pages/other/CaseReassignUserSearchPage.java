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

    @FindBy(id = "EIM_searchEIMUserL2__EIM_searchEIMUser_userName_6_1_2")
    private WebElement userNameInput;

    @FindBy(xpath = "//div[@id='EIM_Results_3_2']/div/div[@class='nodata']")
    private WebElement noRowsFound;

    @FindBy(id = "outerSectionEIM_Results_3_2")
    private WebElement matchingUsersSection;

    public void findUser(String userName) throws Exception {
        waits.waitForElementVisibility(userNameInput);
        userNameInput.sendKeys(userName + Keys.ENTER);
        if (userName.contains("*")) {
            userName = userName.replace("*", "");
        }
        waits.waitForElementVisibility(matchingUsersSection);
        List<WebElement> userNames = driver.findElements(
                By.xpath("//tr/td/a[contains(text(),\"" + userName + "\")]"));
        if (!userNames.isEmpty()) {
            waits.waitForElementToBeClickableAndClick(userNames.get(0));
        } else {
            throw new Exception("There is no matching user!");
        }
    }
}