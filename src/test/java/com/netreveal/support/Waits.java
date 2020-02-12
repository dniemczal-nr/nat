package com.netreveal.support;

import com.frameworkium.core.ui.pages.BasePage;
import org.openqa.selenium.By;
import org.openqa.selenium.StaleElementReferenceException;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

public class Waits extends BasePage<Waits> {

    public void waitForElementVisibility(WebElement locator) {
        new WebDriverWait(driver, 120)
                .until(ExpectedConditions.visibilityOf(locator));
    }

    public void waitForElementVisibility(WebElement locator, int timeout) {
        new WebDriverWait(driver, timeout)
                .until(ExpectedConditions.visibilityOf(locator));
    }

    public void waitForElementVisibility(By locator) {
        new WebDriverWait(driver, 120)
                .until(ExpectedConditions.visibilityOfElementLocated(locator));
    }

    public void waitForElementVisibility(By locator, int timeout) {
        new WebDriverWait(driver, timeout)
                .until(ExpectedConditions.visibilityOfElementLocated(locator));
    }

    public void waitForElementInvisibility(WebElement locator) {
        new WebDriverWait(driver, 120)
                .until(ExpectedConditions.invisibilityOf(locator));
    }

    public void waitForElementInvisibility(WebElement locator, int timeout) {
        new WebDriverWait(driver, timeout)
                .until(ExpectedConditions.invisibilityOf(locator));
    }

    public void waitForElementInvisibility(By locator) {
        new WebDriverWait(driver, 120)
                .until(ExpectedConditions.invisibilityOfElementLocated(locator));
    }

    public void waitForElementInvisibility(By locator, int timeout) {
        new WebDriverWait(driver, timeout)
                .until(ExpectedConditions.invisibilityOfElementLocated(locator));
    }

    public void waitForElementToBeClickable(WebElement locator) {
        new WebDriverWait(driver, 120)
                .until(ExpectedConditions.elementToBeClickable(locator));
    }

    public void waitForElementToBeClickable(WebElement locator, int timeout) {
        new WebDriverWait(driver, timeout)
                .until(ExpectedConditions.elementToBeClickable(locator));
    }

    public void waitForElementToBeClickable(By locator) {
        new WebDriverWait(driver, 120)
                .until(ExpectedConditions.elementToBeClickable(locator));
    }

    public void waitForElementToBeClickable(By locator, int timeout) {
        new WebDriverWait(driver, timeout)
                .until(ExpectedConditions.elementToBeClickable(locator));
    }

    public void waitForElementToBeClickableAndClick(WebElement locator) {
        new WebDriverWait(driver, 120)
                .until(ExpectedConditions.elementToBeClickable(locator));
        new WebDriverWait(driver, 2)
                .ignoring(StaleElementReferenceException.class)
                .until((WebDriver d) -> {
                    locator.click();
                    return true;
                });
    }

    public void waitForElementToBeClickableAndClick(WebElement locator, int timeout) {
        new WebDriverWait(driver, timeout)
                .until(ExpectedConditions.elementToBeClickable(locator));
        new WebDriverWait(driver, 2)
                .ignoring(StaleElementReferenceException.class)
                .until((WebDriver d) -> {
                    locator.click();
                    return true;
                });
    }

    public void waitForElementToBeClickableAndClick(By locator) {
        new WebDriverWait(driver, 120)
                .until(ExpectedConditions.elementToBeClickable(locator));
        new WebDriverWait(driver, 2)
                .ignoring(StaleElementReferenceException.class)
                .until((WebDriver d) -> {
                    d.findElement(locator).click();
                    return true;
                });
    }
}
