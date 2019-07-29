package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import java.util.List;

public class HomePage extends CommonNetRevealPage<HomePage> {
    public static HomePage initHomePage() {
        return new HomePage().get();
    }

    // F_AML_HomePage --------------------------------------------------------------------------------------------------
    @FindBy(id = "F_EIM_MyAlertsSearchResultstab")
    WebElement myActiveAlertsTab;

    @FindBy(id = "F_AML_HomePageNewAlertsL1tab")
    WebElement newAlertsL1Tab;

    @FindBy(xpath = "//*[@id=\"F_EIM_MyAlertsSearchResults_interactiveListTable\"]/tbody")
    WebElement myActiveAlertsTable;

    public void enterTheFirstAlertOnMyActiveAlertsTab() throws Exception {
        waits.waitForElementVisibility(myActiveAlertsTable);
        List<WebElement> alerts = myActiveAlertsTable.findElements(By.xpath("tr/td/a"));
        if (alerts.isEmpty()) {
            throw new Exception("ERROR: My Active Alerts table contains no alerts or the program couldn't find any!");
        }
        alerts.get(0).click();
    }

    // old code below --------------------------------------------------------------------------------------------------
    // can casue errors! validate and refactor before use!
    @Deprecated
    public boolean isCreateNewAlertOptionPresent(String option) {
        WebElement button20CreateNewAlert = driver.findElement(
                By.id("EIM_buttonSection_14AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20"));
        WebElement button10CreateNewAlert = driver.findElement(
                By.id("EIM_buttonSection_14AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button10"));
        try {
            switch (option) {
                case "AML":
                    button10CreateNewAlert.isEnabled();
                    return true;
                case "AML - Activité suspecte":
                    button20CreateNewAlert.isEnabled();
                    return true;
                default:
                    return false;
            }
        } catch (Exception e) {
            return false;
        }
    }
}
