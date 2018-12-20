package com.netreveal.v6_1.pages;

import com.netreveal.common.pages.AbstractAssignAlertPage;
import com.netreveal.common.pages.AbstractEmailReportsPage;
import com.netreveal.common.pages.AbstractRealTimeAlertDetailsPage;
import com.netreveal.common.support.RealTimeAlertDetails;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class RealTimeAlertDetailsPageV6_1 extends AbstractRealTimeAlertDetailsPage {

    @FindBy(id = "NORD_WLMRTAlertDetails_1tab")
    private WebElement realTimeAlertDetailsHeader;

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

    @FindBy(id = "WLM_WLMRTWorflowAction__workflowAuditComment")
    private WebElement auditComment;


    @Override
    public String getRealTimeAlertDetailsHeader() {
        waits.waitForElementVisibility(realTimeAlertDetailsHeader);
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
    public AbstractAssignAlertPage goToAssignAlert() {
        perform.click();
        return new AssignAlertPageV6_1().get();
    }

    @Override
    public AbstractEmailReportsPage goToEmailReports() {
        perform.click();
        return new EmailReportsPageV6_1().get();
    }

    public void performWorkflowAction() {
        if (selectWorkflowAction.getText().equals("Assign")) {
            goToAssignAlert();
            System.out.println("I am on Assign Page");
        } else {
            goToEmailReports();
            System.out.println("I am on Email Reports page");
        }
    }

    @Override
    public String verifyStatus() {
        return status.getText();
    }

    @Override
    public String verifyAssignedUser() {
        return assignedTo.getText();
    }

    @Override
    public void populateAuditComment() {
        auditComment.sendKeys("Test");
    }
}
