package com.netreveal.pages.workflows.alertsWorkflows;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AssignAlertFindUserPage extends CommonNetRevealPage<AssignAlertFindUserPage> {
    public static AssignAlertFindUserPage initAssignAlertFindUserPage() {
        return new AssignAlertFindUserPage().get();
    }

    @FindBy(xpath = "//input[contains(@name,\'USER_NAME\')]")
    private WebElement nameInput;

    @FindBy(xpath = "//a[contains(@id,\'Search\')]")
    private WebElement searchButton;

    public void findAndSelectUser(String name) {
        waits.waitForElementVisibility(nameInput);
        nameInput.sendKeys(name);

        waits.waitForElementVisibility(searchButton);
        searchButton.click();

        String selectUserXpath = "//a[contains(@title,\'Select User\')][contains(.,\'"
                + name + "\')]";
        driver.findElement(By.xpath(selectUserXpath)).click();
    }
}
