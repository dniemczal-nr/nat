package com.netreveal.glue.projectSpecific.lbgProject.reusable;

import static org.junit.Assert.assertTrue;

import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;

import java.awt.Color;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.util.List;
import java.util.StringTokenizer;

import org.apache.commons.io.FileUtils;
import org.apache.poi.hssf.usermodel.HSSFWorkbook;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.openqa.selenium.*;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;


public class Element extends Common {
    public static void validateText(WebElement element, String label, String expectedText) {
        boolean found = false;
        int attempts = 0;
        String text = "";
        while (attempts < 2) {
            try {
                JavascriptExecutor je = (JavascriptExecutor) driver;
                je.executeScript("arguments[0].scrollIntoView(true);", element);
                text = element.getText();
                if (text.equals(expectedText)) {
                    found = true;
                    break;
                }
            } catch (StaleElementReferenceException e) {
                // TODO: handle exception
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;
        }
        if (found & text.equals(expectedText)) {
            // CRAFT_Report.LogInfo("Verify "+label, "Captured value "+text+" is matched
            // with expected value:"+expectedText, Status.PASS);
        } else {
            // CRAFT_Report.LogInfo("Verify "+label, "Captured value "+text+" is not matched
            // with expected value:"+expectedText, Status.FAIL);
        }
    }

    public static String getText(WebElement ele) {
        String text;
        try {
            text = ele.getText().trim();
        } catch (Exception e) {
            WebDriverWait wait = new WebDriverWait(driver, (30));
            wait.ignoring(StaleElementReferenceException.class).ignoring(NoSuchElementException.class)
                    .withMessage("Text is not found....");
            text = wait.until(ExpectedConditions.visibilityOf(ele)).getText().trim();
        }
        return text;
    }

    public static String getText(By by) {
        WebElement ele = driver.findElement(by);
        String text;
        try {
            text = ele.getText().trim();
        } catch (Exception e) {
            WebDriverWait wait = new WebDriverWait(driver, (30));
            wait.ignoring(StaleElementReferenceException.class).ignoring(NoSuchElementException.class)
                    .withMessage("Text is not found....");
            text = wait.until(ExpectedConditions.visibilityOf(ele)).getText().trim();
        }
        return text;
    }

    public static String getTextByValue(WebElement element) {
        int attempts = 0;
        String text = "";
        while (attempts < 2) {
            try {
                text = element.getAttribute("value");
                break;
            } catch (StaleElementReferenceException e) {
                // TODO: handle exception
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;
        }
        return text;
    }

    public static String getSelectedDropdownValue(WebElement element) {
        int attempts = 0;
        String text = "";
        while (attempts < 2) {
            try {
                attempts++;
                Select s = new Select(element);
                text = s.getFirstSelectedOption().getText();
            } catch (StaleElementReferenceException e) {
                // TODO: handle exception
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;
        }
        return text;
    }

    public static void clickEnter(WebElement element) {
        try {
            element.sendKeys(Keys.ENTER);

        } catch (Exception e) {
            // TODO: handle exception
        }
    }

    public static void enterText(WebElement element, String label, String inputValue) {
        boolean found = false;
        int attempts = 0;
        while (attempts < 2) {
            try {
                element.clear();
                element.sendKeys(inputValue);
                found = true;
                break;
            } catch (StaleElementReferenceException e) {
                // e.printStackTrace();
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;
        }

        if (found) {
            // CRAFT_Report.LogInfo("Type " + label, "Successfully typed " + inputValue + " in text box", Status.PASS);
        } else {
            // CRAFT_Report.LogInfo("Type ", "Failed to type " + inputValue + " in text box", Status.FAIL);
        }
    }

    public static void hitEnterButton(WebElement element) {
        boolean found = false;
        int attempts = 0;
        while (attempts < 2) {
            try {
                element.clear();
                element.submit();
                found = true;
                break;
            } catch (StaleElementReferenceException e) {
                // TODO: handle exception
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;

        }
        if (found) {
            // CRAFT_Report.LogInfo("Hit Enter ", "Successfully Pressed Enter button",
            // Status.PASS);
        } else {
            // CRAFT_Report.LogInfo("Hit Enter ", "Failed to Pressed Enter button",
            // Status.FAIL);
        }

    }

    public static void click(WebElement element, String label) {
        boolean found = false;
        int attempts = 0;
        while (attempts < 2) {
            try {
                waits.waitForElementToBeClickableAndClick(element);
                found = true;
                break;
            } catch (StaleElementReferenceException e) {
                // TODO: handle exception
            } catch (Exception e) {
                waits.waitForMilliseconds(2000);
            }
            attempts++;
        }
        Element.waitFor(2000);
    }

    public static void click(By by, String label) {
        boolean found = false;
        int attempts = 0;
        while (attempts < 2) {
            try {
                waits.waitForElementToBeClickableAndClick(by);
                found = true;
                break;
            } catch (StaleElementReferenceException e) {
                // TODO: handle exception
            } catch (Exception e) {
                waits.waitForMilliseconds(2000);
            }
            attempts++;
        }
        Element.waitFor(2000);
    }

    public static void javaScriptClick(WebElement element, String label) {
        boolean found = false;
        int attempts = 0;

        while (attempts < 2) {
            try {
                JavascriptExecutor executor = (JavascriptExecutor) driver;
                executor.executeScript("arguments[0].click();", element);

                found = true;

                break;
            } catch (StaleElementReferenceException e) {
                // TODO: handle exception
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;
        }
        Element.waitFor(1000);
    }

    public static List<WebElement> getListOfAllElements(By by) {
        WebDriverWait wait = new WebDriverWait(driver, (20));
        wait.ignoring(NoSuchElementException.class).ignoring(ElementNotInteractableException.class)
                .ignoring(StaleElementReferenceException.class)
                .withMessage("List of WebElement is not getting...." + by);
        return wait.until(ExpectedConditions.visibilityOfAllElementsLocatedBy(by));
    }

    public static List<WebElement> getListOfAllElements(WebElement webElement) {
        WebDriverWait wait = new WebDriverWait(driver, (20));
        wait.ignoring(NoSuchElementException.class).ignoring(ElementNotInteractableException.class)
                .ignoring(StaleElementReferenceException.class)
                .withMessage("List of WebElement is not getting...." + webElement);
        return wait.until(ExpectedConditions.visibilityOfAllElements(webElement));
    }

    public static void clickWebElement(WebElement webelement, String label) {
        boolean found = false;
        int attempts = 0;
        while (attempts < 2) {
            try {
                System.out.println("attempt:" + attempts);
                attempts++;
                waits.waitForElementToBeClickableAndClick(webelement);
                found = true;

                break;
            } catch (StaleElementReferenceException e) {
                waitFor(1000);
            } catch (WebDriverException e) {
                e.printStackTrace();
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;
        }
        if (found) {
            // CRAFT_Report.LogInfo("Click on "+label, "Successfully clicked on "+label,
            // Status.PASS);
        } else {
            // CRAFT_Report.LogInfo("Click on"+label, "Failed to click on "+label,
            // Status.FAIL);
        }

    }

    public static void javaScriptClickWebElement(WebElement webelement, String label) {
        boolean found = false;
        int attempts = 0;
        while (attempts < 2) {
            try {
                System.out.println("attempt:" + attempts);
                attempts++;

                new WebDriverWait(driver, (30)).until(ExpectedConditions.visibilityOf(webelement));

                JavascriptExecutor executor = (JavascriptExecutor) driver;
                executor.executeScript("arguments[0].click();", webelement);

                found = true;

                break;
            } catch (StaleElementReferenceException e) {
                waitFor(1000);
            } catch (WebDriverException e) {
                e.printStackTrace();
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;
        }
        if (found) {
            //empty block
        } else {
            //empty block
        }
    }

    public static void check(WebElement element, String label) {
        boolean found = false;
        int attempts = 0;

        while (attempts < 2) {
            try {
                if (element.isSelected()) {
                    System.out.println("Element Checked");
                } else {
                    waits.waitForElementToBeClickableAndClick(element);
                }
                found = true;
                break;
            } catch (StaleElementReferenceException e) {
                // TODO: handle exception
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;

        }
        if (found) {
            // CRAFT_Report.LogInfo("Click on "+label, "Successfully clicked on "+label,
            // Status.PASS);
        } else {
            // CRAFT_Report.LogInfo("Click on"+label, "Failed to click on "+label,
            // Status.FAIL);
        }

    }

    public static void verifyText(WebElement element, String label, String expectedText) {
        boolean found = false;
        int attempts = 0;
        String text = "";
        while (attempts < 2) {
            try {
                JavascriptExecutor je = (JavascriptExecutor) driver;
                je.executeScript("arguments[0].scrollIntoView(true);", element);
                try {
                    text = element.getText();
                    found = true;
                } catch (Exception e) {
                    // TODO: handle exception
                    text = element.getText().replace("\n", " ");
                    found = true;
                }
                break;
            } catch (StaleElementReferenceException e) {
                // TODO: handle exception
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;
        }
        assertTrue(found & text.equals(expectedText));
    }

    public static void verifyTextContains(WebElement element, String label, String expectedText) {
        boolean found = false;
        int attempts = 0;
        String text = "";
        while (attempts < 2) {
            try {
                JavascriptExecutor je = (JavascriptExecutor) driver;
                je.executeScript("arguments[0].scrollIntoView(true);", element);
                text = element.getText().replace("\n", " ");
                found = true;

                break;
            } catch (StaleElementReferenceException e) {
                // TODO: handle exception
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;
        }
        if (found & text.contains(expectedText)) {
            // CRAFT_Report.LogInfo("Verify "+label, "Captured value "+text+" is contains
            // expected value:"+expectedText, Status.PASS);
        } else {
            // CRAFT_Report.LogInfo("Verify "+label, "Captured value "+text+" is not
            // contains expected value:"+expectedText, Status.FAIL);
        }
    }

    public static void verifyTextareaText(WebElement element, String label, String expectedText) {
        boolean found = false;
        int attempts = 0;
        String text = "";
        while (attempts < 2) {
            try {
                text = element.getAttribute("value").replace("\n", " ");
                found = true;
                break;
            } catch (StaleElementReferenceException e) {
                // TODO: handle exception
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;

        }
        if (found & text.equals(expectedText)) {
            // CRAFT_Report.LogInfo(label, "Captured value "+text+" is matched with expected
            // value:"+expectedText, Status.PASS);
        } else {
            // CRAFT_Report.LogInfo(label, "Captured value "+text+" is not matched with
            // expected value:"+expectedText, Status.FAIL);

        }
    }

    public static void deselect(WebElement element, String label, String VisibleTextValue) {
        int attempts = 0;
        while (attempts < 2) {
            try {
                Select select = new Select(element);
                select.deselectByVisibleText(VisibleTextValue);
            } catch (StaleElementReferenceException e) {
                // TODO: handle exception
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;
        }
    }

    public static void select(WebElement element, String label, String VisibleTextValue) {
        int attempts = 0;
        Select s = new Select(element);
        while (attempts < 2) {
            try {

                s.selectByVisibleText(VisibleTextValue);
                break;
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;
        }
    }

    public static String getColor(WebElement element) {
        int attempts = 0;
        String text = "";
        while (attempts < 2) {
            try {
                text = element.getCssValue("background-color");
                break;
            } catch (StaleElementReferenceException e) {
                // TODO: handle exception
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;
        }
        String substring = text.substring(5);
        StringTokenizer st = new StringTokenizer(substring);
        int r = Integer.parseInt(st.nextToken(",").trim());
        int g = Integer.parseInt(st.nextToken(",").trim());
        int b = Integer.parseInt(st.nextToken(",").trim());
        Color c = new Color(r, g, b);

        return "#" + Integer.toHexString(c.getRGB()).substring(2);
    }

    public static String getTextColor(WebElement element) {
        int attempts = 0;
        String text = "";
        while (attempts < 2) {
            try {
                text = element.getCssValue("color");
                break;
            } catch (StaleElementReferenceException e) {
                //empty block
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;

        }
        String s1 = text.substring(5);
        StringTokenizer st = new StringTokenizer(s1);
        int r = Integer.parseInt(st.nextToken(",").trim());
        int g = Integer.parseInt(st.nextToken(",").trim());
        int b = Integer.parseInt(st.nextToken(",").trim());
        return String.format("#%02X%02X%02X", r, g, b);
    }

    public static boolean isDisplayed(WebElement element) {
        try {
            WebDriverWait wait = new WebDriverWait(driver, 5);
            wait.ignoring(NoSuchElementException.class)
                    .ignoring(ElementNotInteractableException.class)
                    .withMessage("Element not found...." + element);
            WebElement until = wait.until(ExpectedConditions.visibilityOf(element));
            return until.isDisplayed();
        } catch (TimeoutException e) {
            return false;
        }
    }

    public static boolean isDisplayed(By by) {
        try {
            WebDriverWait wait = new WebDriverWait(driver, 5);
            wait.ignoring(NoSuchElementException.class)
                    .ignoring(ElementNotInteractableException.class)
                    .withMessage("Element not found...." + by);
            WebElement until = wait.until(ExpectedConditions.visibilityOf(driver.findElement(by)));
            return until.isDisplayed();
        } catch (TimeoutException e) {
            return false;
        }
    }

    public static boolean isEnabled(WebElement element) {
        boolean found = false;
        for (int i = 0; i < 2; i++) {
            try {
                found = element.isEnabled();
            } catch (NoSuchElementException | TimeoutException e) {
                found = false;
            }
            if (found) {
                break;
            } else {
                Element.waitFor(500);
            }
        }
        return found;
    }

    public static boolean isSelected(WebElement element) {
        boolean found = true;
        for (int i = 0; i < 2; i++) {
            try {
                found = element.isSelected();
            } catch (NoSuchElementException | TimeoutException e) {
                found = false;
            }
            if (found) {
                break;
            } else {
                Element.waitFor(1000);
            }
        }
        return found;

    }

    public static void isPresent(WebElement element, String label) {
        int attempts = 0;
        while (attempts < 2) {
            try {
                element.isDisplayed();
                // CRAFT_Report.LogInfo("Verify "+label, label+" is Displayed to the user",
                // Status.PASS);
                break;
            } catch (Exception e) {
                // CRAFT_Report.LogInfo("Verify "+label, label+" is not Displayed to the user",
                // Status.FAIL);
            }
            attempts++;
        }
    }

    public static void isPresentAndMandatory(WebElement element, String label) {
        int attempts = 0;
        String color = "";
        while (attempts < 2) {
            try {
                color = getColor(element);
                if (color.equals("#ffffcc")) {
                    break;
                }
            } catch (Exception e) {
                // CRAFT_Report.LogInfo("Verify "+label, label+" is not Displayed to the user",
                // Status.FAIL);
            }
            attempts++;
        }
        if (color.equals("#ffffcc")) {
            // CRAFT_Report.LogInfo("Verify "+label, label+" is Displayed to the user and It
            // is mandatory field", Status.PASS);
        } else {
            // CRAFT_Report.LogInfo("Verify "+label, label+" is Displayed to the user and It
            // is not a mandatory field", Status.FAIL);
        }
    }

    public static void wait(WebElement element) {
        int attempts = 0;
        while (attempts < 2) {
            try {
                try {
                    Thread.sleep(1000);
                } catch (InterruptedException e) {
                    // TODO Auto-generated catch block
                    e.printStackTrace();
                }
                element.isDisplayed();
                break;
            } catch (StaleElementReferenceException e) {
                // TODO: handle exception
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;
        }
    }

    public static void screenShot(String path) throws IOException {
        TakesScreenshot shot = ((TakesScreenshot) driver);
        File SrcFile = shot.getScreenshotAs(OutputType.FILE);
        long sec = System.currentTimeMillis();
        File DestFile = new File(path + sec + ".png");
        FileUtils.copyFile(SrcFile, DestFile);
    }

    public static void scrolldown() {
        try {
            Thread.sleep(1000);
        } catch (InterruptedException e) {
            // TODO Auto-generated catch block
            e.printStackTrace();
        }
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollBy(0,250)", "");
    }

    public static void scrollUp() {
        try {
            Thread.sleep(1000);
        } catch (InterruptedException e) {
            // TODO Auto-generated catch block
            e.printStackTrace();
        }
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollBy(0,-250)");
    }

    public static void scrollRight() {
        try {
            Thread.sleep(1000);
        } catch (InterruptedException e) {
            // TODO Auto-generated catch block
            e.printStackTrace();
        }
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.scrollBy(500,0)", "");

    }

    public static void waitFor(int milliseconds) {
        try {
            Thread.sleep(milliseconds);
        } catch (InterruptedException e) {
            // TODO Auto-generated catch block
            e.printStackTrace();
        }
    }

    public static void waitForProcessingPopup() {
        waits.waitForElementInvisibility(AllAlertsPage.popupProcessing);
    }

    public static void waitForProcessingPopup1() {
        WebDriverWait wait = new WebDriverWait(driver, (30));
        wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popupProcessing1));
    }

    /// In release 2.3.1 -
    public static void mouseOver(WebElement element, String label) {
        Actions actions = new Actions(driver);
        actions.moveToElement(element).build().perform();
    }

    public static void mouseOverForMenu(WebElement element, String label) {
        String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
        ((JavascriptExecutor) driver).executeScript(mouseOverScript, element);
    }

    public static void isChecked(WebElement element, String label) {
        int attempts = 0;
        String text = "";
        while (attempts < 2) {
            try {
                text = element.getAttribute("checked");
                break;
            } catch (StaleElementReferenceException e) {
                // TODO: handle exception
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;

        }
        if (text.equals("checked")) {
            // CRAFT_Report.LogInfo("Verify " + label + " checkbox has been selected", label
            // + " has been successfuly checked", Status.PASS);
        } else {
            // CRAFT_Report.LogInfo("Verify " + label + " checkbox has been selected", label
            // + " has not been successfuly checked", Status.PASS);
        }
    }

    public static void validateDropDown(WebElement element, String label, String expectedText) {
        String text = "";
        Select s = new Select(element);
        text = s.getFirstSelectedOption().getText();

        if (text.equals(expectedText)) {

            // CRAFT_Report.LogInfo("Verify "+label, "Captured value "+text+" is matched
            // with expected value:"+expectedText, Status.PASS);

        } else {
            // CRAFT_Report.LogInfo("Verify "+label, "Captured value "+text+" is not matched
            // with expected value:"+expectedText, Status.FAIL);

        }

    }

    public static String validateTextByValue(WebElement element, String label, String expectedText) {
        int attempts = 0;
        String text = "";
        while (attempts < 2) {
            try {
                text = element.getAttribute("value");
                if (text.equals(expectedText)) {

                    // CRAFT_Report.LogInfo("Verify "+label, "Captured value "+text+" is matched
                    // with expected value:"+expectedText, Status.PASS);

                } else {
                    // CRAFT_Report.LogInfo("Verify "+label, "Captured value "+text+" is not matched
                    // with expected value:"+expectedText, Status.FAIL);
                }
                break;
            } catch (StaleElementReferenceException e) {
                // TODO: handle exception
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;
        }
        return text;
    }

    public static void selectByIndex(WebElement element, String label, Integer Index) {
        int attempts = 0;
        while (attempts < 2) {
            try {
                Select s1 = new Select(element);
                s1.selectByIndex(Index);
                break;
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;
        }
    }

    public static void clearText(WebElement element) {
        element.clear();
    }

    public static void selectByValue(WebElement element, String label, String Value) {
        int attempts = 0;
        while (attempts < 2) {
            try {
                Select s = new Select(element);
                s.selectByValue(Value);
                break;
            } catch (Exception e) {
                waitFor(2000);
            }
            attempts++;
        }
    }

    public static void submit(By locator) {
        driver.findElement(locator).sendKeys(Keys.ENTER);
    }

    public static String getAttributeValue(By element, String value) {
        return driver.findElement(element).getAttribute(value);

    }

    public static String getPageTitle(String title) throws FrameWorkException {
        WebDriverWait wait = new WebDriverWait(driver, (10));
        if (wait.until(ExpectedConditions.titleContains(title))) {
            return driver.getTitle();
        } else {
            throw new FrameWorkException("Title is not Loaded");
        }
    }

    public String getExcelRow() throws IOException {
        WebDriver driver = new ChromeDriver();
        String filePath = "///path/to/your/excel..file.xlsx";
        try (FileInputStream fileInputStream = new FileInputStream(filePath)) {
            Workbook workbook = new HSSFWorkbook(fileInputStream);
            Sheet sheetAt = workbook.getSheetAt(0);
            int rowCount = sheetAt.getPhysicalNumberOfRows();
            System.out.println("Total number of rows: " + rowCount);

            // You might want to return some meaningful data from the sheet
            return String.valueOf(rowCount);
        } catch (IOException e) {
            e.printStackTrace();
            throw e;
        }

    }

}
