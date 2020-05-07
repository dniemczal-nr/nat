package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;

public class AllDisclosuresPage extends CommonNetRevealPage<AllDisclosuresPage> {
    public static AllDisclosuresPage initAllDisclosuresPage() {
        return new AllDisclosuresPage().get();
    }

    @FindBy(xpath = "//span[contains(@id, \"DFRM_buttonSection_14_context_dfrmDFRM_Toolbar_Item_ContextSwitch_DFRM\")]")
    private WebElement viewButton;

    @FindBy(xpath = "//span[contains(@class, \"ddbutton_menu  iconbutton iconbuttonTopLevel\")]//a[contains"
            + "(@id, \"dd_icon\")]")
    private WebElement showPossibleViewsButton;

    @FindBy(xpath = "//span[contains(@id, \"DFRM_buttonSection_14_context_dfrmDFRM_ContextSwitch_Disc_GenDFRM_Toolbar_"
            + "Item_ContextSwitch_DFRM\")]")
    private WebElement genericViewButton;

    @FindBy(xpath = "//span[contains(@id, \"DFRM_buttonSection_14_context_dfrmDFIN_ContextSwitch_FincenDFRM_Toolbar_"
            + "Item_ContextSwitch_DFRM\")]")
    private WebElement fincenViewButton;

    @FindBy(xpath = "//a[contains(@id, \"SearchDiscSupplementary\")]")
    private WebElement supplementaryAttributesLabel;

    @FindBy(xpath = "//select[contains(@id,\"ORGUNIT_CODE\")]")
    private WebElement organizationUnitDropdown;

    private String getActualViewName() {
        waits.waitForElementVisibility(viewButton);
        return viewButton.getText();
    }

    public void changeView(String viewName) {
        waits.waitForElementVisibility(viewButton);
        if (!getActualViewName().contains(viewName)) {
            showPossibleViewsButton.click();
            switch (viewName) {
                case "Generic":
                    waits.waitForElementToBeClickable(genericViewButton);
                    genericViewButton.click();
                    break;
                case "FinCEN":
                    waits.waitForElementToBeClickable(fincenViewButton);
                    fincenViewButton.click();
                    break;
                default:
                    System.out.println("Available views: Generic, FinCEN");
                    break;
            }
        }
    }

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    public void chooseElementFromOrgUnit(String value) {
        selectElementByVisibleText(organizationUnitDropdown, value);
    }

    private Integer getNumberOfDropdownElements(WebElement webElement) {
        Select dropdown = new Select(webElement);
        List<WebElement> elementsList = dropdown.getOptions();
        return elementsList.size();
    }

    public Integer getNumberOfElementsFromOrgUnitDropdown() {
        return getNumberOfDropdownElements(organizationUnitDropdown) - 1;
    }

    public void locateOrgUnitDropdown() {
        waits.waitForElementToBeClickableAndClick(supplementaryAttributesLabel);
        waits.waitForElementToBeClickable(organizationUnitDropdown);
    }
}
