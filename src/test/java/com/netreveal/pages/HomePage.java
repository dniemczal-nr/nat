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

    @FindBy(id = "menu-item.my_work.path:menu-item.my_cases.path:menu-item.create_case.path")
    private WebElement buttonCrateCase;

    @FindBy(id = "menu-item.group_work.path:menu-item.all_cases.path")
    private WebElement buttonAllCases;

    @FindBy(id = "menu-item.group_work.path")
    private WebElement buttonGroupWork;

    public boolean isCreateNewAlertOptionPresent(String option) {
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

    public boolean isCreateNewCaseOptionPresent() {
        try {
            if (buttonCrateCase.isEnabled()) {
                return true;
            } else {
                return false;
            }
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isAllCasesOptionPresent() {
        try {
            if (buttonAllCases.isEnabled()) {
                return true;
            } else {
                return false;
            }
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isGroupWorkOptionPresent() {
        try {
            if (buttonGroupWork.isEnabled()) {
                return true;
            } else {
                return false;
            }
        } catch (Exception e) {
            return false;
        }
    }
}
