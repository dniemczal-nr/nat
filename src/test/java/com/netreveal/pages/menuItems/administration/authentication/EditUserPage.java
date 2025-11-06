package com.netreveal.pages.menuItems.administration.authentication;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class EditUserPage extends CommonNetRevealPage<EditUserPage> {
    public static EditUserPage initEditUserPage() {
        return new EditUserPage().get();
    }

    @FindBy(xpath = "//a[contains(@id,'Groups')]")
    private WebElement groupsTab;
    @FindBy(xpath = "//span[contains(@title,'Move to right')]")
    private WebElement moveToRightArrow;
    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void navigateToTab(String tabName) {
        String path = "//a[@data-toggle='tab' and contains(@id,'tab') and contains(text(),'" + tabName + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void addSpecifiedGroupsToUserGroups(List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                By groupOption = By.xpath("//option[text()='" + value + "']");
                waits.waitForElementToBeClickableAndClick(groupOption);
                moveToRightArrow.click();
            }
        }
    }
}