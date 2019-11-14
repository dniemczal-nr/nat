package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;

public class OperationAlertDetailsPage extends CommonNetRevealPage<OperationAlertDetailsPage> {
    public static OperationAlertDetailsPage initOperationAlertDetailsPage() {
        return new OperationAlertDetailsPage().get();
    }

    @FindBy(id = "INS_OperationSummaryAlertstab")
    private WebElement alertsListSection;

    @FindBy(id = "INS_ViewOperationSummaryCasestab")
    private WebElement casesTab;

    public boolean checkIfPageContainsFields(List<String> listOfFields) {
        boolean result = false;
        for (String element : listOfFields) {
            result = utils.isElementPresent(By.xpath("//label[text() = '" + element + "']"));
            if (!result) {
                return false;
            }
        }
        return result;
    }

    public boolean checkIfDropDownContainsOption(List<Map<String, String>> mapList) {
        boolean result = false;
        try {
            for (Map<String, String> aList : mapList) {
                String dropDownName = aList.get("drop down name");
                String dropDownOption = aList.get("drop down option");
                if (dropDownOption != null) {
                    switch (dropDownName) {
                        case "Create New Case":
                            result = utils.isElementPresent(By.xpath(
                                    "//span[text() = '" + dropDownOption + "' and contains(@id, 'CreateCase')]"));
                            break;
                        case "Create New Alert":
                            result = utils.isElementPresent(By.xpath(
                                    "//span[text() = '" + dropDownOption + "' and contains(@id, 'CreateAlert')]"));
                            break;
                        case "Go back to Alert->Subjects":
                            result = utils.isElementPresent(By.xpath("//span[text() = "
                                    + "'Subjects']/ancestor::li/descendant::span[text() = '" + dropDownOption + "']"));
                            break;
                        case "Go back to Alert->Entities":
                            result = utils.isElementPresent(By.xpath("//span[text() = "
                                    + "'Entities']/ancestor::li/descendant::span[text() = '" + dropDownOption + "']"));
                            break;
                        case "Link alert(s) to a new case":
                            result = utils.isElementPresent(By.xpath(
                                    "//span[text() = '" + dropDownOption + "' and contains(@id, 'LinkAlert')]"));
                            break;
                        case "Create an Alert on Transaction":
                            result = utils.isElementPresent(By.xpath(
                                    "//span[text() = '" + dropDownOption + "' and contains(@id, 'LinkSingleTran')]"));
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

    public boolean isSectionAlertsListPresent() {
        return utils.isElementPresent(alertsListSection);
    }

    public void goToCasesTab() {
        waits.waitForElementToBeClickableAndClick(casesTab);
    }
}
