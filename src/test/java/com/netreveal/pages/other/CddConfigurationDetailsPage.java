package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import static com.netreveal.support.ScenarioDataContainer.Property.*;

public class CddConfigurationDetailsPage extends CommonNetRevealPage<CddConfigurationDetailsPage> {
    public static CddConfigurationDetailsPage initCddConfigurationDetailsPage() {
        return new CddConfigurationDetailsPage().get();
    }

    @FindBy(id = "sys_sm_section_shared_list_detailssys_sm_button_manage_shared_list_data0_spanicon")
    private WebElement manageData;

    @FindBy(xpath = "//a[img[@id=\"bInfoListsParentNode\"]]")
    private WebElement expandList;

    @FindBy(xpath = "(//div[@class=\"shared-list-data-sort-wrapper\"])[1]")
    private WebElement tableHeaderFirstColumn;

    @FindBy(xpath = "//div[@id=\"messages\"]/div[text()=\"error\"]")
    private WebElement errorMessage;

    @FindBy(id = "back")
    private WebElement backButton;

    @FindBy(xpath = "//table[contains(@class, \"shared-list-data-table-wrapper\")]")
    private WebElement sharedListDataTable;

    private void waitForListToLoad() {
        long startTime = System.currentTimeMillis();
        while ((System.currentTimeMillis() - startTime) < 60000) {
            if (utils.isElementPresent(tableHeaderFirstColumn)) {
                break;
            }
        }
    }

    public void openListWithName(String listName) {
        WebElement list = driver.findElement(By.xpath("//a[text()=\"" + listName + "\"]"));
        if (!list.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(expandList);
        }
        waits.waitForElementToBeClickableAndClick(list);
        waits.waitForElementToBeClickableAndClick(manageData);
        long startTime = System.currentTimeMillis();
        while ((System.currentTimeMillis() - startTime) < 360000) {
            if (utils.isElementPresent(tableHeaderFirstColumn) && !utils.isElementPresent(errorMessage)) {
                break;
            } else if (utils.isElementPresent(errorMessage) && errorMessage.isDisplayed()) {
                backButton.click();
                waits.waitForElementToBeClickableAndClick(manageData);
                waitForListToLoad();
            }
        }
    }

    public boolean checkThatRowHasCorrectRiskWeight(String code, String weight) {
        String path = "//tr[td/span[text()=\"" + code + "/td[4]";
        if (utils.isElementPresent(By.xpath(path))) {
            return driver.findElement(By.xpath(path)).getText().equals(weight);
        }
        return false;
    }

    public boolean checkThatRowWithCodeExists(String code) {
        String path = "//tr[td/span[text()=\"" + code + "\"]]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean checkThatRowHasCorrectSavedRiskWeight() throws Exception {
        String path = "//tr[td/span[text()=\"" + scenarioDataContainer.getValue(column) + "\"]]/td[4]";
        if (utils.isElementPresent(By.xpath(path))) {
            return driver.findElement(By.xpath(path)).getText().equals(scenarioDataContainer.getValue(score));
        }
        return false;
    }

    public boolean isSavedCountryOnTheList() throws Exception {
        String countryPath = "//tr[td/span[text()=\"" + scenarioDataContainer.getValue(column) + "\"]]";
        if (utils.isElementPresent(tableHeaderFirstColumn)) {
            return utils.isElementPresent(By.xpath(countryPath));
        }
        return false;
    }

    public boolean isVariableRsfEqualTo(String value) throws Exception {
        return scenarioDataContainer.getValue(score).equals(value);
    }

    public boolean checkThatCountryListRowsHaveCorrectSavedRiskWeight() throws Exception {
        Map<String, Integer> countryScoreMap = new HashMap<String, Integer>();
        for (Object country : scenarioDataContainer.getValues(countryList)) {
            String path = "//tr[td/span[text()=\"" + country + "\"]]/td[4]";
            countryScoreMap.put(country.toString(), Integer.parseInt(driver.findElement(By.xpath(path)).getText()));
        }
        countryScoreMap = utils.sortMapByValue(countryScoreMap);
        return countryScoreMap.entrySet().iterator().next().getValue()
                == Integer.parseInt(scenarioDataContainer.getValue(score));
    }

    public boolean checkThatAddressCountryListAreNotPresent() throws Exception {
        for (Object country : scenarioDataContainer.getValues(addressList)) {
            String path = "//tr[td/span[text()=\"" + country + "\"]]/td[4]";
            if (utils.isElementPresent(By.xpath(path))) {
                return false;
            }
        }
        return true;
    }

    public boolean checkThatCountryListAreNotPresent() throws Exception {
        for (Object country : scenarioDataContainer.getValues(countryList)) {
            String path = "//tr[td/span[text()=\"" + country + "\"]]/td[4]";
            if (utils.isElementPresent(By.xpath(path))) {
                return false;
            }
        }
        return true;
    }

    public boolean checkIfSanctionRowHasCorrectSavedRiskWeight() throws Exception {
        String path = "//tr[td/span[text()=\"" + scenarioDataContainer.getValue(sanctionStatus) + "\"]]/td[4]";
        if (utils.isElementPresent(By.xpath(path))) {
            return driver.findElement(By.xpath(path)).getText().equals(scenarioDataContainer.getValue(score));
        }
        return false;
    }

    public boolean checkIfSurveillanceRowHasCorrectSavedRiskWeight() throws Exception {
        String path = "//tr[td/span[text()=\"" + scenarioDataContainer.getValue(surveillanceStatus) + "\"]]/td[4]";
        if (utils.isElementPresent(By.xpath(path))) {
            return driver.findElement(By.xpath(path)).getText().equals(scenarioDataContainer.getValue(score));
        }
        return false;
    }

    public boolean checkIfAgeRowHasCorrectSavedRiskWeight() throws Exception {
        String path = "";
        String mature = "50% et plus";
        String minors = "Mineur";
        int age = Integer.parseInt(scenarioDataContainer.getValue(customerAge));

        if (age > 18) {
            path = "//tr[td/span[text()=\"" + mature + "\"]]/td[5]";
            if (utils.isElementPresent(By.xpath(path))) {
                return driver.findElement(By.xpath(path)).getText().equals(scenarioDataContainer.getValue(score));
            }
        } else {
            path = "//tr[td/span[text()=\"" + minors + "\"]]/td[5]";
            if (utils.isElementPresent(By.xpath(path))) {
                return driver.findElement(By.xpath(path)).getText().equals(scenarioDataContainer.getValue(score));
            }
        }
        return false;
    }

    public boolean checkIfTracfinRowHasCorrectSavedRiskWeight() throws Exception {
        String path = "//tr[td/span[text()=\"" + scenarioDataContainer.getValue(tracfinStatus) + "\"]]/td[4]";
        if (utils.isElementPresent(By.xpath(path))) {
            return driver.findElement(By.xpath(path)).getText().equals(scenarioDataContainer.getValue(score));
        }
        return false;
    }

    public boolean isOrgUnitCodeRestirctedToOneSpecific() {
        List<WebElement> orgUnits = sharedListDataTable.findElements(By.xpath("//tr/td[3]"));
        for (WebElement orgUnit : orgUnits) {
            if (!orgUnit.getText().equals((orgUnits.get(0).getText()))) {
                return false;
            }
        }
        return true;
    }
}