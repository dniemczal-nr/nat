package com.netreveal.pages.menuItems.MyWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class MyActiveAlertsPage extends CommonNetRevealPage<MyActiveAlertsPage> {
    public static MyActiveAlertsPage initMyActiveAlertsPage() {
        return new MyActiveAlertsPage().get();
    }

    @FindBy(xpath = "//div[@id=\"WLM_AlertsSearchResultsWLM_MassActionWorkflows90_spanicon\"]")
    private WebElement keyActionsButton;

    @FindBy(xpath = "//span[@id=\"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_ContextSwitch_Alert0_spanicon\"]")
    private WebElement viewButton;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_ContextSwitch_Alert0_dd_icon")
    private WebElement showPossibleViewsButton;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_ContextSwitch_Alert_GenEIM_Toolbar_Item_ContextSwitch_Alert1_"
            + "spanicon")
    private WebElement genericViewButton;

    @FindBy(id = "EIM_buttonSection_14_context_alertWLM_ContextSwitch_Alert_WLMEIM_Toolbar_Item_ContextSwitch_Alert100_"
            + "spanicon")
    private WebElement watchListManagerViewButton;

    @FindBy(xpath = sGenericTableXpath)
    private WebElement genericViewTable;

    @FindBy(xpath = sWlmTableXpath)
    private WebElement wlmViewTable;

    @FindBy(id = "EIM_MyAlertsSearchResults_interactiveListTable")
    private WebElement genericProcessingField;

    @FindBy(id = "NORD_WLM_MyAlertsSearchResults_interactiveListTable")
    private WebElement wlmProcessingField;

    @FindBy(id = "EIM_MyAlertsSearchResults_interactiveListTable_next")
    private WebElement nextPage;

    @FindBy(id = "EIM_MyAlertsSearchResultsEIM_Nutto_MyAlertCreateNewCaseLinkAlert5_spanicon")
    private WebElement linkToANewCaseButtonGeneric;

    @FindBy(id = "EIM_MyAlertsSearchResultsEIM_MyAlert_LinkToExistingCase_17_spanicon")
    private WebElement linkToAnExistingCaseButtonGeneric;

    @FindBy(id = "EIM_MyAlertsSearchResultsEIM_LinkAlertToCurrentCase_16_spanicon")
    private WebElement linkToTheCurrentCaseButtonGeneric;

    @FindBy(id = "EIM_MyAlertsSearchResultsEIM__AlertsList_AddNote_Popup1_spanicon")
    private WebElement addNoteButtonGeneric;

    @FindBy(id = "EIM_AlertsSearchResultsEIM_MyAlert_Email_33_spanicon")
    private WebElement sendEmailButtonGeneric;

    @FindBy(id = "EIM_AlertsSearchResultsEIM_AlertSearchNotify_62_spanicon")
    private WebElement sendNotificationButtonGeneric;

    @FindBy(id = "EIM_AlertsSearchResultsEIM_CreateNewTask_34_spanicon")
    private WebElement createNewTaskButtonGeneric;

    @FindBy(id = "WLM_MyAlertsSearchResultsEIM_Nutto_MyAlertCreateNewCaseLinkAlert50_spanicon")
    private WebElement linkToANewCaseButtonWlm;

    @FindBy(id = "WLM_MyAlertsSearchResultsEIM_MyAlert_LinkToExistingCase_170_spanicon")
    private WebElement linkToAnExistingCaseButtonWlm;

    @FindBy(id = "WLM_MyAlertsSearchResultsEIM_LinkAlertToCurrentCase_160_spanicon")
    private WebElement linkToTheCurrentCaseButtonWlm;

    @FindBy(id = "NORD_WLM_MyAlertsSearchResultsEIM__AlertsList_AddNote_Popup10_spanicon")
    private WebElement addNoteButtonWlm;

    @FindBy(id = "EIM_AlertsSearchResultsEIM_MyAlert_Email_330_spanicon")
    private WebElement sendEmailButtonWlm;

    @FindBy(id = "EIM_AlertsSearchResultsEIM_AlertSearchNotify_620_spanicon")
    private WebElement sendNotificationButtonWlm;

    @FindBy(id = "EIM_AlertsSearchResultsEIM_CreateNewTask_340_spanicon")
    private WebElement createNewTaskButtonWlm;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1683_button50_spanicon")
    private WebElement myCasesButtonToolbar;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1684_button20_spanicon")
    private WebElement createNewCaseButtonToolbar;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1688_button60_spanicon")
    private WebElement myAlertsButtonToolbar;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1685_button70_spanicon")
    private WebElement myTasksButtonToolbar;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1690_button80_spanicon")
    private WebElement myNotificationsButtonToolbar;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1686_button30_spanicon")
    private WebElement createNewAlertButtonToolbar;

    private static final String sGenericTableXpath = "//table[@id=\"EIM_MyAlertsSearchResults_interactiveListTable\"]"
            + "//tbody";

    private static final String sWlmTableXpath = "//table[@id=\"NORD_WLM_MyAlertsSearchResults_interactiveListTable\"]"
            + "//tbody";

    public String getActualViewName() {
        return viewButton.getText();
    }

    public void changeView(String viewName) {
        waits.waitForElementVisibility(viewButton);
        if (!getActualViewName().contains(viewName)) {
            showPossibleViewsButton.click();
            switch (viewName) {
                case "Generic":
                    genericViewButton.click();
                    break;
                case "Watch List Manager":
                    watchListManagerViewButton.click();
                    break;
                default:
                    System.out.println("Available views: Generic, Watch List Manager");
                    break;
            }
        }
    }

    public boolean checkIfElementIsPresent(String viewName, String actionButtonName) {
        boolean isPresent;
        switch (viewName) {
            case "Generic":
                isPresent = checkIfElementIsPresentGenericView(actionButtonName);
                break;
            case "Watch List Manager":
                isPresent = checkIfElementIsPresentWlmView(actionButtonName);
                break;
            default:
                isPresent = checkIfElementIsPresentToolbar(actionButtonName);
                break;
        }
        return isPresent;
    }

    private boolean checkIfElementIsPresentGenericView(String actionButtonName) {
        boolean isPresent = false;
        switch (actionButtonName) {
            case "Link to a new Case":
                isPresent = utils.isElementPresent(linkToANewCaseButtonGeneric);
                break;
            case "Link to an existing Case":
                isPresent = utils.isElementPresent(linkToAnExistingCaseButtonGeneric);
                break;
            case "Link to the current Case":
                isPresent = utils.isElementPresent(linkToTheCurrentCaseButtonGeneric);
                break;
            case "Add Note":
                isPresent = utils.isElementPresent(addNoteButtonGeneric);
                break;
            case "Send Email":
                isPresent = utils.isElementPresent(sendEmailButtonGeneric);
                break;
            case "Send Notification":
                isPresent = utils.isElementPresent(sendNotificationButtonGeneric);
                break;
            case "Create new Task":
                isPresent = utils.isElementPresent(createNewTaskButtonGeneric);
                break;
            default:
                System.out.println("Available actions: Link to a new Case, Link to an existing Case, "
                        + "Link to the current Case, Add Note, Send Email, Send Notification, Create new Task");
        }
        return isPresent;
    }

    private boolean checkIfElementIsPresentWlmView(String actionButtonName) {
        boolean isPresent = false;
        switch (actionButtonName) {
            case "Link to a new Case":
                isPresent = utils.isElementPresent(linkToANewCaseButtonWlm);
                break;
            case "Link to an existing Case":
                isPresent = utils.isElementPresent(linkToAnExistingCaseButtonWlm);
                break;
            case "Link to the current Case":
                isPresent = utils.isElementPresent(linkToTheCurrentCaseButtonWlm);
                break;
            case "Add Note":
                isPresent = utils.isElementPresent(addNoteButtonWlm);
                break;
            case "Send Email":
                isPresent = utils.isElementPresent(sendEmailButtonWlm);
                break;
            case "Send Notification":
                isPresent = utils.isElementPresent(sendNotificationButtonWlm);
                break;
            case "Create new Task":
                isPresent = utils.isElementPresent(createNewTaskButtonWlm);
                break;
            default:
                System.out.println("Available actions: Link to a new Case, Link to an existing Case, "
                        + "Link to the current Case, Add Note, Send Email, Send Notification, Create new Task");
        }
        return isPresent;
    }

    private boolean checkIfElementIsPresentToolbar(String actionButtonName) {
        boolean isPresent = false;
        switch (actionButtonName) {
            case "My Cases":
                isPresent = utils.isElementPresent(myCasesButtonToolbar);
                break;
            case "My Alerts":
                isPresent = utils.isElementPresent(myAlertsButtonToolbar);
                break;
            case "My Tasks":
                isPresent = utils.isElementPresent(myTasksButtonToolbar);
                break;
            case "My Notifications":
                isPresent = utils.isElementPresent(myNotificationsButtonToolbar);
                break;
            case "Create New Case":
                isPresent = utils.isElementPresent(createNewCaseButtonToolbar);
                break;
            case "Create New Alert":
                isPresent = utils.isElementPresent(createNewAlertButtonToolbar);
                break;
            default:
                System.out.println("Available buttons: My Cases, My Alerts, My Tasks, My Notifications, "
                        + "Create New Case, Create New Alert");
        }
        return isPresent;
    }

    private void waitForProcessingToFinish() {
        try {
            switch (getActualViewName()) {
                case "View: Generic":
                    waits.waitForElementVisibility(genericProcessingField);
                    waits.waitForElementInvisibility(genericProcessingField);
                    break;
                case "View: Watch List Manager":
                    waits.waitForElementVisibility(wlmProcessingField);
                    waits.waitForElementInvisibility(wlmProcessingField);
                    break;
                default:
                    break;
            }
        } catch (Exception ignored) {
        }
    }

    private int numberOfAlertsWithGivenStatus(String status) {
        List<WebElement> listOfAlerts = driver.findElements(By
                .xpath("//td[contains(text(),\"" + status + "\")]"));
        boolean noAlertsFound = true;
        while (noAlertsFound) {
            if (listOfAlerts.isEmpty()) {
                if (!utils.isElementPresent(By.xpath("//a[@class='fg-button ui-button ui-state-default "
                        + "next ui-state-disabled']"))) {
                    nextPage.click();
                    waitForProcessingToFinish();
                } else {
                    break;
                }
            } else {
                noAlertsFound = false;
            }
        }
        return driver.findElements(By.xpath("//td[contains(text(),\"" + status + "\")]")).size();
    }

    public int getNumberOfAlertsWithGivenStatus(String viewName, String status) {
        int numberOfAlerts = 0;
        switch (viewName) {
            case "Generic":
                waits.waitForElementVisibility(genericViewTable);
                numberOfAlerts = numberOfAlertsWithGivenStatus(status);
                break;
            case "Watch List Manager":
                waits.waitForElementVisibility(wlmViewTable);
                numberOfAlerts = numberOfAlertsWithGivenStatus(status);
                break;
            default:
                break;
        }
        return numberOfAlerts;
    }
}