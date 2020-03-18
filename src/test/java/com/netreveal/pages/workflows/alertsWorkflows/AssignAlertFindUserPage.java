package com.netreveal.pages.workflows.alertsWorkflows;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AssignAlertFindUserPage extends CommonNetRevealPage<AssignAlertFindUserPage> {
    public static AssignAlertFindUserPage initAssignAlertFindUserPage() {
        return new AssignAlertFindUserPage().get();
    }

    @FindBy(id = "EIM_searchEIMUser_8__EIM_searchEIMUser_userName_8")
    private WebElement nameInput;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    public void findAndSelectUser(String name) {
        waits.waitForElementVisibility(nameInput);
        nameInput.sendKeys(name);

        waits.waitForElementVisibility(searchButton);
        searchButton.click();

        String selectUserXpath = "//a/span[contains(text(), '" + name + "')]";
        driver.findElement(By.xpath(selectUserXpath)).click();
    }
}
