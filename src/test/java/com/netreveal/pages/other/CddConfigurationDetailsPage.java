package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.HashMap;
import java.util.Map;

import static com.netreveal.support.ScenarioDataContainer.Property.*;

public class CddConfigurationDetailsPage extends CommonNetRevealPage<CddConfigurationDetailsPage> {
    public static CddConfigurationDetailsPage initCddConfigurationDetailsPage() {
        return new CddConfigurationDetailsPage().get();
    }

    @FindBy(id = "sys_sm_section_shared_list_detailssys_sm_button_manage_shared_list_data0_spanicon")
    private WebElement manageData;

    @FindBy(xpath = "//a[img[@id=\"fInfoListsParentNode\"]]")
    private WebElement expandList;

    @FindBy(xpath = "(//div[@class=\"shared-list-data-sort-wrapper\"])[1]")
    private WebElement tableHeaderFirstColumn;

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
    }

    public boolean checkThatRowHasCorrectRiskWeight(String code, String weight) {
        waitForListToLoad();
        String path = "//tr[td/span[text()=\"" + code + "/td[4]";
        if (utils.isElementPresent(By.xpath(path))) {
            return driver.findElement(By.xpath(path)).getText().equals(weight);
        }
        return false;
    }

    public boolean checkThatRowWithCodeExists(String code) {
        waitForListToLoad();
        String path = "//tr[td/span[text()=\"" + code + "\"]]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean checkThatRowHasCorrectSavedRiskWeight() throws Exception {
        waitForListToLoad();
        String path = "//tr[td/span[text()=\"" + scenarioDataContainer.getValue(column) + "\"]]/td[4]";
        if (utils.isElementPresent(By.xpath(path))) {
            return driver.findElement(By.xpath(path)).getText().equals(scenarioDataContainer.getValue(score));
        }
        return false;
    }

    public boolean isSavedCountryOnTheList() throws Exception {
        waitForListToLoad();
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
        waitForListToLoad();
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
        waitForListToLoad();
        for (Object country : scenarioDataContainer.getValues(addressList)) {
            String path = "//tr[td/span[text()=\"" + country + "\"]]/td[4]";
            if (utils.isElementPresent(By.xpath(path))) {
                return false;
            }
        }
        return true;
    }

    public boolean checkThatCountryListAreNotPresent() throws Exception {
        waitForListToLoad();
        for (Object country : scenarioDataContainer.getValues(countryList)) {
            String path = "//tr[td/span[text()=\"" + country + "\"]]/td[4]";
            if (utils.isElementPresent(By.xpath(path))) {
                return false;
            }
        }
        return true;
    }

    public boolean checkIfSanctionRowHasCorrectSavedRiskWeight() throws Exception {
        waitForListToLoad();
        String path = "//tr[td/span[text()=\"" + scenarioDataContainer.getValue(sanctionStatus) + "\"]]/td[4]";
        if (utils.isElementPresent(By.xpath(path))) {
            return driver.findElement(By.xpath(path)).getText().equals(scenarioDataContainer.getValue(score));
        }
        return false;
    }

    public boolean checkIfSurveillanceRowHasCorrectSavedRiskWeight() throws Exception {
        waitForListToLoad();
        String path = "//tr[td/span[text()=\"" + scenarioDataContainer.getValue(surveillanceStatus) + "\"]]/td[4]";
        if (utils.isElementPresent(By.xpath(path))) {
            return driver.findElement(By.xpath(path)).getText().equals(scenarioDataContainer.getValue(score));
        }
        return false;
    }

    public boolean checkIfAgeRowHasCorrectSavedRiskWeight() throws Exception {
        waitForListToLoad();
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
}
