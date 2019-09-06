package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.SimpleSupport;
import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.Calendar;
import java.util.List;
import java.util.Map;

public class CaseDetailsPage extends CommonNetRevealPage<CaseDetailsPage> {
    public static CaseDetailsPage initCaseDetailsPage() {
        return new CaseDetailsPage().get();
    }

    @FindBy(xpath = "//div[@class='success' and contains(text(),'CFG-20009')"
            + " and contains(text(), 'Workflow action completed')]")
    private WebElement successLabel;

    @FindBy(id = "EIM_CaseEntitiesRelatedAlertstab")
    private WebElement relatedAlertsTab;

    @FindBy(id = "AML_CaseDetails_v32__ORGANIZATION_UNIT")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "F_EIM_u4eye_spanicon")
    private WebElement u4EyeActionButton;

    @FindBy(id = "AML__CaseDetails_CaseFlags")
    private WebElement caseFlagsSectionExpander;

    @FindBy(id = "popup_null__F_AML_PriorityFlag__F_EIM_CasePriorityFlagUpdatePopup")
    private WebElement priorityFlagChangePopUpLink;

    @FindBy(id = "F_EIM_CasePriorityFlagUpdatePopup__PRIORITY_FLAG")
    private WebElement priorityFlagDropdown;

    @FindBy(id = "F_EIM_CasePriorityFlagUpdatePopup__EIM_CustomerPersonalComment_1_3_1")
    private WebElement priorityFlagComment;

    @FindBy(id = "F_EIM_CasePriorityFlagUpdatePopupF_EIM_CasePriorityFlagSave10_spanicon")
    private WebElement priorityFlagSaveButton;

    @FindBy(id = "EIM_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update6_spanicon")
    private WebElement auditLogLink;

    @FindBy(id = "EIM_SearchAuditLog_1__EIM_SearchAuditLog_PerformedBetween_1__FROM")
    private WebElement fromDateAudiLogInput;

    @FindBy(id = "Search_spanicon")
    private WebElement searchAuditLogButton;

    @FindBy(xpath = "//table[@id=\"F_EIM_AuditLog_listTable\"]/tbody")
    private WebElement auditLogTable;

    public void selectTheFirstRelatedAlert() throws Exception {
        waits.waitForElementToBeClickableAndClick(relatedAlertsTab);
        waits.waitForElementVisibility(
                By.xpath("//table[@id=\"EIM_CaseEntitiesRelatedAlerts_interactiveListTable\"]/tbody"));
        List<WebElement> relatedAlerts = driver.findElements(
                By.xpath("//table[@id=\"EIM_CaseEntitiesRelatedAlerts_interactiveListTable\"]/tbody"
                        + "//td[contains(@class,'ALERT_IDENTIFIER')]/a"));
        if (relatedAlerts.isEmpty()) {
            throw new Exception("List of Related Alerts contains no rows!");
        }
        waits.waitForElementToBeClickableAndClick(relatedAlerts.get(0));
    }

    public void click4EyeActionButton() {
        waits.waitForElementToBeClickableAndClick(u4EyeActionButton);
    }

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void changePriorityFlagTo(boolean flag) {
        try {
            waits.waitForElementVisibility(priorityFlagChangePopUpLink, 1);
            priorityFlagChangePopUpLink.click();
        } catch (Exception e) {
            waits.waitForElementToBeClickableAndClick(caseFlagsSectionExpander);
            waits.waitForElementToBeClickableAndClick(priorityFlagChangePopUpLink);
        }
        waits.waitForElementVisibility(priorityFlagDropdown);
        waits.waitForElementVisibility(priorityFlagComment);
        if (flag) {
            utils.selectElementByVisibleText(priorityFlagDropdown, "Yes");
        } else {
            utils.selectElementByVisibleText(priorityFlagDropdown, "No");
        }
        priorityFlagComment.sendKeys("AutoTest");
        waits.waitForElementToBeClickableAndClick(priorityFlagSaveButton);
    }

    public boolean isSuccessLabelVisible() {
        waits.waitForElementVisibility(successLabel);
        return successLabel.isDisplayed();
    }

    public void goToAuditLogAndListActions() {
        waits.waitForElementToBeClickableAndClick(auditLogLink);
        waits.waitForElementVisibility(fromDateAudiLogInput);
        fromDateAudiLogInput.clear();
        fromDateAudiLogInput.sendKeys(new SimpleSupport().getDateString(
                Calendar.getInstance().getTime()));
        waits.waitForElementToBeClickableAndClick(searchAuditLogButton);
    }

    public boolean isActionCorrectlyVisibleInAuditLog(Map<String, String> data) throws Exception {
        List<WebElement> logRows = auditLogTable.findElements(
                By.xpath(".//tr[contains(@id, 'F_EIM_AuditLogrow')]"));
        if (logRows.isEmpty()) {
            throw new Exception("Exception: The log table contain no rows or couldn't find any!");
        }
        for (WebElement row : logRows) {
            if (rowContainsCorrectData(row, data)) {
                return true;
            }
        }
        return false;
    }

    private boolean rowContainsCorrectData(WebElement row, Map<String, String> expectedData) throws Exception {
        //todo: lw0: consider refactoring with no switch/case
        if (expectedData.isEmpty()) {
            throw new Exception("Exception: Expected Data is empty!");
        }

        waits.waitForElementVisibility(row);
        boolean rowIsCorrect = true;
        for (String key : expectedData.keySet()) {
            try {
                switch (key) {
                    case "Date":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditLog_Date' and contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    case "Action":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditLog_Action' and contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    case "Comment":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditLog_CommentText']/textarea[contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    case "PerformedBy":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditLog_PerformedBy' and contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    case "FromStatus":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditLog_FromStatus' and contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    case "ToStatus":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditLog_ToStatus' and contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    case "Reason":
                        rowIsCorrect = rowIsCorrect && row.findElement(
                                By.xpath("td[@class='cell_EIM_AuditLog_Reason' and contains(text(), '"
                                        + expectedData.get(key) + "')]"))
                                .isDisplayed();
                        break;
                    default:
                        throw new Exception("Exception: Expected data field not recognised!"
                                + "\nAvailable fields are:"
                                + " Date, Action, Comment, PerformedBy, FromStatus, ToStatus, Reason");
                }
            } catch (NoSuchElementException e) {
                return false;
            }
        }
        return rowIsCorrect;
    }
}
