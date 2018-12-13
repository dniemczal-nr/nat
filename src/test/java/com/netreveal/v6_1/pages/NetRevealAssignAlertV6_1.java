package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractNetRevealAssignAlert;
import com.netreveal.common.pages.AbstractNetRevealRealTimeAlertDetails;
import com.netreveal.common.support.AssignTo;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;

public class NetRevealAssignAlertV6_1 extends AbstractNetRevealAssignAlert {


    @FindBy(id = "WLM_AssignTotab")
    private WebElement assignToTab;

    @FindBy(id = "WLM_AssignTo__ASSIGNED_TO")
    private WebElement assignedTo;

    @FindBy(id = "Save_spanicon")
    private WebElement save;


    private WebElement waitForElementVisibility(By locator) {
        return new WebDriverWait(driver, 100)
                .until(ExpectedConditions.presenceOfElementLocated(locator));
    }

    public String goToAssignToTab() {
        waitForElementVisibility(By.id("WLM_AssignTotab"));
        Actions actions = new Actions(driver);
        actions.moveToElement(assignToTab).pause(1000).perform();
        return assignToTab.getText();
    }

    private void dropDownSelectByVisibleText(WebElement element, String visibleText) {
        Select dropDown = new Select(element);
        dropDown.selectByVisibleText(visibleText);
    }

    @Override
    public void selectAssignee(AssignTo assignTo) {
        if (!assignTo.getAssignTo().isEmpty()) {
            dropDownSelectByVisibleText(assignedTo, assignTo.getAssignTo());
        }
    }

    @Override
    public AbstractNetRevealRealTimeAlertDetails assignAlertToUser() {
        save.click();
        return new NetRevealRealTimeAlertDetailsV6_1().get();
    }
}
