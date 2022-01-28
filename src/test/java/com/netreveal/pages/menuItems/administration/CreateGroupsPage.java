package com.netreveal.pages.menuItems.administration;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.UserGroup;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.sql.Timestamp;
import java.text.SimpleDateFormat;

public class CreateGroupsPage extends CommonNetRevealPage<CreateGroupsPage> {

    @FindBy(xpath = "//input[contains(@id, 'GroupName')]")
    private WebElement groupName;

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
        waits.waitForElementVisibility(description);
        String formattedDate = new SimpleDateFormat("MM/dd/yyyy HH:mm:ss").format(timestamp);
        String uniqueGroupName = " TEST " +  formattedDate;
        groupName.sendKeys(userGroup.getName());
        groupName.sendKeys(uniqueGroupName);
        waits.waitForElementVisibility(description);
        description.sendKeys(userGroup.getDescription());
        saveButton.click();
    }
}
