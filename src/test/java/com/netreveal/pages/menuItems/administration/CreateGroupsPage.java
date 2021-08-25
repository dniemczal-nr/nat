package com.netreveal.pages.menuItems.administration;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.UserGroup;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.sql.Timestamp;

public class CreateGroupsPage extends CommonNetRevealPage<CreateGroupsPage> {

    @FindBy(xpath = "//input[contains(@id, 'GroupName')]")
    private WebElement groupName;

    @FindBy(xpath = "//input[@name='NAME']")
    private WebElement groupName2;

    @FindBy(xpath = "//input[contains(@id, 'GroupDesc')]")
    private WebElement description;

    @FindBy(xpath = "//span[contains(@id, 'save')]")
    private WebElement saveButton;

    public static CreateGroupsPage initCreateGroupsPage() {
        return new CreateGroupsPage().get();
    }

    public void createGroup(UserGroup userGroup) {
        waits.waitForElementVisibility(groupName);
        Timestamp timestamp = new Timestamp(System.currentTimeMillis());
        groupName2.sendKeys("TEST" + timestamp);
        groupName2.sendKeys(userGroup.getName() + " " + timestamp);
        waits.waitForElementVisibility(description);
        description.sendKeys("TEST2");
        //description.sendKeys(userGroup.getDescription());
        saveButton.click();
    }
}
