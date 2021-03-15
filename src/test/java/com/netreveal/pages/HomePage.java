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

    @FindBy(id = "EIM_buttonSection_14AML_SA_CreateAlert_AMLEIM_Toolbar_Item_1686_button10")
    private WebElement button10CreateNewAlert;

    @FindBy(xpath = "//span[contains(@id, 'Alert_Compare')]")
    private WebElement compareButton;

    @FindBy(xpath = "//ul[contains(@class, 'multipleTabs')]//a")
    private List<WebElement> tabs;

    @FindBy(xpath = "//h3/a[contains(@id, '1tab')]")
    private List<WebElement> sections;

    public boolean isCompareButtonVisible() {
        return utils.isElementPresent(compareButton);
    }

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

    public List<String> getListOfTabs() {
        return tabs.stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<String> getListOfSections() {
        return sections.stream().map(WebElement::getText).collect(Collectors.toList());
    }
}
