package com.netreveal.support.mapHelper;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.ExceptionHelper;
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

    public void selectOptionFromDropdownByNameAndOption(String name, String option, Map<String, String> map) {
        if (map.get(name).isEmpty()) {
            ExceptionHelper.wrongTestValueExc(getAllPossibleValuesFromMap(map));
        } else {
            String cssSelector = "select[name$=\'" + map.get(name) + "\']";
            utils.selectElementByVisibleText(driver.findElement(By.cssSelector(cssSelector)),
                    option);
        }
    }

    public void sendKeyByNameAndValue(String name, String option, Map<String, String> map) {
        if (map.get(name).isEmpty()) {
            ExceptionHelper.wrongTestValueExc(getAllPossibleValuesFromMap(map));
        } else {
            String cssSelector = "*[name$=\'" + map.get(name) + "\']";
            utils.sendKeyByWebElementAndText(driver.findElement(By.cssSelector(cssSelector)),
                    option);
        }
    }

    public WebElement getWebElementByNameAndMap(String name, Map<String, String> map) {
        if (map.get(name).isEmpty()) {
            ExceptionHelper.wrongTestValueExc(getAllPossibleValuesFromMap(map));
            return null;
        } else {
            return getWebElementByFieldTypeAndValue("name", map.get(name));
        }
    }

    public WebElement getWebElementByTitleAndMap(String name, Map<String, String> map) {
        if (map.get(name).isEmpty()) {
            ExceptionHelper.wrongTestValueExc(getAllPossibleValuesFromMap(map));
            return null;
        } else {
            return getWebElementByFieldTypeAndValue("title", map.get(name));
        }
    }

    private WebElement getWebElementByFieldTypeAndValue(String field, String value) {
        String cssSelector = "*["
                + field + "$=\'" + value + "\']";
        waits.waitForElementVisibility(driver.findElement(By.cssSelector(cssSelector)));
        return driver.findElement(By.cssSelector(cssSelector));
    }

    public List<String> getListOfOptionFromDropdownNameAndMap(String name, Map<String, String> map) {
        List<String> listOptions = new ArrayList<>();
        List<WebElement> optionsList = getWebElementByNameAndMap(name, map).findElements(By.cssSelector(" option"));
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

    private String getAllPossibleValuesFromMap(Map<String, String> map) {
        StringBuilder sb = new StringBuilder();
        sb.append("\nWrong value been passed correct are:\n");
        for (Map.Entry<String, String> value : map.entrySet()) {
            sb.append(value.getKey()).append(", ");
        }
        return sb.toString();
    }
}