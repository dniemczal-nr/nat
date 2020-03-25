package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;

public class CustomerOperationsPage extends CommonNetRevealPage<CustomerOperationsPage> {
    public static CustomerOperationsPage initCustomerOperationsPage() {
        return new CustomerOperationsPage().get();
    }

    @FindBy(id = "INS_ViewOperationAlertFortab")
    private WebElement alertsTab;

    @FindBy(id = "INS_ViewOperationSummaryCasestab")
    private WebElement casesTab;

    public boolean checkIfDropdownContainsOption(List<Map<String, String>> mapList) {
        boolean result = false;
        try {
            for (Map<String, String> aList : mapList) {
                String dropdownName = aList.get("dropdown name");
                String dropdownOption = aList.get("dropdown option");
                if (dropdownOption != null) {
                    switch (dropdownName) {
                        case "Create New Case":
                            result = utils.isElementPresent(By.xpath(
                                    "//span[text() = '" + dropdownOption + "' and contains(@id, 'CreateCase')]"));
                            break;
                        case "Create New Alert":
                            result = utils.isElementPresent(By.xpath(
                                    "//span[text() = '" + dropdownOption + "' and contains(@id, 'CreateAlert')]"));
                            break;
                        case "Subjects":
                            result = utils.isElementPresent(By.xpath("//span[text() = "
                                    + "'Subjects']/ancestor::li/descendant::span[text() = '" + dropdownOption + "']"));
                            break;
                        case "Entities":
                            result = utils.isElementPresent(By.xpath("//span[text() = "
                                    + "'Entities']/ancestor::li/descendant::span[text() = '" + dropdownOption + "']"));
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

    public List<String> getDropdownOptions(String dropdown) {
        List<String> dropdownOptions = new ArrayList<>();
        List<WebElement> listOfWebElements;
        By xpath;
        switch (dropdown) {
            case "Create New Case":
                xpath = By.xpath("(//a[@title = 'Create New Case'])[1]/ancestor::li/ul//a");
                listOfWebElements = driver.findElements(xpath);
                listOfWebElements.forEach(element -> dropdownOptions.add(element.getAttribute("textContent")));
                break;
            case "Create New Alert":
                xpath = By.xpath("(//a[@title = 'Create New Alert'])[1]/ancestor::li/ul//a");
                listOfWebElements = driver.findElements(xpath);
                listOfWebElements.forEach(element -> dropdownOptions.add(element.getAttribute("textContent")));
                break;
            case "Subjects":
                xpath = By.xpath("//span[text() = 'Subjects']/ancestor::li/ul//span");
                listOfWebElements = driver.findElements(xpath);
                listOfWebElements.forEach(element -> dropdownOptions.add(element.getAttribute("textContent")));
                break;
            case "Entities":
                xpath = By.xpath("//span[text() = 'Subjects']/ancestor::li/ul/li/a/span");
                listOfWebElements = driver.findElements(xpath);
                listOfWebElements.forEach(element -> dropdownOptions.add(element.getAttribute("textContent")));
                break;
            default:
                System.out.println("No case matched name of dropdown.");
                break;
        }
        return dropdownOptions;
    }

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

    public void goToAlertsTab() {
        waits.waitForElementToBeClickableAndClick(alertsTab);
    }

    public void goToCasesTab() {
        waits.waitForElementToBeClickableAndClick(casesTab);
    }
}
