package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

import java.util.Calendar;

public class AmlAlertDetailsPage extends CommonNetRevealPage<AmlAlertDetailsPage> {
    public static AmlAlertDetailsPage initAmlAlertDetailsPage() {
        return new AmlAlertDetailsPage().get();
    }

    @FindBy(id = "AML__uAssignAlert_spanicon")
    private WebElement assignAlert;

    @FindBy(id = "EIM__uAlertAssignToMe_spanicon")
    private WebElement assignAlertToMe;

    @FindBy(id = "EIM_searchEIMUser__EIM_searchEIMUser_userName")
    private WebElement userSearch;

    @FindBy(id = "Rechercher_spanicon")
    private WebElement searchButton;

    @FindBy(id = "EIM_MatchingUserResults_listTable")
    private WebElement resultsTable;

    @FindBy(id = "EIM_ReasonAndCommentEdit__EIM_Comment")
    private WebElement commentField;

    @FindBy(id = "Sauvegarder_spanicon")
    private WebElement saveButton;

    @FindBy(xpath = "//span[@class=\"pairRight fieldspan_AML__Status_RO_v32 \"]")
    private WebElement alertStatus;

    @FindBy(id = "AML__SMAlertManagement_v32tab")
    private WebElement managementTab;

    @FindBy(xpath = "//span[@class=\"pairRight fieldspan_AML__AssignedTo_RO_v32 \"]")
    private WebElement assignedTo;

    @FindBy(id = "AML__PeopleAndDates_RO_v32")
    private WebElement peopleAndDates;

    @FindBy(id = "AML__uAskFrontOffice(Assigned)")
    private WebElement keyActionsMainAction;

    @FindBy(id = "AML__uCloseAlertNonSusp(Triage)_v32_spanicon")
    private WebElement keyActionsCloseInAbsenceOfAMLIndicia;

    @FindBy(id = "AML__uReopenAlert(ClosedNonSusp)_v32_spanicon")
    private WebElement keyActionsReopen;

    @FindBy(id = "EIM_AlertKeyActiontab")
    private WebElement alertKeyActionTab;


    public void selectAssignAlert(String action) {
        switch (action) {
            case "Nouvelle alerte":
                assignAlertToUser("admin");
                break;
            case "Assigner à moi-même":
                assignAlertToMe();
                break;
            default:
                System.out.println("Action not found");
                break;
        }
    }

    private void assignAlertToMe() {
        waits.waitForElementToBeClickable(assignAlertToMe);
        assignAlertToMe.click();
        waits.waitForElementVisibility(commentField);
        commentField.sendKeys("Automatic Test " + Calendar.getInstance().getTime());
        saveButton.click();
    }

    private void assignAlertToUser(String username) {
        waits.waitForElementToBeClickable(assignAlert);
        assignAlert.click();
        waits.waitForElementVisibility(userSearch);
        userSearch.sendKeys("a%");
        searchButton.click();
        waits.waitForElementVisibility(resultsTable);
        driver.findElement(By.xpath("//a[contains(text(),\"" + username + "\")]")).click();
        waits.waitForElementVisibility(commentField);
        commentField.sendKeys("Automatic Test " + Calendar.getInstance().getTime());
        saveButton.click();
    }

    public String getAlertStatus() {
        return alertStatus.getText();
    }

    public String getAssignedTo() {
        if (!assignedTo.isDisplayed()) {
            peopleAndDates.click();
            waits.waitForElementVisibility(assignedTo);
        }
        return assignedTo.getText();
    }

    public void selectManagementOfTheAlertTab() {
        managementTab.click();
    }

    public void keyActionsChoose(String option) {
        waits.waitForElementVisibility(keyActionsMainAction);
        Actions actions = new Actions(driver);
        switch (option) {
            case "Clôturer dans l’absence d’indice LCB":
                actions
                        .moveToElement(keyActionsMainAction)
                        .moveToElement(keyActionsCloseInAbsenceOfAMLIndicia)
                        .click(keyActionsCloseInAbsenceOfAMLIndicia)
                        .perform();
                break;
            default:
                actions.click();
                break;
        };
    }

    public String getAlertKeyActionTab() {
        return alertKeyActionTab.getText();
    }

    public String getKeyActionReopen() {
        return keyActionsReopen.getText();
    }
}
