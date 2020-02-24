package com.netreveal.support;

import com.frameworkium.core.ui.pages.BasePage;
import com.util.ExceptionHelper;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.util.Map;

public class MapFunction extends BasePage<Utils> {

    private Waits waits = new Waits();

    public String returnValueFromMapByMapAndActionName(Map<String, String> stringMap, String action) {
        if (stringMap.containsKey(action.toLowerCase())) {
            stringMap.get(action.toLowerCase());
            return stringMap.get(action.toLowerCase());
        }
        return "";
    }

    public WebElement returnWebElementFromMapOrAllMapValues(Map<String, String> stringMap, String action) {
        String s = returnValueFromMapByMapAndActionName(stringMap,
                action.toLowerCase());
        if (s.isEmpty()) {
            ExceptionHelper.wrongTestValueExc(returnValuesOfMap(stringMap));
            return null;
        } else {
            String xpath = "//*[@name=\'"
                    + s + "\']";
            WebElement element = driver.findElement(By.xpath(xpath));
            waits.waitForElementVisibility(element);
            System.out.println("Value for " + action + " is " + element.getText());
            return element;
        }

    }

    public WebElement returnWebElementByNameValueAndMap(String nameFieldValue, Map<String,String> stringMap) {
        return returnWebElementFromMapOrAllMapValues(stringMap,
                nameFieldValue);
    }

    public WebElement returnWebElementByKeyActionNameFromMapOrAllMapValues(
            Map<String, String> stringMap, String action) {
        String s = returnValueFromMapByMapAndActionName(stringMap,
                action.toLowerCase());
        if (s.isEmpty()) {
            ExceptionHelper.wrongTestValueExc(returnValuesOfMap(stringMap));
            return null;
        } else {
            String xpath = "//a//span/text()[normalize-space()=\'"
                    + s + "\']/parent::span";
            WebElement element = driver.findElement(By.xpath(xpath));
            waits.waitForElementVisibility(element);
            System.out.println("Value for " + action + " is " + element.getText());
            return element;
        }

    }

    public String returnStringFromMapImgOrAllMapValues(Map<String, String> stringMap, String action) {
        String s = returnValueFromMapByMapAndActionName(stringMap,
                action.toLowerCase());
        if (s.isEmpty()) {
            ExceptionHelper.wrongTestValueExc(returnValuesOfMap(stringMap));
            return returnValuesOfMap(stringMap);
        } else {
            WebElement multiActionElement = findElementByImgAlt(
                    s);
            String tempValue = multiActionElement.getText();
            waits.waitForElementToBeClickableAndClick(multiActionElement);
            System.out.println("Value for " + action + " is " + tempValue);
            return tempValue;
        }
    }

    public String returnStringFromMapAuditOrAllMapValues(Map<String, String> stringMap, String action) {
        String s = returnValueFromMapByMapAndActionName(stringMap,
                action.toLowerCase());
        if (s.isEmpty()) {
            ExceptionHelper.wrongTestValueExc(returnValuesOfMap(stringMap));
            return returnValuesOfMap(stringMap);
        } else {
            WebElement multiActionElement = findElementByClassInAuditLogTable(
                    s);
            String tempValue = multiActionElement.getText();
            System.out.println("Value for " + action + " is " + tempValue);
            return tempValue;
        }
    }

    private String returnValuesOfMap(Map<String, String> stringMap) {
        StringBuilder sb = new StringBuilder();
        sb.append("\nWrong value been passed correct are:\n");
        for (Map.Entry<String, String> value : stringMap.entrySet()) {
            sb.append(value.getKey()).append(", ");
        }
        return sb.toString();
    }

    private WebElement findElementByImgAlt(String imgAlt) {
        return driver.findElement(By.xpath("//a[*[img[contains(@alt,\'"
                + imgAlt + "\')]]]"));
    }

    private WebElement findElementByClassInAuditLogTable(String className) {
        return driver.findElement(By.xpath("//td[contains(@class,\'"
                + className + "\')]"));
    }

}
