package com.netreveal.pages.workflows.alertsWorkflows;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AssignAlertFindUserPage extends CommonNetRevealPage<AssignAlertFindUserPage> {
    public static AssignAlertFindUserPage initAssignAlertFindUserPage() {
        return new AssignAlertFindUserPage().get();
    }

    @FindBy(xpath = "//input[contains(@id, 'userName')]")
    private WebElement nameInput;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    public void findAndSelectUser(String name) {
        waits.waitForElementVisibility(nameInput);
        nameInput.sendKeys(name);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementVisibility(searchButton);
        waits.waitForElementVisibility(nameInput);
        String selectUserXpath = "//a/span[contains(text(), '" + name + "')]";
        driver.findElement(By.xpath(selectUserXpath)).click();
    }
}
