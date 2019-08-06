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

    public boolean checkIfElementLocatedByPartialLinkTextIsPresent(String actionButtonName) {
        List<WebElement> listOfLinks = driver.findElements(By.partialLinkText(actionButtonName));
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
}