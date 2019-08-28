package com.netreveal.pages.menuItems.MyWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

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
    private WebElement nextPageGeneric;

    @FindBy(id = "NORDWLM_MyAlertsSearchResults_interactiveListTable_next")
    private WebElement nextPageWlm;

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

    @FindBy(className = "minMaxButton")
    private WebElement minMaxButton;

    @FindBy(id = "WLM_MyAlertsSearch__WLM_AlertsSearch_CreatedBetween__FROM")
    private WebElement createdBetweenFromWlm;

    @FindBy(id = "EIM_MyAlertsSearch__EIM_SearchMyAlertCreatedBetween__FROM")
    private WebElement createdBetweenFromGeneric;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//a[@class='fg-button ui-button ui-state-default next ui-state-disabled']")
    private WebElement nextPageDisabled;

    private static final String sNextPageDisabledXpath = "//a[@class='fg-button ui-button ui-state-default next "
            + "ui-state-disabled']";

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

    public boolean checkIfElementIsPresent(String viewName, String element) {
        boolean isPresent;
        switch (viewName) {
            case "Generic":
                isPresent = checkIfElementIsPresentGenericView(element);
                break;
            case "Watch List Manager":
                isPresent = checkIfElementIsPresentWlmView(element);
                break;
            default:
                isPresent = checkIfElementIsPresentToolbar(element);
                break;
        }
        return isPresent;
    }

    private boolean checkIfElementIsPresentGenericView(String element) {
        boolean isPresent = false;
        switch (element) {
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

    private boolean checkIfElementIsPresentWlmView(String element) {
        boolean isPresent = false;
        switch (element) {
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

    private boolean checkIfElementIsPresentToolbar(String element) {
        boolean isPresent = false;
        switch (element) {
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

    private boolean checkIfAnyAlertWithGivenStatusIsPresent(String status) {
        boolean isPresent = true;
        while (driver.findElements(By.xpath("//td[contains(text(),\"" + status + "\")]")).isEmpty()) {
            if (!utils.isElementPresent(By.xpath(sNextPageDisabledXpath))) {
                getNextPageButtonByView(getActualViewName()).click();
                waitForProcessingToFinish();
            } else {
                isPresent = false;
                break;
            }
        }
        return isPresent;
    }

    public boolean isAnyAlertWithGivenStatusPresent(String viewName, String status) {
        boolean isPresent = false;
        switch (viewName) {
            case "Generic":
                waits.waitForElementVisibility(genericViewTable);
                isPresent = checkIfAnyAlertWithGivenStatusIsPresent(status);
                break;
            case "Watch List Manager":
                waits.waitForElementVisibility(wlmViewTable);
                isPresent = checkIfAnyAlertWithGivenStatusIsPresent(status);
                break;
            default:
                break;
        }
        return isPresent;
    }

    public void enterSearchCriteria(String date) {
        waits.waitForElementToBeClickable(minMaxButton);
        minMaxButton.click();
        switch (getActualViewName()) {
            case "View: Generic":
                waits.waitForElementVisibility(createdBetweenFromGeneric);
                createdBetweenFromGeneric.clear();
                createdBetweenFromGeneric.sendKeys(date);
                break;
            case "View: Watch List Manager":
                waits.waitForElementVisibility(createdBetweenFromWlm);
                createdBetweenFromWlm.clear();
                createdBetweenFromWlm.sendKeys(date);
                break;
            default:
                break;
        }
        searchButton.click();
    }

    private WebElement getNextPageButtonByView(String viewName) {
        WebElement nextPageButton;
        switch (viewName) {
            case "View: Generic":
                nextPageButton = nextPageGeneric;
                break;
            case "View: Watch List Manager":
                nextPageButton = nextPageWlm;
                break;
            default:
                System.out.println("Available views: Generic, Watch List Manager");
                nextPageButton = nextPageGeneric;
                break;
        }
        return nextPageButton;
    }

    private String getTableXpathByView(String viewName) {
        String xPath = "";
        switch (viewName) {
            case "View: Generic":
                xPath = sGenericTableXpath;
                break;
            case "View: Watch List Manager":
                xPath = sWlmTableXpath;
                break;
            default:
                System.out.println("Available views: Generic, Watch List Manager");
                break;
        }
        return xPath;
    }

    private WebElement getAlertsTableByView(String viewName) {
        WebElement alertsTable;
        switch (viewName) {
            case "View: Generic":
                alertsTable = genericViewTable;
                break;
            case "View: Watch List Manager":
                alertsTable = wlmViewTable;
                break;
            default:
                System.out.println("Available views: Generic, Watch List Manager");
                alertsTable = genericViewTable;
                break;
        }
        return alertsTable;
    }

    private WebElement getProcessingFieldByView(String viewName) {
        WebElement processingField;
        switch (viewName) {
            case "View: Generic":
                processingField = genericProcessingField;
                break;
            case "View: Watch List Manager":
                processingField = wlmProcessingField;
                break;
            default:
                System.out.println("Available views: Generic, Watch List Manager");
                processingField = genericProcessingField;
                break;
        }
        return processingField;
    }
}