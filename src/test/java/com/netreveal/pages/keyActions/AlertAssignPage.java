package com.netreveal.pages.keyActions;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AlertAssignPage extends CommonNetRevealPage<AlertAssignPage> {
    public static AlertAssignPage initAlertAssignPage() {
        return new AlertAssignPage().get();
    }

    @FindBy(xpath = "(//table//table)[2]")
    private WebElement resultsTable;

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//input[contains(@name,\'USER_NAME\')]")
    private WebElement userSearch;

    public void clickOnTheUser(String username) {
        waits.waitForElementVisibility(userSearch);
        userSearch.sendKeys(username);
        searchButton.click();
        waits.waitForElementVisibility(resultsTable);
        driver.findElement(By.xpath("//a[contains(text(),\"" + username + "\")]")).click();
    }
}
