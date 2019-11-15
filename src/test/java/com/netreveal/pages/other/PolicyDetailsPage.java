package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

public class PolicyDetailsPage extends CommonNetRevealPage<PolicyDetailsPage> {
    public static PolicyDetailsPage initPolicyDetailsPage() {
        return new PolicyDetailsPage().get();
    }

    private WebElement getPolicyIntermediaryDetailsTab() {
        return policyIntermediaryDetailsTab;
    }

    @FindBy(id = "INS_IntermediaryPolicyDetailstab")
    private WebElement policyIntermediaryDetailsTab;

    public boolean checkIfPageContainsTabs(List<String> listOfTabs) {
        boolean result = false;
        for (String element : listOfTabs) {
            result = utils.isElementPresent(By.xpath("//a[text() = '" + element + "']"));
        }
        return result;
    }

    public boolean checkIfDropdownContainsOption(List<Map<String, String>> mapList) {
        boolean result = true;
        for (Map<String, String> aList : mapList) {
            String dropDownName = aList.get("drop down name");
            String dropDownOption = aList.get("drop down option");
            if (dropDownOption != null) {
                switch (dropDownName) {
                    case "Create New Case":
                        result = result & utils.isElementPresent(By.xpath(
                                "//span[text() = '" + dropDownOption + "' and contains(@id, 'CreateCase')]"));
                        break;
                    case "Create New Alert":
                        result = result & utils.isElementPresent(By.xpath(
                                "//span[text() = '" + dropDownOption + "' and contains(@id, 'CreateAlert')]"));
                        break;
                    case "Go back to Alert->Subjects":
                        result = result & utils.isElementPresent(By.xpath("//span[text() = "
                                + "'Subjects']/ancestor::li/descendant::span[text() = '" + dropDownOption + "']"));
                        break;
                    case "Go back to Alert->Entities":
                        result = result & utils.isElementPresent(By.xpath("//span[text() = "
                                + "'Entities']/ancestor::li/descendant::span[text() = '" + dropDownOption + "']"));
                        break;
                    default:
                        throw new IllegalArgumentException();
                }
            }
        }
        return result;
    }

    public boolean checkIfFieldPrimaryCustomerIdHasHyperlinkAsValue() {
        return utils.isElementPresent(By.xpath(
                "//label[text() = 'Primary Customer ID:']/ancestor::td/span[contains(@class, 'pairRight')]"));
    }

    public boolean checkIfFieldHasHyperlinkAsValue(String fieldName) {
        String path = "//label[text() = '" + fieldName + "']/ancestor::td/span[contains(@class, 'pairRight')]";
        waits.waitForElementVisibility(driver.findElement(By.xpath(path)));
        if (driver.findElement(By.xpath(path)).toString().length() > 1) {
            return utils.isElementPresent(By.xpath(path));
        } else {
            throw new IllegalStateException();
        }
    }

    public List<String> getDates(List<String> listOfDates) {
        List<String> listOfDatesToReturn = new ArrayList<String>();
        WebElement dateField;
        for (String element : listOfDates) {
            String path = "//label[text() = '"
                    + element + "']/ancestor::td/span[contains(@class, 'pairRight')]"
                    + "/span | //label[text() = '" + element + "']/ancestor::td/"
                    + "span[contains(@class, 'pairRight')"
                    + "and not(contains(@class, 'BeneficiaryClauseLastUpdate'))]";
            dateField = driver.findElement(By.xpath(path));
            if (dateField.getText().length() > 1) {
                try {
                    listOfDatesToReturn.add(driver.findElement(By.xpath(path)).getText());
                } catch (Exception e) {
                    throw new NullPointerException(e.toString());
                }
            }
        }
        return listOfDatesToReturn;
    }

    public void clickOnPolicyIntermediaryDetailsTab() {
        waits.waitForElementToBeClickableAndClick(policyIntermediaryDetailsTab);
    }

    public boolean checkIfPolicyIntermediaryDetailsTabIsASecondTab() {
        String nameOfSecondTab = driver.findElement(By.xpath(
                "(//div[@id = 'outerSectionINS_PolicyDetailsContractSummary']//li)[2]")).getText();
        return nameOfSecondTab.equals(getPolicyIntermediaryDetailsTab().getText());
    }
}
