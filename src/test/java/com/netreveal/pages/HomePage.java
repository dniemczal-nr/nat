package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class HomePage extends CommonNetRevealPage<HomePage> {
    public static HomePage initHomePage() {
        return new HomePage().get();
    }

    @FindBy(id = "EIM_buttonSection_14AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20")
    private WebElement button20CreateNewAlert;

    @FindBy(id = "EIM_buttonSection_14AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button10")
    private WebElement button10CreateNewAlert;

    public boolean isCreateNewAlertOptionPresent(String option) {
        try {
            switch (option) {
                case "AML":
                    button10CreateNewAlert.getAttribute(getTitle());
                    break;
                case "AML - Activité suspecte":
                    button20CreateNewAlert.getAttribute(getTitle());
                    break;
                default:
                    break;
            }
            return true;
        } catch (Exception e) {
            return false;
        }
    }
}
