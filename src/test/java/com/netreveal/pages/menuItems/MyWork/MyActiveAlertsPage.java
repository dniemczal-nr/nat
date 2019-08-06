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

    public boolean checkIfElementLocatedByPartialLinkTextIsPresent(String actionLinkName) {
        List<WebElement> listOfLinks = driver.findElements(By.partialLinkText(actionLinkName));
        boolean isDisplayed = false;
        if (listOfLinks.size() != 0) {
            isDisplayed = true;
        }
        return isDisplayed;
    }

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

    private String actionButtonsIds(String actionButtonName) {
        String buttonId = null;
        String linkToANewCaseButtonId = "EIM_MyAlertsSearchResultsEIM_Nutto_MyAlertCreateNewCaseLinkAlert5_spanicon";
        String linkToAnExistingCaseButtonId = "EIM_MyAlertsSearchResultsEIM_MyAlert_LinkToExistingCase_17_spanicon";
        String linkToTheCurrentCaseButtonId = "EIM_MyAlertsSearchResultsEIM_LinkAlertToCurrentCase_16_spanicon";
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
        }
        return buttonId;
    }

    public boolean checkIfElementLocatedByIdIsPresent(String actionButtonName) {
        boolean isDisplayed = false;
        List <WebElement> listOfElements = driver.findElements(new By.ById(actionButtonsIds(actionButtonName)));
        if (listOfElements.size() != 0) {
            isDisplayed = true;
        }
        return isDisplayed;
    }
}