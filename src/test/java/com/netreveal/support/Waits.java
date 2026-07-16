package com.netreveal.support;

import com.frameworkium.core.ui.pages.BasePage;
import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.util.concurrent.TimeUnit;

public class Waits extends BasePage<Waits> {

    public void waitForElementVisibility(WebElement locator) {
        new WebDriverWait(driver, 30)
                .until(ExpectedConditions.visibilityOf(locator));
    }

    public void waitForElementVisibility(WebElement locator, int timeout) {
        new WebDriverWait(driver, timeout)
                .until(ExpectedConditions.visibilityOf(locator));
    }

    public void waitForElementVisibility(By locator) {
        new WebDriverWait(driver, 30)
                .until(ExpectedConditions.visibilityOfElementLocated(locator));
    }

    public void waitForElementVisibility(By locator, int timeout) {
        new WebDriverWait(driver, timeout)
                .until(ExpectedConditions.visibilityOfElementLocated(locator));
    }

    public void waitForElementInvisibility(WebElement locator) {
        new WebDriverWait(driver, 30)
                .until(ExpectedConditions.invisibilityOf(locator));
    }

    public void waitForElementInvisibility(WebElement locator, int timeout) {
        new WebDriverWait(driver, timeout)
                .until(ExpectedConditions.invisibilityOf(locator));
    }

    public void waitForElementInvisibility(By locator) {
        new WebDriverWait(driver, 30)
                .until(ExpectedConditions.invisibilityOfElementLocated(locator));
    }

    public void waitForElementInvisibility(By locator, int timeout) {
        new WebDriverWait(driver, timeout)
                .until(ExpectedConditions.invisibilityOfElementLocated(locator));
    }

    public void waitForElementToBeClickable(WebElement locator) {
        new WebDriverWait(driver, 30)
                .until(ExpectedConditions.elementToBeClickable(locator));
    }

    public void waitForElementToBeClickable(WebElement locator, int timeout) {
        new WebDriverWait(driver, timeout)
                .until(ExpectedConditions.elementToBeClickable(locator));
    }

    public void waitForElementToBeClickable(By locator) {
        new WebDriverWait(driver, 30)
                .until(ExpectedConditions.elementToBeClickable(locator));
    }

    public void waitForElementToBeClickable(By locator, int timeout) {
        new WebDriverWait(driver, timeout)
                .until(ExpectedConditions.elementToBeClickable(locator));
    }

    public boolean isElementClickableUntilTimeout(WebElement locator, int timeout) {
        try {
            new WebDriverWait(driver, timeout)
                    .until(ExpectedConditions.elementToBeClickable(locator));
            return true;
        } catch (TimeoutException e) {
            logger.info("Waiting for element to be clickable - TIMEOUT");
            return false;
        }
    }

    public void waitForElementToBeClickableAndClick(WebElement locator) {
        new WebDriverWait(driver, 30)
                .until(ExpectedConditions.elementToBeClickable(locator));
        locator.click();
    }

    public void waitForElementToBeClickableAndClick(By locator) {
        new WebDriverWait(driver, 30)
                .until(ExpectedConditions.elementToBeClickable(locator));
        driver.findElement(locator).click();
    }

    public void waitForTextToBePresentInElement(WebElement locator, String text) {
        new WebDriverWait(driver, 10)
                .until(ExpectedConditions.textToBePresentInElement(locator, text));
    }

    public void waitForSeconds(String time) throws InterruptedException {
        waitForSecondsKeepingSessionAlive(Integer.parseInt(time), 30);
    }

    public void waitForSeconds(int defaultWaitIntervalInSeconds) {
        waitForSecondsKeepingSessionAlive(defaultWaitIntervalInSeconds, 30);
    }

    public void waitForSecondsKeepingSessionAlive(int totalSeconds, int heartbeatSeconds) {
        int remainingSeconds = totalSeconds;
        int safeHeartbeatSeconds = Math.max(1, heartbeatSeconds);

        logger.info("Waiting for {} seconds (heartbeat every {} seconds).", totalSeconds, safeHeartbeatSeconds);

        while (remainingSeconds > 0) {
            int chunkSeconds = Math.min(remainingSeconds, safeHeartbeatSeconds);
            try {
                TimeUnit.SECONDS.sleep(chunkSeconds);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                throw new RuntimeException("Wait interrupted after " + (totalSeconds - remainingSeconds)
                        + " seconds", e);
            }

            remainingSeconds -= chunkSeconds;

            if (remainingSeconds > 0) {
                logger.info("Wait progress: {} / {} seconds elapsed, {} seconds remaining.",
                        totalSeconds - remainingSeconds, totalSeconds, remainingSeconds);
                try {
                    driver.getTitle();
                } catch (RuntimeException e) {
                    throw new RuntimeException("Browser session became unavailable while waiting for "
                            + totalSeconds + " seconds", e);
                }
            }
        }

        logger.info("Completed wait of {} seconds.", totalSeconds);
    }

    public void waitForProcessingToFinish(WebElement processingField) {
        try {
            waitForElementVisibility(processingField, 5);
            waitForElementInvisibility(processingField);
        } catch (Exception ignored) {
        }
    }

    public WebElement getElementWithWaitForElementVisibility(By locator) {
        try {
            return new WebDriverWait(driver, 30).until(ExpectedConditions.presenceOfElementLocated(locator));
        } catch (Exception e) {
            if (e instanceof NoSuchElementException) {
                throw new NoSuchElementException("[Test can't locate the element: " + locator.toString()
                        + "]/n " + e.getMessage());
            } else {
                throw e;
            }
        }
    }

    public WebElement getElementWithWaitForElementVisibility(By locator, Integer timeOut) {
        try {
            return new WebDriverWait(driver, timeOut).until(ExpectedConditions.presenceOfElementLocated(locator));
        } catch (Exception e) {
            if (e instanceof NoSuchElementException) {
                throw new NoSuchElementException("[Test can't locate the element: " + locator.toString() + "]/n "
                        + e.getMessage());
            } else {
                throw e;
            }
        }
    }

    public void waitForMilliseconds(int i) {
        try {
            new WebDriverWait(driver, 60).wait(i);
        } catch (InterruptedException e) {
            throw new RuntimeException(e);
        }
    }
}