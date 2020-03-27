package com.netreveal.support.mapHelper;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

public class MapHelper extends BasePage<MapHelper> {

    Utils utils = new Utils();
    Waits waits = new Waits();

    public void selectOptionFromDropdownByNameAndOption(String name, String option, Map<String,String> map) {
        String cssSelector = "select[name$=\'" + map.get(name) + "\']";
        utils.selectElementByVisibleText(driver.findElement(By.cssSelector(cssSelector)),
                option);
    }

    public void sendKeyByNameAndValue(String name, String option, Map<String,String> map) {
        String cssSelector = "*[name$=\'" + map.get(name) + "\']";
        utils.sendKeyByWebElementAndText(driver.findElement(By.cssSelector(cssSelector)),
                option);
    }

    public WebElement returnWebElementByNameAndMap(String name,Map<String,String> map) {
        String cssSelector = "*[name$=\'" + map.get(name) + "\']";
        waits.waitForElementVisibility(driver.findElement(By.cssSelector(cssSelector)));
        return driver.findElement(By.cssSelector(cssSelector));
    }

    public List<String> getListOfOptionFromDropdownNameAndMap(String name,Map<String,String> map) {
        List<String> listOptions = new ArrayList<>();
        List<WebElement> optionsList = returnWebElementByNameAndMap(name, map).findElements(By.cssSelector(" option"));
        WebElement firstOption = optionsList.get(0);
        String tempValue;
        waits.waitForElementVisibility(firstOption);
        for (WebElement elem : optionsList) {
            tempValue = elem.getText();
            if (!tempValue.isEmpty()) {
                listOptions.add(tempValue);
            }
        }
        return listOptions;
    }

}
