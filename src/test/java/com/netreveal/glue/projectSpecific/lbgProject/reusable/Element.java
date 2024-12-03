package com.netreveal.glue.projectSpecific.lbgProject.reusable;

import static org.junit.Assert.assertTrue;
import static org.junit.Assert.fail;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import java.awt.Color;
import java.io.File;
import java.io.IOException;
import java.time.Duration;
import java.util.List;
import java.util.StringTokenizer;
import java.util.concurrent.TimeUnit;

//import com.netreveal.pageobjects.HomePage;

import org.apache.commons.io.FileUtils;
//import org.apache.poi.ss.usermodel.Sheet;
//import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.*;
import org.apache.poi.ss.usermodel.Sheet;
import org.apache.poi.ss.usermodel.Workbook;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.openqa.selenium.*;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;

//import com.netreveal.pageobjects.AllAlertsPage;

//import SeleniumHelper.SeleniumHelper;
//import SupportLibraries.CRAFT_Report;
//import SupportLibraries.CRAFT_Report.Status;
//import commonFunctions.Common;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import junit.framework.Assert;

public class Element extends Common {
	public static void validateText(By by, String label, String expectedText) {
		boolean found = false;
		int attempts = 0;
		String text = "";
		while (attempts < 2) {
			try {
				JavascriptExecutor je = (JavascriptExecutor) driver;
				WebElement element = driver.findElement(by);
				je.executeScript("arguments[0].scrollIntoView(true);", element);
				text = driver.findElement(by).getText();
				if (text.equals(expectedText))

					found = true;

				break;
			} catch (StaleElementReferenceException e) {
				// TODO: handle exception
			}

			catch (Exception e) {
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

	public static String getText(By by) {
		String text;
		try {
			text = driver.findElement(by).getText().trim();

		} catch (Exception e) {
			WebDriverWait wait = new WebDriverWait(driver, (10));
			wait.ignoring(StaleElementReferenceException.class).ignoring(NoSuchElementException.class)
					.withMessage("Text is not found...." + by);
			text = wait.until(ExpectedConditions.visibilityOfElementLocated(by)).getText().trim();
		}
		return text;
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

	public static String getTextByValue(By by) {
		int attempts = 0;
		String text = "";
		while (attempts < 2) {
			try {
				text = driver.findElement(by).getAttribute("value");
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

	public static String getSelectedDropdownValue(By by) {
		int attempts = 0;
		String text = "";
		while (attempts < 2) {
			try {
				attempts++;
				Select s = new Select(driver.findElement(by));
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
	public static void clickEnter(By by) {
		try {
			driver.findElement(by).sendKeys(Keys.ENTER);
			
		} catch (Exception e) {
			// TODO: handle exception
		}

	}

	public static void enterText(By by, String label, String inputValue) {
		boolean found = false;
		int attempts = 0;

		while (attempts < 2) {
			try {

				driver.findElement(by).clear();
				driver.findElement(by).sendKeys(inputValue);
				found = true;

				break;
			} catch (StaleElementReferenceException e) {
				// e.printStackTrace();
			} catch (Exception e) {
				waitFor(2000);
				// e.printStackTrace();
			}
			attempts++;

		}
		if (found) {
			// CRAFT_Report.LogInfo("Type "+label, "Successfully typed "+inputValue+" in
			// text box", Status.PASS);
		} else {
			// CRAFT_Report.LogInfo("Type ", "Failed to type "+inputValue+" in text box",
			// Status.FAIL);
		}

	}

	public static void hitEnterButton(By by) {
		boolean found = false;
		int attempts = 0;

		while (attempts < 2) {
			try {

				driver.findElement(by).submit();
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

	public static void click(By by, String label) {
		boolean found = false;
		int attempts = 0;

		while (attempts < 2) {
			try {

				driver.findElement(by).click();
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
//			fail("Failed to click on "+label);
		}
		Element.waitFor(2000);
	}

	public static void javaScriptClick(By by, String label) {
		boolean found = false;
		int attempts = 0;

		while (attempts < 2) {
			try {

				// driver.findElement(by).click();;

				WebElement element = driver.findElement(by);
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
		if (found) {
			// CRAFT_Report.LogInfo("Click on "+label, "Successfully clicked on "+label,
			// Status.PASS);
		} else {
			// CRAFT_Report.LogInfo("Click on"+label, "Failed to click on "+label,
			// Status.FAIL);
		}
		Element.waitFor(1000);
	}

	public static List<WebElement> GetListOfAllElements(By by) {
		WebDriverWait wait = new WebDriverWait(driver, (20));
		wait.ignoring(NoSuchElementException.class).ignoring(ElementNotInteractableException.class)
				.ignoring(StaleElementReferenceException.class)
				.withMessage("List of WebElement is not getting...." + by);
		List<WebElement> list = wait.until(ExpectedConditions.visibilityOfAllElementsLocatedBy(by));
		return list;
	}

	public static void clickWebElement(WebElement webelement, String label) {
		boolean found = false;
		int attempts = 0;
		while (attempts < 2) {
			try {
				System.out.println("attempt:" + attempts);
				attempts++;
				/*
				 * if(SeleniumHelper.browser.contains("chrome")) {
				 * 
				 * WebElement element=webelement;
				 * je.executeScript("arguments[0].scrollIntoView(true);",element); }
				 */
				new WebDriverWait(driver, (30)).until(ExpectedConditions.visibilityOf(webelement));
				webelement.click();
				found = true;

				break;
			} catch (StaleElementReferenceException e) {
				waitFor(1000);
			} catch (WebDriverException e) {
				/*
				 * if(attempts==1) { je.executeScript("scroll(250, 0)"); } else {
				 * je.executeScript("scroll(0, 250)"); }
				 */
				e.printStackTrace();
			}

			catch (Exception e) {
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
			}

			catch (Exception e) {
				waitFor(2000);
			}
			attempts++;
		}
		if (found) {

		} else {

		}

	}

	public static void check(By by, String label) {
		boolean found = false;
		int attempts = 0;

		while (attempts < 2) {
			try {
				new WebDriverWait(driver, (30))
						.until(ExpectedConditions.visibilityOfElementLocated(by));
				if (driver.findElement(by).isSelected()) {
					System.out.println("Element Checked");
				} else {
					driver.findElement(by).click();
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

	public static void verifyText(By by, String label, String expectedText) {
		boolean found = false;
		int attempts = 0;
		String text = "";
		while (attempts < 2) {
			try {
				JavascriptExecutor je = (JavascriptExecutor) driver;
				WebElement element = driver.findElement(by);
				je.executeScript("arguments[0].scrollIntoView(true);", element);
				try {
					text = driver.findElement(by).getText();
					found = true;
				} catch (Exception e) {
					// TODO: handle exception
					text = driver.findElement(by).getText().replace("\n", " ");
					found = true;
				}

				break;
			} catch (StaleElementReferenceException e) {
				// TODO: handle exception
			}

			catch (Exception e) {
				waitFor(2000);
			}
			attempts++;
		}
		if (found & text.equals(expectedText)) {
			assertTrue(true);
		} else {
			assertTrue(false);
		}
	}

	public static void verifyTextContains(By by, String label, String expectedText) {
		boolean found = false;
		int attempts = 0;
		String text = "";
		while (attempts < 2) {
			try {
				JavascriptExecutor je = (JavascriptExecutor) driver;
				WebElement element = driver.findElement(by);
				je.executeScript("arguments[0].scrollIntoView(true);", element);
				text = driver.findElement(by).getText().replace("\n", " ");
				found = true;

				break;
			} catch (StaleElementReferenceException e) {
				// TODO: handle exception
			}

			catch (Exception e) {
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

	public static void verifyTextareaText(By by, String label, String expectedText) {
		boolean found = false;
		int attempts = 0;
		String text = "";
		while (attempts < 2) {
			try {
				text = driver.findElement(by).getAttribute("value").replace("\n", " ");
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

	public static void deselect(By by, String label, String VisibleTextValue) {
		int attempts = 0;
		while (attempts < 2) {
			try {
				Select s = new Select(driver.findElement(by));
				s.deselectByVisibleText(VisibleTextValue);

			} catch (StaleElementReferenceException e) {
				// TODO: handle exception
			}

			catch (Exception e) {
				waitFor(2000);
			}
			attempts++;
		}
	}

	public static void select(By by, String label, String VisibleTextValue) {
		int attempts = 0;
		Select s = new Select(driver.findElement(by));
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

	public static String getColor(By by) {
		int attempts = 0;
		String text = "";
		while (attempts < 2) {
			try {
				text = driver.findElement(by).getCssValue("background-color");
				break;
			} catch (StaleElementReferenceException e) {
				// TODO: handle exception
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
		Color c = new Color(r, g, b);
		String color_code = "#" + Integer.toHexString(c.getRGB()).substring(2);

		return color_code;
	}

	public static String getTextColor(By by) {
		int attempts = 0;
		String text = "";
		while (attempts < 2) {
			try {
				text = driver.findElement(by).getCssValue("color");
				break;
			} catch (StaleElementReferenceException e) {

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
		String hex = String.format("#%02X%02X%02X", r, g, b);
		return hex;
	}

	public static boolean IsDisplayed(By by) {

		try {
			WebDriverWait wait = new WebDriverWait(driver, (5));
			wait.ignoring(NoSuchElementException.class).ignoring(ElementNotInteractableException.class)
					.withMessage("Element not found...." + by);
			WebElement until = wait.until(ExpectedConditions.visibilityOfElementLocated(by));
			return until.isDisplayed();
		} catch (TimeoutException e) {
			return false;
		}

	}

	public static boolean IsEnabled(By by) {

		boolean found = false;
		for (int i = 0; i < 2; i++) {
			try {
				/*
				 * WebDriverWait wait = new WebDriverWait(driver, 1); WebElement element =
				 * wait.until(ExpectedConditions.elementToBeClickable(by));
				 */
				found = driver.findElement(by).isEnabled();

			} catch (NoSuchElementException e) {
				found = false;
			} catch (TimeoutException e) {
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

	public static boolean IsSelected(By by) {

		boolean found = true;
		for (int i = 0; i < 2; i++) {
			try {
				found = driver.findElement(by).isSelected();

			} catch (NoSuchElementException e) {
				found = false;
				// return found;
			} catch (TimeoutException e) {
				found = false;
				// return found;
			}
			if (found) {
				break;
			} else {
				Element.waitFor(1000);
			}
		}
		return found;

	}

	public static void IsPresent(By by, String label) {

		int attempts = 0;

		while (attempts < 2) {
			try {
				driver.findElement(by).isDisplayed();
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

	public static void IsPresentAndMandatory(By by, String label) {

		int attempts = 0;
		String color = "";
		while (attempts < 2) {
			try {
				color = getColor(by);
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

	public static void Wait(By by) {

		int attempts = 0;

		while (attempts < 2) {
			try {
				try {
					Thread.sleep(1000);
				} catch (InterruptedException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
				driver.findElement(by).isDisplayed();
				break;
			} catch (StaleElementReferenceException e) {
				// TODO: handle exception
			}

			catch (Exception e) {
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
		WebDriverWait wait = new WebDriverWait(driver, (30));
		wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popup_processing));
	}

	public static void waitForProcessingPopup1() {
		WebDriverWait wait = new WebDriverWait(driver, (30));
		wait.until(ExpectedConditions.invisibilityOfElementLocated(AllAlertsPage.popup_processing));
	}

	/// In release 2.3.1 -
	public static void MouseOver(By by, String label) {
		/*
		 * Actions actions = new Actions(driver); WebElement we=driver.findElement(by);
		 * actions.moveToElement(we).perform(); //CRAFT_Report.LogInfo("Click "+label,
		 * "Clicked on "+label, Status.PASS); Element.waitFor(1500); Element.click(by,
		 * label);
		 */

		/*
		 * WebElement we=driver.findElement(by); String mouseOverScript =
		 * "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}"
		 * ; ((JavascriptExecutor) driver).executeScript(mouseOverScript,we);
		 * Element.waitFor(1500);
		 * ((JavascriptExecutor)driver).executeScript("arguments[0].click();",we);
		 */
		WebElement element = driver.findElement(by);
		// Create a new Actions object
		Actions actions = new Actions(driver);
		// Move the mouse over the element
		actions.moveToElement(element).build().perform();
//		WebElement element = driver.findElement(by);
//		JavascriptExecutor executor = (JavascriptExecutor) driver;
//		executor.executeScript("arguments[0].click();", element);

	}

	public static void MouseOverForMenu(By by, String label) {
		/*
		 * Actions actions = new Actions(driver); WebElement we=driver.findElement(by);
		 * actions.moveToElement(we).perform(); //CRAFT_Report.LogInfo("Click "+label,
		 * "Clicked on "+label, Status.PASS); Element.waitFor(1500);
		 */

		WebElement we = driver.findElement(by);
		String mouseOverScript = "if(document.createEvent){var evObj = document.createEvent('MouseEvents');evObj.initEvent('mouseover',true, false); arguments[0].dispatchEvent(evObj);} else if(document.createEventObject) { arguments[0].fireEvent('onmouseover');}";
		((JavascriptExecutor) driver).executeScript(mouseOverScript, we);
		// Element.waitFor(1500);
		// ((JavascriptExecutor) driver).executeScript("arguments[0].click();", we);

	}

	public static void isChecked(By by, String label) {
		int attempts = 0;
		String text = "";
		while (attempts < 2) {
			try {
				text = driver.findElement(by).getAttribute("checked");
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

	public static void validateDropDown(By by, String label, String expectedText) {
		String text = "";
		Select s = new Select(driver.findElement(by));
		text = s.getFirstSelectedOption().getText();

		if (text.equals(expectedText)) {

			// CRAFT_Report.LogInfo("Verify "+label, "Captured value "+text+" is matched
			// with expected value:"+expectedText, Status.PASS);

		} else {
			// CRAFT_Report.LogInfo("Verify "+label, "Captured value "+text+" is not matched
			// with expected value:"+expectedText, Status.FAIL);

		}

	}

	public static String validateTextByValue(By by, String label, String expectedText) {
		int attempts = 0;
		String text = "";
		while (attempts < 2) {
			try {
				text = driver.findElement(by).getAttribute("value");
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

	public static void selectByIndex(By by, String label, Integer Index) {
		int attempts = 0;
		while (attempts < 2) {
			try {
				Select s1 = new Select(driver.findElement(by));
				s1.selectByIndex(Index);
				break;
			} catch (Exception e) {
				waitFor(2000);
			}
			attempts++;
		}
	}

	public static void clearText(By by) {
		driver.findElement(by).clear();
	}

	public static void selectByValue(By by, String label, String Value) {
		int attempts = 0;
		while (attempts < 2) {
			try {
				Select s = new Select(driver.findElement(by));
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

	public static String getAttributeValue(By plus_btn_SuppAttributes1, String value) {
		return driver.findElement(plus_btn_SuppAttributes1).getAttribute(value);

	}

	public static String getPageTitle(String title) throws FrameWorkException {
		WebDriverWait wait =new WebDriverWait(driver, (10));
		if(wait.until(ExpectedConditions.titleContains(title))) {
		return driver.getTitle();
		}else
		{
		throw new FrameWorkException("Title is not Loaded");
		}
	}
	public String GetExcelRow() throws IOException
	{
		WebDriver driver = new ChromeDriver();
		driver.get("file:///path/to/your/excel..file.xlsx");
		Workbook workbook = new XSSFWorkbook(driver.getCurrentUrl());
		Sheet sheetAt = workbook.getSheetAt(0);
		int rowCount = sheetAt.getPhysicalNumberOfRows();
		System.out.println("Total number of rows: "+rowCount);
		return null;
		
	}

}
