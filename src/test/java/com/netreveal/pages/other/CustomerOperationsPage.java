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
                            break;
                        case "Create New Alert":
                            waits.waitForElementToBeClickableAndClick(createNewAlertDropDownExpander);
                            result = utils.isElementPresent(By.xpath(
                                    "//span[contains(text(), '" + dropDownOption
                                            + "') and contains(@id, 'CreateAlert')]"));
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
