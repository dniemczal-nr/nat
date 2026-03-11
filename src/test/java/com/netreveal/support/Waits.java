package com.netreveal.support;

import com.frameworkium.core.ui.pages.BasePage;
import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.util.List;

public class Waits extends BasePage<Waits> {

    public void waitForElementVisibility(WebElement locator) {
        new WebDriverWait(driver, 10)
                .until(ExpectedConditions.visibilityOf(locator));
    }

    public void waitForElementVisibility(WebElement locator, int timeout) {
        new WebDriverWait(driver, timeout)
                .until(ExpectedConditions.visibilityOf(locator));
    }

    public void waitForElementVisibility(By locator) {
        new WebDriverWait(driver, 10)
                .until(ExpectedConditions.visibilityOfElementLocated(locator));
    }

    public void waitForElementVisibility(By locator, int timeout) {
        new WebDriverWait(driver, timeout)
                .until(ExpectedConditions.visibilityOfElementLocated(locator));
    }

    public void waitForElementInvisibility(WebElement locator) {
        new WebDriverWait(driver, 10)
                .until(ExpectedConditions.invisibilityOf(locator));
    }

    public void waitForElementInvisibility(WebElement locator, int timeout) {
        new WebDriverWait(driver, timeout)
                .until(ExpectedConditions.invisibilityOf(locator));
    }

    public void waitForElementInvisibility(By locator) {
        new WebDriverWait(driver, 10)
                .until(ExpectedConditions.invisibilityOfElementLocated(locator));
    }

    public void waitForElementInvisibility(By locator, int timeout) {
        new WebDriverWait(driver, timeout)
                .until(ExpectedConditions.invisibilityOfElementLocated(locator));
    }

    public void waitForElementToBeClickable(WebElement locator) {
        new WebDriverWait(driver, 10)
                .until(ExpectedConditions.elementToBeClickable(locator));
    }

    public void waitForElementToBeClickable(WebElement locator, int timeout) {
        new WebDriverWait(driver, timeout)
                .until(ExpectedConditions.elementToBeClickable(locator));
    }

    public void waitForElementToBeClickable(By locator) {
        new WebDriverWait(driver, 10)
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
        new WebDriverWait(driver, 5)
                .until(ExpectedConditions.elementToBeClickable(locator));
        locator.click();
    }

    public void waitForElementToBeClickableAndClick(WebElement locator, int timeout) {
        new WebDriverWait(driver, timeout)
                .until(ExpectedConditions.elementToBeClickable(locator));
        locator.click();
    }

    public void waitForElementToBeClickableAndClick(By locator) {
        WebElement element = new WebDriverWait(driver, 10)
                .until(ExpectedConditions.elementToBeClickable(locator));
        element.click();
    }

    public void waitForTextToBePresentInElement(WebElement locator, String text) {
        new WebDriverWait(driver, 10)
                .until(ExpectedConditions.textToBePresentInElement(locator, text));
    }

    public void waitForSeconds(String time) throws InterruptedException {
        //noinspection IntegerMultiplicationImplicitCastToLong
        Thread.sleep(1000 * Integer.parseInt(time));
    }

    public void waitForProcessingToFinish(WebElement processingField) {
        try {
            waitForElementVisibility(processingField, 10);
            waitForElementInvisibility(processingField);
        } catch (Exception ignored) {
        }
    }

    /**
     * Optimized version of waitForProcessingToFinish that checks quickly if processing indicator appears.
     * If indicator doesn't appear within shortTimeout, assumes processing already completed.
     * This prevents wasting 10 seconds when table loads quickly.
     *
     * @param processingField the processing indicator element
     * @param shortTimeout quick check timeout in seconds (recommended: 0.5-1s)
     * @param longTimeout max wait for processing to finish in seconds (recommended: 10-30s)
     */
    public void waitForProcessingToFinishOptimized(WebElement processingField, int shortTimeout, int longTimeout) {
        long startTime = System.currentTimeMillis();
        try {
            // Quick check: does processing indicator appear?
            System.out.println("PERF: waitForProcessingToFinishOptimized - Quick check if processing appears (timeout: " + shortTimeout + "s)...");
            try {
                waitForElementVisibility(processingField, shortTimeout);
                long indicatorAppeared = System.currentTimeMillis();
                System.out.println("PERF: waitForProcessingToFinishOptimized - Processing indicator APPEARED after " + (indicatorAppeared - startTime) + "ms, now waiting for it to disappear...");

                // Processing started, now wait for it to finish
                waitForElementInvisibility(processingField, longTimeout);
                long processingFinished = System.currentTimeMillis();
                System.out.println("PERF: waitForProcessingToFinishOptimized - Processing FINISHED after " + (processingFinished - indicatorAppeared) + "ms (total: " + (processingFinished - startTime) + "ms)");
            } catch (TimeoutException e) {
                // Processing indicator didn't appear within shortTimeout = table already loaded!
                long endTime = System.currentTimeMillis();
                System.out.println("PERF: waitForProcessingToFinishOptimized - Processing indicator NOT appeared in " + shortTimeout + "s (" + (endTime - startTime) + "ms) - table already loaded! ✅");
            }
        } catch (Exception e) {
            long endTime = System.currentTimeMillis();
            System.out.println("PERF: waitForProcessingToFinishOptimized - Exception after " + (endTime - startTime) + "ms: " + e.getMessage());
        }
    }

    public WebElement getElementWithWaitForElementVisibility(By locator) {
        try {
            return new WebDriverWait(driver, 10).until(ExpectedConditions.presenceOfElementLocated(locator));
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

    public void waitForMilliseconds(long millis) {
        if (millis <= 0) {
            return;
        }
        try {
            Thread.sleep(millis);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt(); // preserve interrupt status
            throw new RuntimeException("Interrupted while waiting " + millis + " ms", e);
        }
    }

    /**
     * Checks if processing element exists and is visible in the current frame.
     * Re-finds element each time to avoid StaleElementReferenceException.
     *
     * @param locator the processing indicator locator
     * @return true if processing element exists, false otherwise
     */
    public boolean doesProcessingElementExist(By locator) {
        try {
            driver.manage().timeouts().implicitlyWait(0, java.util.concurrent.TimeUnit.MILLISECONDS);
            List<WebElement> elements = driver.findElements(locator);
            driver.manage().timeouts().implicitlyWait(3, java.util.concurrent.TimeUnit.SECONDS);
            return !elements.isEmpty();
        } catch (Exception e) {
            driver.manage().timeouts().implicitlyWait(3, java.util.concurrent.TimeUnit.SECONDS);
            return false;
        }
    }

    /**
     * Checks if processing has finished (element is hidden or missing).
     * Handles StaleElementReferenceException by re-finding the element.
     *
     * @param locator the processing indicator locator
     * @return true if processing has finished (element hidden or removed), false if still processing
     */
    public boolean isProcessingFinished(By locator) {
        try {
            driver.manage().timeouts().implicitlyWait(0, java.util.concurrent.TimeUnit.MILLISECONDS);
            List<WebElement> elements = driver.findElements(locator);
            driver.manage().timeouts().implicitlyWait(3, java.util.concurrent.TimeUnit.SECONDS);

            if (elements.isEmpty()) {
                return true; // Element disappeared, processing finished
            }

            String style = elements.get(0).getAttribute("style");
            return style != null && style.contains("display: none"); // Processing hidden

        } catch (org.openqa.selenium.StaleElementReferenceException e) {
            // Element became stale, assume it's being redrawn, not finished
            return false;
        } catch (Exception e) {
            driver.manage().timeouts().implicitlyWait(3, java.util.concurrent.TimeUnit.SECONDS);
            return true; // On error, assume processing is done
        }
    }

    /**
     * Waits for processing to finish with stale element handling and performance monitoring.
     * Uses polling instead of WebDriverWait to have finer control over StaleElementReferenceException.
     *
     * @param locator the processing indicator locator (By object)
     * @param maxWaitSeconds maximum time to wait for processing to finish
     * @param pollIntervalMs polling interval in milliseconds
     */
    public void waitForProcessingToFinishWithPolling(By locator, int maxWaitSeconds, int pollIntervalMs) {
        long startTime = System.nanoTime();

        if (!doesProcessingElementExist(locator)) {
            System.out.println("PERF: waitForProcessingToFinishWithPolling - no processing element found, took "
                    + ((System.nanoTime() - startTime) / 1_000_000) + " ms");
            return;
        }

        System.out.println("PERF: waitForProcessingToFinishWithPolling - processing element found, starting wait loop");

        int maxIterations = (maxWaitSeconds * 1000) / pollIntervalMs;
        int counter = 0;

        while (counter < maxIterations) {
            if (isProcessingFinished(locator)) {
                long endTime = System.nanoTime();
                System.out.println("PERF: waitForProcessingToFinishWithPolling - finished after "
                        + counter + " iterations, took " + ((endTime - startTime) / 1_000_000) + " ms");
                return;
            }

            if (logger.isDebugEnabled() && counter % 5 == 0) {
                logger.debug("Processing poll: counter=" + counter + ", elapsed="
                        + ((System.nanoTime() - startTime) / 1_000_000) + " ms");
            }

            counter++;
            try {
                Thread.sleep(pollIntervalMs);
            } catch (InterruptedException e) {
                Thread.currentThread().interrupt();
                System.out.println("PERF: waitForProcessingToFinishWithPolling - interrupted after " + counter + " iterations");
                return;
            }
        }

        long endTime = System.nanoTime();
        System.out.println("PERF: waitForProcessingToFinishWithPolling - TIMEOUT after "
                + maxIterations + " iterations (" + maxWaitSeconds + "s), took "
                + ((endTime - startTime) / 1_000_000) + " ms");
        logger.warn("Processing did not finish within " + maxWaitSeconds + " seconds");
    }

}