package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class HomePage extends CommonNetRevealPage<HomePage> {
    public static HomePage initHomePage() {
        return new HomePage().get();
    }

    @FindBy(id = "menu-item.my_work.path:menu-item.my_alerts.path:menu-item.create_alert.path")
    private WebElement linkCreateAlert;

    @FindBy(id = "EIM_buttonSection_14AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button10")
    private WebElement button10CreateNewAlert;

    @FindBy(id = "menu-item.my_work.path:menu-item.my_cases.path:menu-item.create_case.path")
    private WebElement buttonCreateCase;

    @FindBy(id = "menu-item.group_work.path:menu-item.all_cases.path")
    private WebElement buttonAllCases;

    @FindBy(id = "menu-item.group_work.path")
    private WebElement buttonGroupWork;

    //FORBEASTCORE
    @FindBy(xpath = "//header//span[contains(text(),'Home')]")
    private WebElement homeHeaderSpan;

    public boolean isCreateNewAlertOptionPresent() {
        try {
            return linkCreateAlert.isEnabled();
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isCreateNewCaseOptionPresent() {
        return utils.isElementPresent(buttonCreateCase);
    }

    public boolean isAllCasesOptionPresent() {
        return utils.isElementPresent(buttonAllCases);
    }

    public boolean isGroupWorkOptionPresent() {
        return utils.isElementPresent(buttonGroupWork);
    }

    public boolean isHomeSpanAvailable() {
        return utils.isElementPresent(homeHeaderSpan);
    }
}
