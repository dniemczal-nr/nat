package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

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
            expandList.click();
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

    public boolean checkThatRowHasCorrectSavedRiskWeight(String type) {
        String path = "//tr[td/span[text()=\"" + scenarioDataContainer.getValue("column") + "\"]]/td[4]";
        long startTime = System.currentTimeMillis();
        while ((System.currentTimeMillis() - startTime) < 60000) {
            if (utils.isElementPresent(By.xpath(path)) && type.toLowerCase().equals("positive")) {
                return driver.findElement(By.xpath(path))
                        .getText().equals(scenarioDataContainer.getValue("score"));
            } else if (utils.isElementPresent(By.xpath(path)) && type.toLowerCase().equals("negative")) {
                return !driver.findElement(By.xpath(path))
                        .getText().equals(scenarioDataContainer.getValue("score"));
            }
        }
        return false;
    }

    public boolean isSavedCountryOnTheList() {
        String countryPath = "//tr[td/span[text()=\"" + scenarioDataContainer.getValue("column") + "\"]]";
        long startTime = System.currentTimeMillis();
        while ((System.currentTimeMillis() - startTime) < 60000) {
            if (utils.isElementPresent(tableHeaderFirstColumn)) {
                return utils.isElementPresent(By.xpath(countryPath));
            }
        }
        return false;
    }

    public boolean isVariableRsfEqualTo(String value) {
        return scenarioDataContainer.getValue("score").equals(value);
    }
}