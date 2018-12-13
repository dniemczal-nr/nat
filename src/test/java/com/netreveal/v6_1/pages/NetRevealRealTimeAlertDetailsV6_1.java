package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractNetRevealAssignAlert;
import com.netreveal.common.pages.AbstractNetRevealRealTimeAlertDetails;
import com.netreveal.common.support.RealTimeAlertDetails;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class NetRevealRealTimeAlertDetailsV6_1 extends AbstractNetRevealRealTimeAlertDetails {

    @FindBy(id = "NORD_WLMRTAlertDetails_1tab")
    private WebElement realTimeAlertDetailsHeader;

    @FindBy(css = "body > div.warning")
    private WebElement alertLocked;

    @FindBy(css = "#sectionContent-section3796 > form > div:nth-child(9) > div > span.pairRight > select")
    private WebElement selectWorkflowAction;

    @FindBy(id = "Perform")
    private WebElement perform;

    @FindBy(css = "#sectionContent-section3561 > table > tbody > tr:nth-child(2) > td:nth-child(1)"
            + " > span.pairRight.null")
    private WebElement status;

    @FindBy(css = "#sectionContent-section3561 > table > tbody > tr:nth-child(5) > td:nth-child(2)"
            + " > span.pairRight.null")
    private WebElement assignedTo;


    @Override
    public String getRealTimeAlertDetailsHeader() {
        Actions actions = new Actions(driver);
        actions.moveToElement(realTimeAlertDetailsHeader).pause(1000).perform();
        return realTimeAlertDetailsHeader.getText();
    }

    private void dropDownSelectByVisibleText(WebElement element, String visibleText) {
        Select dropDown = new Select(element);
        dropDown.selectByVisibleText(visibleText);
    }

    @Override
    public void selectWorkflowAction(RealTimeAlertDetails realTimeAlertDetails) {
        if (!realTimeAlertDetails.getSelectWorkflowAction().isEmpty()) {
            dropDownSelectByVisibleText(selectWorkflowAction, realTimeAlertDetails.getSelectWorkflowAction());
        }
    }

    @Override
    public AbstractNetRevealAssignAlert goToNetRevealAssignAlert() {
        perform.click();
        return new NetRevealAssignAlertV6_1().get();
    }

    @Override
    public String verifyStatus() {
        Actions actions = new Actions(driver);
        actions.moveToElement(status).pause(1000).perform();
        return status.getText();
    }

    @Override
    public String verifyAssignedUser() {
        Actions actions = new Actions(driver);
        actions.moveToElement(assignedTo).pause(1000).perform();
        return assignedTo.getText();
    }
}
