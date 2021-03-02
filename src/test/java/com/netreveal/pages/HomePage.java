package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

public class HomePage extends CommonNetRevealPage<HomePage> {
    public static HomePage initHomePage() {
        return new HomePage().get();
    }

    @FindBy(id = "EIM_buttonSection_14AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button20")
    private WebElement button20CreateNewAlert;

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

    @FindBy(xpath = "//span[contains(@id, 'Alert_Compare')]")
    private WebElement compareButton;

    @FindBy(xpath = "//ul[contains(@class, 'multipleTabs')]//a")
    private List<WebElement> tabs;

    public boolean isCompareButtonVisible() {
        return utils.isElementPresent(compareButton);
    }
    public boolean isCreateNewAlertOptionPresent() {
        try {
            if (linkCreateAlert.isEnabled()) {
                return true;
            } else {
                return false;
            }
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

    public List<String> getListOfTabs() {
        return tabs.stream().map(WebElement::getText).collect(Collectors.toList());
    }
}
