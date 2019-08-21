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

    public boolean checkIfElementLocatedByIdIsPresent(String viewName, String actionButtonName) {
        List<WebElement> listOfElements;
        switch (viewName) {
            case "Generic":
                listOfElements = driver.findElements(By.id(actionButtonsIdsGeneric(actionButtonName)));
                break;
            case "Watch List Manager":
                listOfElements = driver.findElements(By.id(actionButtonsIdsWLM(actionButtonName)));
                break;
            default:
                listOfElements = driver.findElements(By.id(actionButtonsIdsToolbar(actionButtonName)));
                break;
        }
        return !listOfElements.isEmpty();
    }

    private String actionButtonsIdsGeneric(String actionButtonName) {
        String buttonId = null;
        String linkToANewCaseButtonId = "EIM_MyAlertsSearchResultsEIM_Nutto_MyAlertCreateNewCaseLinkAlert5_spanicon";
        String linkToAnExistingCaseButtonId = "EIM_MyAlertsSearchResultsEIM_MyAlert_LinkToExistingCase_17_spanicon";
        String linkToTheCurrentCaseButtonId = "EIM_MyAlertsSearchResultsEIM_LinkAlertToCurrentCase_16_spanicon";
        String addNoteButtonId = "EIM_MyAlertsSearchResultsEIM__AlertsList_AddNote_Popup1_spanicon";
        String sendEmailButtonId = "EIM_AlertsSearchResultsEIM_MyAlert_Email_33_spanicon";
        String sendNotificationButtonId = "EIM_AlertsSearchResultsEIM_AlertSearchNotify_62_spanicon";
        String createNewTaskButtonId = "EIM_AlertsSearchResultsEIM_CreateNewTask_34_spanicon";
        switch (actionButtonName) {
            case "Link to a new Case":
                buttonId = linkToANewCaseButtonId;
                break;
            case "Link to an existing Case":
                buttonId = linkToAnExistingCaseButtonId;
                break;
            case "Link to the current Case":
                buttonId = linkToTheCurrentCaseButtonId;
                break;
            case "Add Note":
                buttonId = addNoteButtonId;
                break;
            case "Send Email":
                buttonId = sendEmailButtonId;
                break;
            case "Send Notification":
                buttonId = sendNotificationButtonId;
                break;
            case "Create new Task":
                buttonId = createNewTaskButtonId;
                break;
            default:
                System.out.println("Available actions: Link to a new Case, Link to an existing Case, "
                        + "Link to the current Case, Add Note, Send Email, Send Notification, Create new Task");
        }
        return buttonId;
    }

    private String actionButtonsIdsWLM(String actionButtonName) {
        String buttonId = null;
        String linkToANewCaseButtonId = "WLM_MyAlertsSearchResultsEIM_Nutto_MyAlertCreateNewCaseLinkAlert50_spanicon";
        String linkToAnExistingCaseButtonId = "WLM_MyAlertsSearchResultsEIM_MyAlert_LinkToExistingCase_170_spanicon";
        String linkToTheCurrentCaseButtonId = "WLM_MyAlertsSearchResultsEIM_LinkAlertToCurrentCase_160_spanicon";
        String addNoteButtonId = "NORD_WLM_MyAlertsSearchResultsEIM__AlertsList_AddNote_Popup10_spanicon";
        String sendEmailButtonId = "EIM_AlertsSearchResultsEIM_MyAlert_Email_330_spanicon";
        String sendNotificationButtonId = "EIM_AlertsSearchResultsEIM_AlertSearchNotify_620_spanicon";
        String createNewTaskButtonId = "EIM_AlertsSearchResultsEIM_CreateNewTask_340_spanicon";
        switch (actionButtonName) {
            case "Link to a new Case":
                buttonId = linkToANewCaseButtonId;
                break;
            case "Link to an existing Case":
                buttonId = linkToAnExistingCaseButtonId;
                break;
            case "Link to the current Case":
                buttonId = linkToTheCurrentCaseButtonId;
                break;
            case "Add Note":
                buttonId = addNoteButtonId;
                break;
            case "Send Email":
                buttonId = sendEmailButtonId;
                break;
            case "Send Notification":
                buttonId = sendNotificationButtonId;
                break;
            case "Create new Task":
                buttonId = createNewTaskButtonId;
                break;
            default:
                System.out.println("Available actions: Link to a new Case, Link to an existing Case, "
                        + "Link to the current Case, Add Note, Send Email, Send Notification, Create new Task");
        }
        return buttonId;
    }

    private String actionButtonsIdsToolbar(String actionButtonName) {
        String buttonId = null;
        String myCasesButtonId = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1683_button50_spanicon";
        String createNewCaseButtonId = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1684_button20_spanicon";
        String myAlertsButtonId = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1688_button60_spanicon";
        String myTasksButtonId = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1685_button70_spanicon";
        String myNotificationsButtonId = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1690_button80_spanicon";
        String createNewAlertButtonId = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1686_button30_spanicon";
        switch (actionButtonName) {
            case "My Cases":
                buttonId = myCasesButtonId;
                break;
            case "My Alerts":
                buttonId = myAlertsButtonId;
                break;
            case "My Tasks":
                buttonId = myTasksButtonId;
                break;
            case "My Notifications":
                buttonId = myNotificationsButtonId;
                break;
            case "Create New Case":
                buttonId = createNewCaseButtonId;
                break;
            case "Create New Alert":
                buttonId = createNewAlertButtonId;
                break;
            default:
                System.out.println("Available buttons: My Cases, My Alerts, My Tasks, My Notifications, "
                        + "Create New Case, Create New Alert");
        }
        return buttonId;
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