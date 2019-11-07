package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;

public class CustomerOperationsPage extends CommonNetRevealPage<CustomerOperationsPage> {
    public static CustomerOperationsPage initCustomerOperationsPage() {
        return new CustomerOperationsPage().get();
    }

    @FindBy(id = "EIM_EntityDetails_ToolbarEIM_Toolbar_Item_1684_button20_dd_icon")
    private WebElement createNewCaseDropDownExpander;

    @FindBy(id = "EIM_EntityDetails_ToolbarEIM_Toolbar_Item_1686_button30_dd_icon")
    private WebElement createNewAlertDropDownExpander;

    @FindBy(id = "EIM_EntityDetails_ToolbarEIM_Toolbar_Item_GoToAlertDetails110_dd_icon")
    private WebElement goBackToAlertDropDownExpander;

    @FindBy(id = "EIM_EntityDetails_ToolbarEIM_btnAlertDetails_SubjectsEIM_Toolbar_Item_GoToAlertDetails20_dd_icon")
    private WebElement goBackToAlertDropDownSubjectsItem;

    @FindBy(id = "EIM_EntityDetails_ToolbarEIM_btnAlertDetails_EntitiesEIM_Toolbar_Item_GoToAlertDetails30_dd_icon")
    private WebElement goBackToAlertDropDownEntitiesItem;

    @FindBy(xpath = "//img[@alt = 'Refresh']/ancestor::a[@accesskey = 'R']")
    private WebElement refreshButton;

    public boolean checkIfDropDownContainsOption(List<Map<String, String>> mapList) {
        boolean result = false;
        try {
            for (Map<String, String> aList : mapList) {
                String dropDownName = aList.get("drop down name");
                String dropDownOption = aList.get("drop down option");
                if (dropDownOption != null) {
                    switch (dropDownName) {
                        case "Create New Case":
                            waits.waitForElementToBeClickableAndClick(createNewCaseDropDownExpander);
                            result = utils.isElementPresent(By.xpath(
                                    "//span[contains(text(), '" + dropDownOption
                                            + "') and contains(@id, 'CreateCase')]"));
                            waits.waitForElementToBeClickableAndClick(refreshButton);
                            break;
                        case "Create New Alert":
                            waits.waitForElementToBeClickableAndClick(createNewAlertDropDownExpander);
                            result = utils.isElementPresent(By.xpath(
                                    "//span[contains(text(), '" + dropDownOption
                                            + "') and contains(@id, 'CreateAlert')]"));
                            waits.waitForElementToBeClickableAndClick(refreshButton);
                            break;
                        case "Go back to Alert->Subjects":
                            waits.waitForElementToBeClickableAndClick(goBackToAlertDropDownExpander);
                            waits.waitForElementToBeClickableAndClick(goBackToAlertDropDownSubjectsItem);
                            waits.waitForElementToBeClickableAndClick(refreshButton);
                            result = utils.isElementPresent(By.xpath(
                                    "//span[contains(text(), '" + dropDownOption
                                            + "') and contains(@id, 'AlertDetails_Subjects')]"));
                            break;
                        case "Go back to Alert->Entities":
                            waits.waitForElementToBeClickableAndClick(goBackToAlertDropDownExpander);
                            waits.waitForElementToBeClickableAndClick(goBackToAlertDropDownEntitiesItem);
                            waits.waitForElementToBeClickableAndClick(refreshButton);
                            result = utils.isElementPresent(By.xpath("//span[contains(text(), '" + dropDownOption
                                    + "') and contains(@id, 'AlertDetails_Entities')]"));
                            break;
                        default:
                            result = false;
                            break;
                    }
                }
            }
        } catch (Exception e) {
            throw new NoSuchElementException();
        }
        return result;
    }
}
