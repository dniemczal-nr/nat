package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.valuesMaps.MapOfKeyActions;
import com.util.valuesMaps.MapsOfNames;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.*;

public class CaseDetailsPage extends CommonNetRevealPage<CaseDetailsPage> {
    public static CaseDetailsPage initCaseDetailsPage() {
        return new CaseDetailsPage().get();
    }

    @FindBy(xpath = "(//div[contains(concat(\' \',normalize-space(@class),\' \'),\' collapsibleButtons \')])[2]/a[1]")
    private WebElement firstAction;

    @FindBy(xpath = "//td[contains(@class,\'cell_EIM_CaseList_CaseID\')]")
    private List<WebElement> listOfLinkedCases;

    @FindBy(xpath = "//a[*[text()[normalize-space()=\'Subjects\']]]")
    private WebElement subjectsIcon;

    @FindBy(id = "CNCA_ViewAssembleCaseInformationCaseDetailsCF_CaseClaimParties3")
    private WebElement claimPartiesIcon;

    @FindBy(xpath = "//a[contains(@title,\'Alerts, Accounts, Cards and Transactions\')]")
    private WebElement entitiesIcon;

    @FindBy(id = "CNCA_ViewAssembleCaseInformationCaseDetailsCNCA_btnContent5_spanicon")
    private WebElement contentIcon;

    @FindBy(id = "CNCA_ViewAssembleCaseInformationCaseDetailsEIM_btnNarrative6_spanicon")
    private WebElement narrativeIcon;

    @FindBy(id = "CNCA_ViewAssembleCaseInformationCaseDetailsEIM_CaseAuditLog_Update7_spanicon")
    private WebElement auditIcon;

    

    //Above where added
    @FindBy(id = "AML_CaseDetails_v32__ORGANIZATION_UNIT")
    private WebElement organizationUnitDropDown;
    
    @FindBy(xpath = "//span[contains(@class,\'fieldspan_EIM__CaseDetails_AssignedTo\')]")
    private WebElement assignedTo;

    @FindBy(xpath = "//img[@class='SectionDivider']")
    private WebElement sectionDivider;

    @FindBy(xpath = "//a[span[img[contains(@alt,\'Audit history\')]]]")
    private WebElement auditLog;

    //More
    @FindBy(xpath = "//a[contains(text(),\'Current Alerts\')]")
    private WebElement currentAlerts;

    @FindBy(xpath = "//a[contains(@title,\'Link an Alert to the Case\')]")
    private WebElement linkAlertToCaseButton;

    @FindBy(xpath = "(//tr/td[contains(@class,\'ALERT_IDENTIFIER\')]//a)[1]")
    private WebElement firstAlertIdCurrentAlerts;

    @FindBy(xpath = "(//tr/td[contains(@class,\'UNLINK_IMG_SRC\')]//a)[1]")
    private WebElement unlinkFirstListedAlert;

    @FindBy(xpath = "//a[contains(text(),\'Linked Cases\')]")
    private WebElement linkedCasesTab;

    @FindBy(xpath = "//a[contains(@title,\'Link another Case to this Case\')]")
    private WebElement linkToAnotherCaseButton;

    @FindBy(xpath = "(//tr/td[contains(@class,\'cell_EIM_CaseList_UnlinkCaseFromCase\')]/a)[1]")
    private WebElement unlinkFirstLinkedCase;

    //use for refactoring Audit Log
    @FindBy(xpath = "//a[*[text()[normalize-space()=\'Case Details\']]]")
    private WebElement caseDetailsAssemble;

    @FindBy(xpath = "//div[@class=\"warning\"]")
    private WebElement warning;

    @FindBy(xpath = "//a[text()[normalize-space()=\'Next\']]")
    private WebElement nextResultPage;

    @FindBy(id = "back")
    private WebElement backButton;

    @FindBy(xpath = "//a[contains(@title,\'Case Tasks\')]")
    private WebElement tasksIcon;

    @FindBy(xpath = "//a[contains(@title,\'Create New Task\')]")
    private WebElement newTasksIcon;

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public String getAssignedToValue() {
        openCaseManagementSection();
        waits.waitForElementVisibility(assignedTo);
        return assignedTo.getText();
    }

    private void openCaseManagementSection() {
        if (!assignedTo.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(sectionDivider);
        }
    }

    public void goToAuditLog() {
        waits.waitForElementToBeClickable(auditLog);
        new Actions(driver).pause(3000)
                .moveToElement(auditLog)
                .click()
                .build()
                .perform();
    }

    /**
     *
     * @param list
     */
    public void editAndUpdateFields(List<Map<String, String>> list) {
        openCaseManagementSection();
        for (Map<String, String> aList : list) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                WebElement element = returnWebElementByNameValue(field);
                if (doesElementHaveDropdown(element)) {
                    selectElementByVisibleText(element, value);
                } else {
                    enterValueToFieldOnPage(value, element);
                }
            }
        }
    }
    
    private WebElement returnWebElementByNameValue(String nameFieldValue) {
        return mapFunction.returnWebElementFromMapOrAllMapValues(MapsOfNames.MAP_OF_CASE_DETAILS_NAME_FIELDS,
                nameFieldValue);
    }

    public void clickUpdate() {
        WebElement updateButton = returnButtonByNamePart("Update");
        if (utils.isElementPresent(updateButton)) {
            updateButton.click();
        }
        dateFromServer.saveDateToCommonContainer();
    }

    public void clickOnEntitiesIcon() {
        waits.waitForElementToBeClickableAndClick(entitiesIcon);
    }

    public void clickOnCurrentAlertsTab() {
        waits.waitForElementToBeClickableAndClick(currentAlerts);
    }

    public void saveFirstAlertIdListedInCurrentAlertsTabOnCase() {
        waits.waitForElementVisibility(firstAlertIdCurrentAlerts);
        commonDataContainer.putValue("alertid", firstAlertIdCurrentAlerts.getText());
    }

    public void unlinkFirstListedAlertInCurrentAlertsTab() {
        waits.waitForElementToBeClickableAndClick(unlinkFirstListedAlert);
    }

    public void goBackToCaseDetailsUsingCaseDetailsLink() {
        waits.waitForElementToBeClickableAndClick(caseDetailsAssemble);
    }

    public void selectCaseAction(String action) {
        performKeyAction(
                mapFunction.returnWebElementByKeyActionNameFromMapOrAllMapValues(
                        MapOfKeyActions.MAP_OF_CASES,action));

    }

    private void performKeyAction(WebElement element) {
        waits.waitForElementVisibility(element);
        new Actions(driver).pause(3000)
                .moveToElement(firstAction)
                .pause(3000)
                .moveToElement(element)
                .click(element)
                .build()
                .perform();
    }

    public void clickOnSubjectsIcon() {
        waits.waitForElementToBeClickableAndClick(subjectsIcon);
    }

    public void clickOnTasksIcon() {
        waits.waitForElementToBeClickableAndClick(tasksIcon);
    }

    public void clickOnNewTasksIcon() {
        waits.waitForElementToBeClickableAndClick(newTasksIcon);
    }

    public void clickOnLinkAlertToCase() {
        waits.waitForElementToBeClickableAndClick(linkAlertToCaseButton);
    }

    public void clickOnLinkedCasesTab() {
        waits.waitForElementToBeClickableAndClick(linkedCasesTab);
    }

    public void linkToAnotherCaseButton() {
        waits.waitForElementToBeClickableAndClick(linkToAnotherCaseButton);
    }

    public void clickOnUnlinkFirstLinkedCase() {
        waits.waitForElementToBeClickableAndClick(unlinkFirstLinkedCase);
    }

    public void verifyCasesListedOnLinkedCaseTab() {
        List<String> listOfStored = new LinkedList<>();
        listOfStored.add(commonDataContainer.getValue("case_1"));
        listOfStored.add(commonDataContainer.getValue("case_2"));
        List<String> listOfCaseLinkedString = new LinkedList<>();
        for (WebElement element : listOfLinkedCases) {
            listOfCaseLinkedString.add(element.getText());
        }
        for (String element : listOfStored) {
            listOfCaseLinkedString.contains(element);
            System.out.println("Case id " + element + " is linked.");
        }
    }
}
