package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

public class MyActiveAlertsPage extends CommonNetRevealPage<MyActiveAlertsPage> {
    public static MyActiveAlertsPage initMyActiveAlertsPage() {
        return new MyActiveAlertsPage().get();
    }

    @FindBy(xpath = "//span[contains(@id, \"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_ContextSwitch_Alert\")]")
    private WebElement viewButton;

    @FindBy(xpath = "//span[contains(@class, \"ddbutton_menu  iconbutton iconbuttonTopLevel\")]//a[contains"
            + "(@id, \"dd_icon\")]")
    private WebElement showPossibleViewsButton;

    @FindBy(xpath = "//span[contains(@id, \"EIM_buttonSection_14_context_alertEIM_ContextSwitch_Alert_GenEIM_Toolbar_"
            + "Item_ContextSwitch_Alert\")]")
    private WebElement genericViewButton;

    @FindBy(xpath = "//span[contains(@id, \"EIM_buttonSection_14_context_alertWLM_ContextSwitch_Alert_WLMEIM_Toolbar_"
            + "Item_ContextSwitch_Alert\")]")
    private WebElement watchListManagerViewButton;

    @FindBy(xpath = sGenericTableXpath)
    private WebElement genericViewTable;

    @FindBy(xpath = sWlmTableXpath)
    private WebElement wlmViewTable;

    @FindBy(id = "EIM_MyAlertsSearchResults_interactiveListTable_processing")
    private WebElement genericProcessingField;

    @FindBy(id = "NORD_WLM_MyAlertsSearchResults_interactiveListTable_processing")
    private WebElement wlmProcessingField;

    @FindBy(id = "EIM_MyAlertsSearchResults_interactiveListTable_next")
    private WebElement nextPageGeneric;

    @FindBy(id = "NORDWLM_MyAlertsSearchResults_interactiveListTable_next")
    private WebElement nextPageWlm;

    @FindBy(xpath = "//span[contains(@id,\"EIM_MyAlertsSearchResultsEIM_Nutto_MyAlertCreateNewCaseLinkAlert\")]")
    private WebElement linkToANewCaseButtonGeneric;

    @FindBy(xpath = "//span[contains(@id,\"EIM_MyAlertsSearchResultsEIM_MyAlert_LinkToExistingCase\")]")
    private WebElement linkToAnExistingCaseButtonGeneric;

    @FindBy(xpath = "//span[contains(@id,\"EIM_MyAlertsSearchResultsEIM_LinkAlertToCurrentCase\")]")
    private WebElement linkToTheCurrentCaseButtonGeneric;

    @FindBy(xpath = "//span[contains(@id,\"EIM_MyAlertsSearchResultsEIM__AlertsList_AddNote_Popup\")]")
    private WebElement addNoteButtonGeneric;

    @FindBy(xpath = "//span[contains(@id,\"EIM_AlertsSearchResultsEIM_MyAlert_Email\")]")
    private WebElement sendEmailButtonGeneric;

    @FindBy(xpath = "//span[contains(@id,\"EIM_AlertsSearchResultsEIM_AlertSearchNotify\")]")
    private WebElement sendNotificationButtonGeneric;

    @FindBy(xpath = "//span[contains(@id,\"EIM_AlertsSearchResultsEIM_CreateNewTask\")]")
    private WebElement createNewTaskButtonGeneric;

    @FindBy(xpath = "//span[contains(@id,\"WLM_MyAlertsSearchResultsEIM_Nutto_MyAlertCreateNewCaseLinkAlert\")]")
    private WebElement linkToANewCaseButtonWlm;

    @FindBy(xpath = "//span[contains(@id,\"WLM_MyAlertsSearchResultsEIM_MyAlert_LinkToExistingCase\")]")
    private WebElement linkToAnExistingCaseButtonWlm;

    @FindBy(xpath = "//span[contains(@id,\"WLM_MyAlertsSearchResultsEIM_LinkAlertToCurrentCase\")]")
    private WebElement linkToTheCurrentCaseButtonWlm;

    @FindBy(xpath = "//span[contains(@id,\"NORD_WLM_MyAlertsSearchResultsEIM__AlertsList_AddNote_Popup\")]")
    private WebElement addNoteButtonWlm;

    @FindBy(xpath = "//span[contains(@id,\"EIM_AlertsSearchResultsEIM_MyAlert_Email\")]")
    private WebElement sendEmailButtonWlm;

    @FindBy(xpath = "//span[contains(@id,\"EIM_AlertsSearchResultsEIM_AlertSearchNotify\")]")
    private WebElement sendNotificationButtonWlm;

    @FindBy(xpath = "//span[contains(@id,\"EIM_AlertsSearchResultsEIM_CreateNewTask\")]")
    private WebElement createNewTaskButtonWlm;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1683\")]")
    private WebElement myCasesButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1684\")]")
    private WebElement createNewCaseButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1685\")]")
    private WebElement myTasksButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1686\")]")
    private WebElement createNewAlertButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1688\")]")
    private WebElement myAlertsButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1690\")]")
    private WebElement myNotificationsButtonToolbar;

    @FindBy(className = "minMaxButton")
    private WebElement minMaxButton;

    @FindBy(xpath = "//a[@class=\"minMaxButton\" and @title=\"Maximise\"]")
    private WebElement maximiseButton;

    @FindBy(id = "WLM_MyAlertsSearch__WLM_AlertsSearch_CreatedBetween__FROM")
    private WebElement createdBetweenFromWlm;

    @FindBy(id = "EIM_MyAlertsSearch__EIM_SearchMyAlertCreatedBetween__FROM")
    private WebElement createdBetweenFromGeneric;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//a[@class='fg-button ui-button ui-state-default next ui-state-disabled']")
    private WebElement nextPageDisabled;

    @FindBy(xpath = "//span[contains(@id, \"AssignAlert\")]")
    private WebElement assignButton;

    @FindBy(xpath = "//div[@class=\"success\" and contains(text(), \"Workflow action completed\")]")
    private WebElement workflowActionCompletedNotification;

    @FindBy(xpath = "//table[contains(@id,\"interactiveListTable\")]/tbody")
    private WebElement alertsTable;

    @FindBy(xpath = "//a[contains(@id,\"interactiveListTable_next\")]")
    private WebElement nextPage;

    @FindBy(xpath = "//select[@name=\"ORGUNIT_ID\" and contains(@id, \"ORGUNIT_ID\")]")
    private WebElement orgUnitDropdown;

    @FindBy(xpath = "//a[contains(@id, \"SupplementaryAttr\") and img[contains(@src, \"plus\")]]")
    private WebElement revealSuppAttrButton;

    @FindBy(xpath = "//input[contains(@class, \"ui-widget\") and contains(@title, \"Organization Unit\")]")
    private WebElement orgUnitTextField;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"+/- Columns\"]")
    private WebElement showHideColumnsButton;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"Organization Unit\"]")
    private WebElement orgUnitButtonOnShowHideColumnsList;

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
                    waits.waitForElementVisibility(genericViewButton);
                    genericViewButton.click();
                    break;
                case "Watch List Manager":
                    waits.waitForElementVisibility(watchListManagerViewButton);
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
        String viewName = getActualViewName();
        try {
            waits.waitForElementVisibility(getProcessingFieldByView(viewName));
            waits.waitForElementInvisibility(getProcessingFieldByView(viewName));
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

    public boolean isAnyAlertWithGivenStatusPresent(String status) {
        waits.waitForElementVisibility(getAlertsTableByView(getActualViewName()));
        return checkIfAnyAlertWithGivenStatusIsPresent(status);
    }

    public void enterSearchCriteria(String date) {
        waits.waitForElementToBeClickableAndClick(minMaxButton);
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

    public void clickOnAssign() {
        assignButton.click();
    }

    public void checkIfWorkflowActionWasSuccessfullyCompleted() {
        waits.waitForElementVisibility(workflowActionCompletedNotification);
    }

    public void checkAlertUnlocked() {
        waits.waitForElementVisibility(alertsTable, 10);
        List<WebElement> tableRows = alertsTable.findElements(By.xpath(".//tr"));
        for (int i = 0; i < tableRows.size(); i++) {
            if (isAlertUnlocked(tableRows.get(i)) & !isAlertChecked(i + 1)) {
                tableRows.get(i).findElement(By.xpath(".//td[1]")).click();
                break;
            }
            if (i == tableRows.size() - 1) {
                nextPage.click();
                waitForProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    private boolean isAlertUnlocked(WebElement row) {
        return row.findElements(By.xpath(".//td[2]//img")).isEmpty();
    }

    private boolean isAlertChecked(int rowNum) {
        return utils.isElementPresent(By.xpath("//tr[" + rowNum + "][contains(@class,\"DTTT_selected selected\")]"));
    }

    public void chooseElementFromOrgUnit(String value) {
        utils.selectElementByVisibleText(orgUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(orgUnitDropdown);
    }

    public void locateOrgUnitDropdown() {
        if (utils.isElementPresent(maximiseButton)) {
            maximiseButton.click();
        }
        if (getActualViewName().contains("Watch List Manager")) {
            waits.waitForElementToBeClickableAndClick(revealSuppAttrButton);
        }
        waits.waitForElementToBeClickable(orgUnitDropdown);
    }

    public void showOrgUnitColumn() {
        if (!utils.isElementPresent(orgUnitTextField)) {
            waits.waitForElementToBeClickableAndClick(showHideColumnsButton);
            waits.waitForElementToBeClickableAndClick(orgUnitButtonOnShowHideColumnsList);
            utils.waitForTableProcessingToFinish();
        }
    }

    public void filterAlertsByOrgUnit(String orgUnit) {
        utils.filterSearchResults(orgUnitTextField, orgUnit);
    }

    /**
     * Checks if all alerts in the search results table contain an org unit that matches given value
     */
    public boolean doAllAlertsContainGivenOrgUnit(String orgUnit) {
        waits.waitForElementVisibility(alertsTable);
        boolean orgUnitsMatch = false;
        outerLoop:
        while (utils.isElementPresent(alertsTable.findElement(By.xpath("//tr[1]/td[contains(@class,"
                + " \"ALERT_IDENTIFIER\")]/a")))) {
            List<String> orgUnitslist = alertsTable.findElements(By.xpath("//td[contains(@class, \"ORGUNIT\")]"))
                    .stream().map(element -> element.getText()).collect(Collectors.toList());
            for (String element : orgUnitslist) {
                if (!element.contains(orgUnit)) {
                    break outerLoop;
                }
            }
            if (!utils.isElementPresent(nextPageDisabled)) {
                nextPage.click();
                utils.waitForTableProcessingToFinish();
            } else {
                orgUnitsMatch = true;
                break;
            }
        }
        return orgUnitsMatch;
    }
}