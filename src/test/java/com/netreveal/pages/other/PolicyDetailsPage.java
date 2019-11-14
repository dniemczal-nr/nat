package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;

public class PolicyDetailsPage extends CommonNetRevealPage<PolicyDetailsPage> {
    public static PolicyDetailsPage initPolicyDetailsPage() {
        return new PolicyDetailsPage().get();
    }


    public boolean checkIfPageContainsTabs(List<String> listOfTabs) {
        boolean result = false;
        for (String element : listOfTabs) {
            result = utils.isElementPresent(By.xpath("//a[text() = '" + element + "']"));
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

    public boolean checkIfFieldPrimaryCustomerIdHasHyperlinkAsValue() {
        return utils.isElementPresent(By.xpath(
                "//label[text() = 'Primary Customer ID:']/ancestor::td/span[contains(@class, 'pairRight')]"));
    }

    public List<String> getDates(List<String> listOfDates) {
        List<String> listOfDatesToReturn = new ArrayList<String>();
        WebElement dateField;
        for (String element : listOfDates) {
            dateField = driver.findElement(By.xpath("//label[text() = '"
                    + element + "']/ancestor::td/span[contains(@class, 'pairRight')]"
                    + "/span | //label[text() = '" + element + "']/ancestor::td/"
                    + "span[contains(@class, 'pairRight')"
                    + "and not(contains(@class, 'BeneficiaryClauseLastUpdate'))]"));
            if (dateField.getText().length() > 1) {
                try {
                    listOfDatesToReturn.add(driver.findElement(By.xpath(
                            "//label[text() = '" + element + "']/ancestor::td/span[contains(@class, 'pairRight')]"
                                    + "/span | //label[text() = '" + element + "']/ancestor::td/"
                                    + "span[contains(@class, 'pairRight')"
                                    + "and not(contains(@class, 'BeneficiaryClauseLastUpdate'))]")).getText());
                } catch (Exception e) {
                    throw new NullPointerException(e.toString());
                }
            }
        }
        return listOfDatesToReturn;
    }
}
