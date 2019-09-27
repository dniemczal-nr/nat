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


    public void openListWithName(String listName) {
        WebElement list = driver.findElement(By.xpath("//a[text()=\"" + listName + "\"]"));
        if (!list.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(expandList);
        }
        waits.waitForElementToBeClickableAndClick(list);
        waits.waitForElementToBeClickableAndClick(manageData);
    }

    public boolean checkThatRowHasCorrectRiskWeight(String code, String weight) {
        String path = "//tr[td/span[text()=\"" + code + "/td[4]";
        long startTime = System.currentTimeMillis();
        while ((System.currentTimeMillis() - startTime) < 60000) {
            if (utils.isElementPresent(By.xpath(path))) {
                return driver.findElement(By.xpath(path)).getText().equals(weight);
            }
        }
        return false;
    }

    public boolean checkThatRowWithCodeExists(String code) {
        String path = "//tr[td/span[text()=\"" + code + "\"]]";
        long startTime = System.currentTimeMillis();
        while ((System.currentTimeMillis() - startTime) < 60000) {
            if (utils.isElementPresent(By.xpath(path))) {
                return true;
            }
        }
        return false;
    }

    public boolean checkThatRowHasCorrectSavedRiskWeight() throws Exception {
        String path = "//tr[td/span[text()=\"" + scenarioDataContainer.getValue(column) + "\"]]/td[4]";
        long startTime = System.currentTimeMillis();
        while ((System.currentTimeMillis() - startTime) < 60000) {
            if (utils.isElementPresent(By.xpath(path))) {
                return driver.findElement(By.xpath(path)).getText().equals(scenarioDataContainer.getValue(score));
            }
        }
        return false;
    }

    public boolean isSavedCountryOnTheList() throws Exception {
        String countryPath = "//tr[td/span[text()=\"" + scenarioDataContainer.getValue(column) + "\"]]";
        long startTime = System.currentTimeMillis();
        while ((System.currentTimeMillis() - startTime) < 60000) {
            if (utils.isElementPresent(tableHeaderFirstColumn)) {
                return utils.isElementPresent(By.xpath(countryPath));
            }
        }
        return false;
    }

    public boolean isVariableRsfEqualTo(String value) throws Exception {
        return scenarioDataContainer.getValue(score).equals(value);
    }

    public boolean checkThatCountryListRowsHaveCorrectSavedRiskWeight() throws Exception {
        long startTime = System.currentTimeMillis();
        while ((System.currentTimeMillis() - startTime) < 60000) {
            if (utils.isElementPresent(tableHeaderFirstColumn)) {
                break;
            }
        }
        Map<String, Integer> countryScoreMap = new HashMap<String, Integer>();
        for (Object country : scenarioDataContainer.getValues(countryList)) {
            String path = "//tr[td/span[text()=\"" + country + "\"]]/td[4]";
            countryScoreMap.put(country.toString(), Integer.parseInt(driver.findElement(By.xpath(path)).getText()));
        }
        countryScoreMap = utils.sortMapByValue(countryScoreMap);
        return countryScoreMap.entrySet().iterator().next().getValue()
                == Integer.parseInt(scenarioDataContainer.getValue(score));
    }
}