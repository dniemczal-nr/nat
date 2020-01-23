package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import cucumber.api.DataTable;
import org.openqa.selenium.By;
import org.openqa.selenium.InvalidArgumentException;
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

    @FindBy(id = "outerSectionINS_PolicyMonitor")
    private WebElement policyMonitorSection;

    @FindBy(id = "INS_PolicyOperations")
    private WebElement policyOperationsSection;

    @FindBy(xpath = "//span[contains(@class, 'pairRight') and contains(@class, 'fieldspan_INS__MonitorPolicyHint')]")
    private WebElement hintFieldValue;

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
                "//label[text() = 'Primary Customer ID:']/ancestor::td/span[contains(@class, 'pairRight')]/a"));
    }

    public boolean checkIfFieldHasHyperlinkAsValue(String fieldName) {
        String path = "//span/label[text() = '" + fieldName + "']/ancestor::td/span[contains(@class, 'pairRight')]/a";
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

    public void goToTab(String tabName) {
        String path = "//a[text() = '" + tabName + "']";
        waits.waitForElementToBeClickableAndClick(driver.findElement(By.xpath(path)));
    }

    public boolean checkIfPolicyMonitorSectionIsPlacedLast() {
        String path = "//div[contains(@id, 'outerSection')]";
        List<WebElement> elements = driver.findElements(By.xpath(path));
        if (elements.size() != 0) {
            WebElement lastElement = elements.get(elements.size() - 1);
            return lastElement.getText().equals(policyMonitorSection.getText());
        } else {
            return false;
        }
    }

    private String appendTwoStrings(DataTable dataTable) {
        List<String> listOfStrings = new ArrayList<>(dataTable.asList(String.class));
        return listOfStrings.get(0) + " " + listOfStrings.get(1);
    }

    public boolean checkContentOfHintField(DataTable dataTable) {
        return appendTwoStrings(dataTable).equals(hintFieldValue.getText());
    }

    public boolean checkOrderOfTabForSection(DataTable dataTable) {
        List<Map<String, String>> stringMaps = dataTable.asMaps(String.class, String.class);
        boolean result = true;
        for (Map<String, String> row : stringMaps) {
            switch (row.get("section name")) {
                case "Intermediary Policy Details":
                    result = result & row.get("tab name").equals(driver.findElement(By.xpath(
                            "(//div[@id = 'outerSectionINS_PolicyDetailsContractSummary']//li)["
                                    + row.get("no. in order") + "]"))
                            .getText());
                    break;
                case "Operations List":
                    result = result & row.get("tab name").equals(driver.findElement(By.xpath(
                            "(//div[@id = 'outerSectionINS_OperationsList']//li)[" + row.get("no. in order") + "]"))
                            .getText());
                    break;
                case "Policy Monitor":
                    result = result & row.get("tab name").equals(driver.findElement(By.xpath(
                            "(//div[@id = 'outerSectionINS_PolicyMonitor']//li[not(contains(@class, 'live_button'))])["
                                    + row.get("no. in order") + "]"))
                            .getText());
                    break;
                default:
                    throw new InvalidArgumentException("Invalid section name.");
            }
        }
        return result;
    }

    public boolean isPolicyOperationsSectionPresent() {
        return utils.isElementPresent(policyOperationsSection);
    }

    public boolean doesValueInColumnOperationIdHasHyperlink() throws NoSuchFieldException {
        waits.waitForElementVisibility(By.xpath("(//table[@id = 'dcDataTable']//tr[@class = 'dc-table-row'])[1]"));
        if (!utils.isElementPresent(By.xpath("//span[@class = 'prepended']"))) {
            try {
                return utils.isElementPresent(By.xpath("(//td[@class = 'dc-table-column _1']/a)[1]"));
            } catch (Exception e) {
                throw new NoSuchFieldException(e.toString());
            }
        }
        return false;
    }
}