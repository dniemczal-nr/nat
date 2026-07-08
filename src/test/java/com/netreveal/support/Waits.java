package com.netreveal.support;

import com.frameworkium.core.ui.pages.BasePage;
import org.openqa.selenium.By;
import org.openqa.selenium.ElementClickInterceptedException;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.StaleElementReferenceException;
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
            waitForElementVisibility(processingField, PROCESSING_APPEAR_TIMEOUT);
        } catch (Exception ignored) {
            return;
        }
        try {
            waitForElementInvisibility(processingField);
        } catch (Exception ignored) {
        }
    }

    private static final int PROCESSING_APPEAR_TIMEOUT = 2;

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

    /**
     * Robustly clicks an element that may be covered by the DataTables "processing" overlay.
     *
     * <p>Designed for high-load runs (full regression) where several actions run in parallel and the
     * overlay appears / disappears multiple times and stays visible longer than usual. The method:
     * <ol>
     *     <li>waits for the processing overlay to be gone,</li>
     *     <li>waits for the target to be clickable and scrolls it into the middle of the viewport,</li>
     *     <li>re-checks the overlay right before the click (guards against the overlay re-appearing),</li>
     *     <li>retries on {@link ElementClickInterceptedException} / {@link StaleElementReferenceException}
     *         / {@link TimeoutException} until {@code maxWaitSeconds} elapses,</li>
     *     <li>falls back to a JavaScript click as a last resort so a lingering overlay cannot block it.</li>
     * </ol>
     *
     * @param targetLocator     locator of the element to click
     * @param processingLocator locator of the processing / loading overlay that may intercept the click
     * @param maxWaitSeconds    overall budget (in seconds) for the whole retry loop
     */
    public void clickIgnoringProcessingOverlay(By targetLocator, By processingLocator, int maxWaitSeconds) {
        long deadline = System.currentTimeMillis() + maxWaitSeconds * 1000L;
        Throwable lastError = null;

        while (System.currentTimeMillis() < deadline) {
            try {
                // 1. Wait until the overlay is gone (handles it re-appearing under load).
                waitUntilProcessingGone(processingLocator, maxWaitSeconds);

                // 2. Make sure the target itself is ready.
                WebElement element = new WebDriverWait(driver, 5)
                        .until(ExpectedConditions.elementToBeClickable(targetLocator));

                // 3. Bring it into the centre of the viewport, away from sticky headers/overlays.
                ((JavascriptExecutor) driver)
                        .executeScript("arguments[0].scrollIntoView({block:'center'});", element);

                // 4. Final guard: if the overlay came back in the meantime, retry instead of clicking.
                if (!isProcessingFinished(processingLocator)) {
                    waitForMilliseconds(250);
                    continue;
                }

                element.click();
                return;
            } catch (ElementClickInterceptedException | StaleElementReferenceException | TimeoutException e) {
                lastError = e;
                waitForMilliseconds(250);
            }
        }

        // Last resort - a JS click bypasses the intercepting overlay entirely.
        try {
            WebElement element = driver.findElement(targetLocator);
            ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView({block:'center'});", element);
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", element);
        } catch (Exception e) {
            throw new RuntimeException("Unable to click element " + targetLocator
                    + " - it stayed covered by the processing overlay " + processingLocator
                    + " for " + maxWaitSeconds + "s", lastError != null ? lastError : e);
        }
    }

    /**
     * Waits until the processing overlay is invisible or absent, swallowing timeouts so the caller
     * can still apply its own guard / retry logic.
     */
    private void waitUntilProcessingGone(By processingLocator, int maxWaitSeconds) {
        try {
            new WebDriverWait(driver, maxWaitSeconds)
                    .until(ExpectedConditions.invisibilityOfElementLocated(processingLocator));
        } catch (TimeoutException ignored) {
            // Fall through - the click loop guards against and retries on a lingering overlay.
        }
    }

}