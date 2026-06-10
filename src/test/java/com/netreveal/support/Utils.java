package com.netreveal.support;

import com.frameworkium.core.ui.pages.BasePage;
import com.ibm.msg.client.jms.JmsConnectionFactory;
import com.ibm.msg.client.jms.JmsFactoryFactory;
import com.ibm.msg.client.wmq.WMQConstants;
import net.lingala.zip4j.core.ZipFile;
import net.lingala.zip4j.exception.ZipException;
import org.apache.commons.io.FileUtils;
import org.openqa.selenium.*;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.remote.LocalFileDetector;
import org.openqa.selenium.remote.RemoteWebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.testng.Assert;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

import static com.google.common.truth.Truth.assertWithMessage;

import java.io.*;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.security.SecureRandom;
import java.sql.Timestamp;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;
import javax.jms.*;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.transform.OutputKeys;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;
import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathConstants;
import javax.xml.xpath.XPathFactory;

import static java.lang.Thread.sleep;

public class Utils extends BasePage<Utils> {

    private Waits waits = new Waits();
    private static final Hashtable<String, String> replacementContainer = new Hashtable<>();
    private Properties locatorProperties = new Properties();
    private Properties configurationProperties = new Properties();
    private static Utils instance;
    private static final String ALPHANUM = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
    private static final SecureRandom SECURE_RANDOM = new SecureRandom();

    @FindBy(xpath = ".//div[contains(@class, 'dataTables_processing')]")
    protected WebElement processingTable;

    public Utils() {
        String appVersion = System.getProperty("appVersion");
        String baseLocatorsFile = "config/generic/locators.properties";
        String projectTestPropertiesFile = "config/generic/projectConfiguration.properties";

        try {
            InputStream inputStream = getClass().getClassLoader().getResourceAsStream(baseLocatorsFile);
            locatorProperties.load(inputStream);
        } catch (Exception e) {
            logger.error("Base locators file was not found.");
        }

        if (System.getProperty("appVersion") != null) {
            Properties appDedicatedProperties = new Properties();
            String appDedicatedLocatorsFile = String.format("locators_%1$s.properties", appVersion);
            InputStream dedicatedPropStream = getClass().getClassLoader().getResourceAsStream(appDedicatedLocatorsFile);

            try {
                appDedicatedProperties.load(dedicatedPropStream);
                locatorProperties.putAll(appDedicatedProperties);
            } catch (Exception e) {
                logger.info(String.format("Locators file for app version = %1$s was not found.", appVersion));
            }
        }

        try {
            InputStream inputStream = getClass().getClassLoader().getResourceAsStream(projectTestPropertiesFile);
            Properties projectDedicatedProperties = new Properties();
            projectDedicatedProperties.load(inputStream);
            configurationProperties.putAll(projectDedicatedProperties);
        } catch (Exception e) {
            logger.info("Project configuration file was not found.");
        }
    }

    public String getVariable(String variable) {
        return replacementContainer.get(variable);
    }

    public void putVariable(String variable, String value) {
        if (replacementContainer.containsKey(variable)) {
            replacementContainer.replace(variable, value);
        } else {
            replacementContainer.put(variable, value);
        }
    }

    public static String buildContainsTextXpath(String text) {
        if (text == null) {
            throw new IllegalArgumentException("text cannot be null");
        }
        if (!text.contains("'")) {
            return "//*[contains(normalize-space(text()),'" + text + "')]";
        }
        String[] parts = text.split("'");
        StringBuilder concat = new StringBuilder("concat(");
        for (int i = 0; i < parts.length; i++) {
            concat.append("'").append(parts[i]).append("'");
            if (i < parts.length - 1) {
                concat.append(",\"'\",");
            }
        }
        concat.append(")");
        return "//*[contains(normalize-space(text())," + concat + ")]";
    }

    public String getCurrentDateFormatted(String pattern) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(pattern);
        Calendar c = Calendar.getInstance();
        return simpleDateFormat.format(c.getTime());
    }

    public File takeScreenshotAndReturnFile() {
        return ((TakesScreenshot) driver).getScreenshotAs(OutputType.FILE);
    }

    public void saveFile(File file, String destinationPath) {
        try {
            Files.copy(file.toPath(), new File(destinationPath).toPath(), StandardCopyOption.REPLACE_EXISTING);
            logger.info("SCREENSHOT '" + file.getName() + "' have been saved TO: ");
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    public void clickElement(WebElement element) {
        try {
            waits.waitForElementToBeClickableAndClick(element);
        } catch (ElementClickInterceptedException e) {
            logger.info("ElementClickInterceptedException caught. Trying to click with JS.");
            clickUsingJavascript(element);
        }
    }

    public void putTextIntoField(WebElement element, String text) {
        // waits.waitForElementVisibility(element);
        // element.sendKeys(text);
        try {
            waits.waitForSeconds("3");
        } catch (InterruptedException e) {
            throw new RuntimeException(e);
        }
        if (!element.getText().contains(text)) {
            putTextIntoFieldUsingJavascript(element, text);
        }
    }

    private void putTextIntoFieldUsingJavascript(WebElement element, String text) {
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].value= arguments[1];", element, text);
    }


    public void waitUntilTime(String targetTime) {
        LocalTime time = LocalTime.parse(targetTime, DateTimeFormatter.ofPattern("HH:mm"));
        LocalDateTime targetDatetime = LocalDateTime.now().with(time);
        LocalDateTime now = LocalDateTime.now();
        logger.info("Now it is: '" + now + "'. I wait until '" + targetDatetime + "'.");
        while (now.isBefore(targetDatetime)) {
            waitFor("1");
            now = LocalDateTime.now();
        }
    }

    public String getTextUsingJavascript(String xpath) {
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        return (String) executor.executeScript(
                "var xpath = arguments[0];"
                        + "var result = document.evaluate(xpath, document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null);"
                        + "return result.singleNodeValue ? result.singleNodeValue.textContent : null;",
                xpath);
    }

    public static void scrollBy(int verticalPixels, WebDriver driver) {
        JavascriptExecutor js = (JavascriptExecutor) driver;
        js.executeScript("window.scrollBy(0, arguments[0])", verticalPixels);
    }

    public void waitUntilDatetime(String targetDatetime) {
        LocalDateTime datetimeToWaitFor = LocalDateTime.parse(targetDatetime,
                DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm"));
        LocalDateTime now = LocalDateTime.now();
        logger.info("Now it is: '" + now + "'. I wait until '" + datetimeToWaitFor + "'.");
        while (now.isBefore(datetimeToWaitFor)) {
            waitFor("1");
            now = LocalDateTime.now();
        }
    }

    public void scrollPageDown() {
        driver.findElement(By.cssSelector("body")).sendKeys(Keys.CONTROL, Keys.END);
    }

    public String getDateFormatted(String date, String oldPattern, String newPattern) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(oldPattern);
        SimpleDateFormat newSimpleDateFormat = new SimpleDateFormat(newPattern);
        Date dateToWorkOn = null;
        try {
            dateToWorkOn = simpleDateFormat.parse(date);
        } catch (ParseException e) {
            throw new RuntimeException(e);
        }
        Calendar calendar = Calendar.getInstance();
        calendar.setTime(dateToWorkOn);
        return newSimpleDateFormat.format(calendar.getTime());
    }

    public String getStringDateChanged(String date, String pattern, String datePartToChange, int valueOfChange) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(pattern);
        Date dateToWorkOn = null;
        try {
            dateToWorkOn = simpleDateFormat.parse(date);
        } catch (ParseException e) {
            throw new RuntimeException(e);
        }
        Calendar calendar = Calendar.getInstance();
        calendar.setTime(dateToWorkOn);
        switch (datePartToChange) {
            case "hour":
                calendar.add(Calendar.HOUR_OF_DAY, valueOfChange);
                break;
            case "minute":
                calendar.add(Calendar.MINUTE, valueOfChange);
                break;
            case "day":
                calendar.add(Calendar.DAY_OF_YEAR, valueOfChange);
                break;
            default:

        }
        return simpleDateFormat.format(calendar.getTime());
    }

    public String getDateWithDaysChanged(String date, String pattern, int days) throws ParseException {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(pattern);
        Date dateToWorkOn = simpleDateFormat.parse(date);
        Calendar calendar = Calendar.getInstance();
        calendar.setTime(dateToWorkOn);
        calendar.add(Calendar.DAY_OF_YEAR, days);
        return simpleDateFormat.format(calendar.getTime());
    }

    public String getDateWithHoursChanged(String date, String pattern, int hours) throws ParseException {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(pattern);
        Date dateToWorkOn = simpleDateFormat.parse(date);
        Calendar calendar = Calendar.getInstance();
        calendar.setTime(dateToWorkOn);
        calendar.add(Calendar.HOUR_OF_DAY, hours);
        return simpleDateFormat.format(calendar.getTime());
    }

    public String getDateWithMinutesChanged(String date, String pattern, int minutes) throws ParseException {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(pattern);
        Date dateToWorkOn = simpleDateFormat.parse(date);
        Calendar calendar = Calendar.getInstance();
        calendar.setTime(dateToWorkOn);
        calendar.add(Calendar.MINUTE, minutes);
        return simpleDateFormat.format(calendar.getTime());
    }

    public int compareTwoStringDates(String date1, String patternOfDate1, String date2, String patternOfDate2) {
        try {
            Date dateToCompare1 = new SimpleDateFormat(patternOfDate1).parse(date1);
            Date dateToCompare2 = new SimpleDateFormat(patternOfDate2).parse(date2);
            return dateToCompare1.compareTo(dateToCompare2);
        } catch (ParseException e) {
            throw new RuntimeException(e);
        }
    }

    public void goToMainMenuSection() throws InterruptedException {
        try {
            waits.waitForElementVisibility(By.xpath(getLocatorPropValue("XPATH_MENU_SHOW_BUTTON")));
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].click();", driver.findElement(By.xpath(
                    getLocatorPropValue("XPATH_MENU_SHOW_BUTTON"))));
            sleep(2000);
        } catch (ScriptTimeoutException e) {
            if (driver.findElements(By.xpath(
                    ".//div[@id='displayApplicationMenu' and contains(@style,'display: block')]")).size() == 0) {
                waits.waitForElementVisibility(By.xpath(getLocatorPropValue("XPATH_MENU_SHOW_BUTTON")));
                JavascriptExecutor executor = (JavascriptExecutor) driver;
                executor.executeScript("arguments[0].click();", driver.findElement(By.xpath(
                        getLocatorPropValue("XPATH_MENU_SHOW_BUTTON"))));
                sleep(2000);
            }
        }
    }

    public int getRowNumber(String rowNumber) throws Throwable {
        //ROW_NUMBER is predefined variable to store row number in replacement container
        if (rowNumber.contains("ROW_NUMBER")) {
            String temp = getVariable("ROW_NUMBER");
            if (temp != null) {
                return Integer.parseInt(temp);
            } else {
                throw new NoSuchFieldException("No variable: ROW_NUMBER in replacement container");
            }
        } else {
            return Integer.parseInt(rowNumber);
        }
    }

    public String getOrConvertValue(String variable) throws NoSuchFieldException {
        String trimmed = (variable == null) ? null : variable.trim();
        if (trimmed == null || trimmed.isEmpty()) {
            return trimmed;
        }
        if (replacementContainer.containsKey(trimmed)) {
            String val = replacementContainer.get(trimmed);
            System.out.println("DEBUG getOrConvertValue: Found '" + trimmed + "' in replacementContainer = '" + val + "'");
            return val;
        }
        if (trimmed.endsWith("->")) {
            String key = trimmed.substring(0, trimmed.length() - 2);
            String val = replacementContainer.get(key);
            if (val != null) {
                return val;
            }
            throw new NoSuchFieldException("No variable: " + key + " in replacement container");
        }
        if ("REMEMBERED_RANDOM_VALUE".equalsIgnoreCase(trimmed)) {
            System.out.println("DEBUG getOrConvertValue: Looking for REMEMBERED_RANDOM_VALUE in replacementContainer");
            System.out.println("DEBUG replacementContainer contents: " + replacementContainer);
            String val = replacementContainer.get("REMEMBERED_RANDOM_VALUE");
            if (val != null) {
                System.out.println("DEBUG getOrConvertValue: Found REMEMBERED_RANDOM_VALUE in replacementContainer = '" + val + "'");
                return val;
            }
            val = ScenarioDataContainer.getInstance().getValue("REMEMBERED_RANDOM_VALUE");
            if (val != null) {
                System.out.println("DEBUG getOrConvertValue: Found REMEMBERED_RANDOM_VALUE in ScenarioDataContainer = '" + val + "'");
                return val;
            }
            System.out.println("DEBUG getOrConvertValue: REMEMBERED_RANDOM_VALUE not found anywhere!");
            throw new NoSuchFieldException("No variable: REMEMBERED_RANDOM_VALUE in replacement container");
        }
        System.out.println("DEBUG getOrConvertValue: Returning literal value '" + trimmed + "'");
        return trimmed;
    }

    public String getOrConvertValueNew(String variable) throws NoSuchFieldException {
        String trimmed = (variable == null) ? null : variable.trim();
        if (trimmed == null || trimmed.isEmpty()) {
            return trimmed;
        }
        if (replacementContainer.containsKey(trimmed)) {
            return replacementContainer.get(trimmed);
        }
        if (trimmed.endsWith("->")) {
            String key = trimmed.substring(0, trimmed.length() - 2);
            String val = replacementContainer.get(key);
            if (val != null) {
                return val;
            }
            throw new NoSuchFieldException("No variable: " + key + " in replacement container");
        }
        if ("remembered".equalsIgnoreCase(trimmed)) {
            String val = replacementContainer.get("REMEMBERED");
            if (val != null) {
                return val;
            }
            val = ScenarioDataContainer.getInstance().getValue("REMEMBERED");
            if (val != null) {
                return val;
            }
            throw new NoSuchFieldException("No variable: REMEMBERED in replacement container");
        }
        return trimmed;
    }

    private void clickActionForElement(WebElement element, String menuElementToWaitFor) {
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", element);
        Actions action = new Actions(driver);
        action.moveToElement(element).perform();
        waits.waitForElementToBeClickable(By.linkText(menuElementToWaitFor));
    }

    public void callScreen(String menuOption) {
        List<String> menuPath = new ArrayList<String>(Arrays.asList(menuOption.split("->")));
        logger.info("callScreen called with menuOption: {}", menuOption);
        logger.info("Menu path items: {}", String.join(" -> ", menuPath));

        try {
            String firstItemText = menuPath.get(0).trim();

            String[] xpathStrategies = {
              "//nav//li[.//a[normalize-space()='" + firstItemText + "'] or .//span[normalize-space()='" + firstItemText + "']]",
              "//nav//li[.//a[contains(normalize-space(),'" + firstItemText + "')] or .//span[contains(normalize-space(),'" + firstItemText + "')]]",
              "//nav//li[contains(normalize-space(),'" + firstItemText + "')]"
            };

            String lastElementXpath = null;
            TimeoutException lastException = null;

            for (int strategyIdx = 0; strategyIdx < xpathStrategies.length; strategyIdx++) {
                try {
                    String currentXpath = xpathStrategies[strategyIdx];
                    logger.info("Trying XPath strategy {}: {}", strategyIdx + 1, currentXpath);

                    WebElement testElement = driver.findElement(By.xpath(currentXpath));
                    if (testElement != null) {
                        lastElementXpath = currentXpath;
                        logger.info("Found element using strategy {}", strategyIdx + 1);
                        break;
                    }
                } catch (NoSuchElementException e) {
                    logger.debug("Strategy {} did not find element", strategyIdx + 1);
                    lastException = new TimeoutException("Strategy " + (strategyIdx + 1) + " failed", e);
                }
            }

            if (lastElementXpath == null) {
                logger.error("Could not find first menu item '{}' using any XPath strategy", firstItemText);
                logger.info("Attempting to list all visible nav menu items for diagnostics...");
                try {
                    List<WebElement> allItems = driver.findElements(By.xpath("//nav//li[.//span or .//a]"));
                    logger.info("Found {} potential menu items", allItems.size());
                    for (int idx = 0; idx < Math.min(10, allItems.size()); idx++) {
                        try {
                            WebElement item = allItems.get(idx);
                            String text = item.getText();
                            if (!text.isEmpty()) {
                                logger.info("  Menu item {}: '{}...'", idx + 1, text.substring(0, Math.min(50, text.length())));
                            }
                        } catch (Exception e) {
                            logger.debug("Could not read menu item");
                        }
                    }
                } catch (Exception diagEx) {
                    logger.warn("Diagnostics failed: {}", diagEx.getMessage());
                }
                throw new TimeoutException("Could not locate menu item: " + firstItemText);
            }

            for (int i = 0; i < menuPath.size(); i++) {
                String currentItemText = menuPath.get(i).trim();

                if (i == 0) {
                    logger.info("Step {}/{}: Waiting for first menu item '{}' to be clickable", i + 1, menuPath.size(), currentItemText);

                    try {
                        waits.waitForElementToBeClickable(By.xpath(lastElementXpath), 10);
                        logger.info("Step {}/{}: First menu item is clickable", i + 1, menuPath.size());
                    } catch (TimeoutException e) {
                        logger.warn("Step {}/{}: First menu item not clickable, attempting JavaScript click", i + 1, menuPath.size());
                        WebElement elem = driver.findElement(By.xpath(lastElementXpath));
                        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", elem);
                    }
                } else if (i == menuPath.size() - 1) {
                    logger.info("Step {}/{}: Processing last menu item '{}'", i + 1, menuPath.size(), currentItemText);

                    WebElement parentElement = driver.findElement(By.xpath(lastElementXpath));
                    ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView({block: 'center'});", parentElement);

                    new Actions(driver).moveToElement(parentElement).perform();
                    waits.waitForMilliseconds(500);

                    String[] clickStrategies = {
                      lastElementXpath + "//a[normalize-space()='" + currentItemText + "']",
                      lastElementXpath + "//a[contains(normalize-space(),'" + currentItemText + "')]",
                      lastElementXpath + "//li[.//a[contains(.,'" + currentItemText + "')]]//a",
                      lastElementXpath + "//span[normalize-space()='" + currentItemText + "']",
                      lastElementXpath + "//li[contains(.,'" + currentItemText + "')]"
                    };

                    boolean clicked = false;
                    for (int strategyIdx = 0; strategyIdx < clickStrategies.length; strategyIdx++) {
                        try {
                            String xpath = clickStrategies[strategyIdx];
                            logger.info("Trying click strategy {}: {}", strategyIdx + 1, xpath);
                            waits.waitForElementToBeClickableAndClick(By.xpath(xpath));
                            clicked = true;
                            logger.info("Step {}/{}: Successfully clicked last menu item using strategy {}",
                                       i + 1, menuPath.size(), strategyIdx + 1);
                            break;
                        } catch (Exception e) {
                            logger.debug("Click strategy {} failed: {}", strategyIdx + 1, e.getMessage());
                        }
                    }

                    if (!clicked) {
                        logger.error("Could not click last menu item: {}", currentItemText);
                        throw new TimeoutException("Could not click menu item: " + currentItemText);
                    }
                } else {
                    logger.info("Step {}/{}: Processing intermediate menu item '{}'", i + 1, menuPath.size(), currentItemText);

                    WebElement currentElement = driver.findElement(By.xpath(lastElementXpath));
                    ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView({block: 'center'});", currentElement);

                    new Actions(driver).moveToElement(currentElement).perform();
                    waits.waitForMilliseconds(300);

                    String nextItemText = menuPath.get(i + 1).trim();
                    lastElementXpath += "//li[.//a[contains(normalize-space(),'" + currentItemText + "')] or .//span[contains(normalize-space(),'" + currentItemText + "')]]";

                    logger.info("Step {}/{}: Updated path to: {}", i + 1, menuPath.size(), lastElementXpath);
                }
            }

            logger.info("callScreen completed successfully for: {}", menuOption);
        } catch (Exception e) {
            logger.error("callScreen failed: {}", e.getMessage(), e);
            throw e;
        }
    }

    public Map<String, String> convertListOfMapsIntoMap(List<Map<String, String>> listOfMaps) {
        return listOfMaps
                .stream()
                .collect(Collectors.toMap(listEntry -> listEntry.get("field"), listEntry -> listEntry.get("value")));
    }


    public void hoverActionForElement(WebElement element, String menuElementToWaitFor) {
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", element);
        Actions action = new Actions(driver);
        action.moveToElement(element).perform();
        waits.waitForElementToBeClickable(By.xpath(menuElementToWaitFor));
    }

    public void hoverActionForElement(WebElement element, WebElement menuElementToWaitFor) {
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", element);
        Actions action = new Actions(driver);
        action.moveToElement(element).perform();
        waits.waitForElementToBeClickable(menuElementToWaitFor);
    }

    public String findMessage(String fileName, String messageToFind, String searchType) throws Throwable {
        StringWriter sw = new StringWriter();
        String xpath;
        if (searchType.equalsIgnoreCase("number")) {
            xpath = ".//Message[position()=" + getOrConvertValue(messageToFind) + "]";
        } else if (searchType.equalsIgnoreCase("id")) {
            xpath = ".//Message/Id[contains(text(),'" + getOrConvertValue(messageToFind) + "')]/..";
        } else {
            throw new IllegalArgumentException("searchType=[" + searchType + "] is illegal!");
        }
        String canonicalFileName = "../messages/" + fileName;
        DocumentBuilder dBuilder = DocumentBuilderFactory.newInstance().newDocumentBuilder();
        Document doc = dBuilder.parse(canonicalFileName);
        XPath xPath = XPathFactory.newInstance().newXPath();
        Node node = ((NodeList) xPath.compile(xpath).evaluate(doc, XPathConstants.NODESET)).item(0);
        Transformer t = TransformerFactory.newInstance().newTransformer();
        t.setOutputProperty(OutputKeys.OMIT_XML_DECLARATION, "yes");
        t.transform(new DOMSource(node), new StreamResult(sw));
        if (sw.toString().isEmpty()) {
            throw new NoSuchElementException("Message[" + getOrConvertValue(messageToFind) + "] not found: ");
        }
        if (searchType.equalsIgnoreCase("number")) {
            String id = ((NodeList) xPath.compile(".//Id").evaluate(node,
                    XPathConstants.NODESET)).item(0).getTextContent();
            id = id.replaceAll("(\\r|\\n|\\t)", "").trim();
            putVariable("MESSAGE_ID", id);
        }
        return sw.toString();
    }

    public String getPropertyValue(String propertyName) throws Throwable {
        String result = "";
        InputStream inputStream = null;
        try {
            Properties prop = new Properties();
            String propFileName = "config/generic/mainParameters.properties";
            inputStream = Utils.class.getClassLoader().getResourceAsStream(propFileName);

            if (inputStream != null) {
                prop.load(inputStream);
            } else {
                throw new FileNotFoundException("property file '"
                        + propFileName
                        + "' not found in the path:"
                        + propFileName);
            }
            result = prop.getProperty(propertyName);
        } catch (Exception e) {
            System.out.println("Exception: " + e);
        } finally {
            inputStream.close();
        }
        return result;
    }

    private JmsConnectionFactory prepareJMSCF() throws Throwable {
        String host = getPropertyValue("MQ_HOST_NAME");
        int PORT = Integer.parseInt(getPropertyValue("MQ_PORT"));
        String channel = "SYSTEM.ADMIN.SVRCONN";
        String qmgr = getPropertyValue("MQ_MANAGER_NAME");
        String appUser = getPropertyValue("MQ_USER");
        String appPassword = getPropertyValue("MQ_PASSW");

        JmsFactoryFactory ff = JmsFactoryFactory.getInstance(WMQConstants.WMQ_PROVIDER);
        JmsConnectionFactory cf = ff.createConnectionFactory();

        cf.setStringProperty(WMQConstants.WMQ_HOST_NAME, host);
        cf.setIntProperty(WMQConstants.WMQ_PORT, PORT);
        cf.setStringProperty(WMQConstants.WMQ_CHANNEL, channel);
        cf.setIntProperty(WMQConstants.WMQ_CONNECTION_MODE, WMQConstants.WMQ_CM_CLIENT);
        cf.setStringProperty(WMQConstants.WMQ_QUEUE_MANAGER, qmgr);
        cf.setStringProperty(WMQConstants.WMQ_APPLICATIONNAME, "Simple BEAST(JMS)");
        cf.setBooleanProperty(WMQConstants.USER_AUTHENTICATION_MQCSP, true);
        cf.setStringProperty(WMQConstants.USERID, appUser);
        cf.setStringProperty(WMQConstants.PASSWORD, appPassword);
        return cf;
    }

    public String getMsgFromQueue(String queueName) throws Throwable {
        JMSContext context = prepareJMSCF().createContext();
        Destination destination = context.createQueue("queue:///" + queueName);
        JMSConsumer consumer = context.createConsumer(destination); // auto closable
        return consumer.receiveBody(String.class, 5000); // in ms or 15 seconds
    }

    public void putMsgToQueue(String queueName, String msgText) throws Throwable {
        JMSContext context = prepareJMSCF().createContext();
        Destination destination = context.createQueue("queue:///" + queueName);
        JMSProducer producer = context.createProducer();
        TextMessage message = context.createTextMessage(msgText);
        producer.send(destination, message);
    }

    public void clearAllMsgFromQueue(String queueName) throws Throwable {
        JMSContext context = prepareJMSCF().createContext();
        Destination destination = context.createQueue("queue:///" + queueName);
        JMSConsumer consumer = context.createConsumer(destination); // autoclosable
        String receivedMessage;
        boolean loopAgain = true;
        while (loopAgain) {
            receivedMessage = consumer.receiveBody(String.class, 5000);
            if (receivedMessage == null) {
                loopAgain = false;
            }
        }
    }

    public void passFileUsingChooseFileButton(String inputElementXpath, String fileLocalPath) {
        RemoteWebElement uploadInputElement = (RemoteWebElement) driver.findElement(
                By.xpath(inputElementXpath));
        uploadInputElement.setFileDetector(new LocalFileDetector());
        File file = new File(fileLocalPath);
        String usersConfigFilePath = file.getAbsolutePath();
        uploadInputElement.sendKeys(usersConfigFilePath);
    }

    public static void dropFileInDragAndDropField(File filePath, WebElement dragAndDropField, int offsetX,
                                                  int offsetY) {
        if (!filePath.exists()) {
            throw new WebDriverException("File not found: " + filePath);
        }

        RemoteWebElement target = (RemoteWebElement) dragAndDropField;
        WebDriver driver = target.getWrappedDriver();
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        WebDriverWait wait = new WebDriverWait(driver, 30);

        String jsDropFile =
                "var target = arguments[0],"
                        + " offsetX = arguments[1],"
                        + " offsetY = arguments[2],"
                        + " document = target.ownerDocument || document,"
                        + " window = document.defaultView || window;"
                        + ""
                        + "var input = document.createElement('INPUT');"
                        + "input.type = 'file';"
                        + "input.style.display = 'none';"
                        + "input.onchange = function () {"
                        + " var rect = target.getBoundingClientRect(),"
                        + " x = rect.left + (offsetX || (rect.width >> 1)),"
                        + " y = rect.top + (offsetY || (rect.height >> 1)),"
                        + " dataTransfer = { files: this.files };"
                        + ""
                        + " ['dragenter', 'dragover', 'drop'].forEach(function (name) {"
                        + " var evt = document.createEvent('MouseEvent');"
                        + " evt.initMouseEvent(name, !0, !0, window, 0, 0, 0, x, y, !1, !1, !1, !1, 0, null);"
                        + " evt.dataTransfer = dataTransfer;"
                        + " target.dispatchEvent(evt);"
                        + " });"
                        + ""
                        + " setTimeout(function () { document.body.removeChild(input); }, 25);"
                        + "};"
                        + "document.body.appendChild(input);"
                        + "return input;";

        RemoteWebElement input = (RemoteWebElement) jse.executeScript(jsDropFile, target, offsetX, offsetY);
        input.setFileDetector(new LocalFileDetector());
        input.sendKeys(filePath.getAbsolutePath().replace("\\", "/"));
        wait.until(ExpectedConditions.stalenessOf(input));
    }

    public boolean isElementPresent(By by) {
        return (driver.findElements(by).size() != 0);
    }

    public boolean isElementPresent(WebElement webElement) {
        try {
            webElement.getText();
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void unzip(String source, String destination, String password) {
        try {
            ZipFile zipFile = new ZipFile(source);
            if (zipFile.isEncrypted()) {
                zipFile.setPassword(password);
            }
            zipFile.extractAll(destination);
        } catch (ZipException e) {
            e.printStackTrace();
        }
    }

    public void unzip(String source, String destination) {
        try {
            ZipFile zipFile = new ZipFile(source);
            zipFile.extractAll(destination);
        } catch (ZipException e) {
            e.printStackTrace();
        }
    }

    public boolean isWordInTheFile(String fileWord, Path dir) throws IOException {
        File file = new File(dir.toString());
        fileWord = fileWord.trim();
        Scanner scanner = new Scanner(file);
        while (scanner.hasNext()) {
            String nextWord = scanner.next().trim();
            if (nextWord.equals(fileWord)) {
                return true;
            }
        }
        return false;
    }

    public void deleteOldFiles(Path dir) throws IOException {
        File folder = new File(dir.toString());
        File[] listOfFiles = folder.listFiles();
        if (listOfFiles != null) {
            for (File file : listOfFiles) {
                if (file.isDirectory() && (LocalDate.parse(file.getName()).isBefore(LocalDate.now()))) {
                    System.out.println(file.toString() + " is deleted");
                    FileUtils.deleteDirectory(file);
                }
            }
        }
    }

    public void chooseValueFromSelectDropdown(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    public boolean isValueAvailableOnSelectDropdown(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        try {
            dropdown.selectByVisibleText(value);
            return true;
        } catch (NoSuchElementException ex) {
            return false;
        }
    }

    public void filterResultsByColumnAndValue(String columnName, String filterValue) {
        final long startTime = System.currentTimeMillis();
        logger.info("Starting filterResultsByColumnAndValue for column: '{}', value: '{}'", columnName, filterValue);

        long step1Start = System.currentTimeMillis();
        waitForTableProcessingToFinish();
        long step1Duration = System.currentTimeMillis() - step1Start;
        logger.info("Step 1 - waitForTableProcessingToFinish took: {} ms", step1Duration);

        waits.waitForMilliseconds(250);
        logger.info("Step 2 - Additional 250ms settle wait completed");

        long step3Start = System.currentTimeMillis();
        executeWithRetry(() -> {
            WebElement filterElement = findFilterElement(columnName);
            applyFilterValue(filterElement, filterValue);
        }, 3, 500);
        long step3Duration = System.currentTimeMillis() - step3Start;
        logger.info("Step 3 - executeWithRetry (find + apply filter) took: {} ms", step3Duration);

        long totalDuration = System.currentTimeMillis() - startTime;
        logger.info("Total filterResultsByColumnAndValue duration: {} ms", totalDuration);
    }

    private WebElement findFilterElement(String columnName) {
        final long startTime = System.currentTimeMillis();
        logger.info("Finding filter element for column: '{}'...", columnName);

        // Wait a bit for DOM to stabilize after previous filter
        long stabilizeStart = System.currentTimeMillis();
        waits.waitForMilliseconds(200);
        logger.debug("DOM stabilization wait: {} ms", System.currentTimeMillis() - stabilizeStart);

        // Try to find regular input (excluding combobox inputs)
        String regularInputXpath = "//input[@title='" + columnName + "' and not(ancestor::span[contains(@class,'ui-combobox')])]";
        long attempt1Start = System.currentTimeMillis();
        logger.debug("Searching for regular input with xpath: {}", regularInputXpath);
        WebElement element = findVisibleElementWithRetry(By.xpath(regularInputXpath), 1); // Reduced from 3 to 1
        if (element != null) {
            long duration = System.currentTimeMillis() - startTime;
            logger.info("✓ Found REGULAR INPUT filter for '{}' in {} ms (attempt took {} ms)",
                       columnName, duration, System.currentTimeMillis() - attempt1Start);
            return element;
        }
        logger.debug("✗ Regular input not found (took {} ms), trying combobox...",
                    System.currentTimeMillis() - attempt1Start);

        // Try to find combobox input
        String comboboxXpath = "//span[contains(@class,'ui-combobox')]//input[@title='" + columnName + "']";
        long attempt2Start = System.currentTimeMillis();
        logger.debug("Searching for combobox input with xpath: {}", comboboxXpath);
        element = findVisibleElementWithRetry(By.xpath(comboboxXpath), 1); // Reduced from 3 to 1
        if (element != null) {
            long duration = System.currentTimeMillis() - startTime;
            logger.info("✓ Found COMBOBOX INPUT filter for '{}' in {} ms (attempt took {} ms)",
                       columnName, duration, System.currentTimeMillis() - attempt2Start);
            return element;
        }
        logger.debug("✗ Combobox input not found (took {} ms), trying select dropdown...",
                    System.currentTimeMillis() - attempt2Start);

        // Try to find select dropdown
        String selectXpath = "//select[@title='" + columnName + "']";
        long attempt3Start = System.currentTimeMillis();
        logger.debug("Searching for select dropdown with xpath: {}", selectXpath);
        element = findSelectElementWithRetry(columnName, 1); // Reduced from 3 to 1
        if (element != null) {
            long duration = System.currentTimeMillis() - startTime;
            logger.info("✓ Found SELECT DROPDOWN filter for '{}' in {} ms (attempt took {} ms)",
                       columnName, duration, System.currentTimeMillis() - attempt3Start);
            return element;
        }
        logger.debug("✗ Select dropdown not found (took {} ms)",
                    System.currentTimeMillis() - attempt3Start);

        long duration = System.currentTimeMillis() - startTime;
        logger.error("❌ No filter element found for column '{}' after {} ms. Tried: regular input, combobox, select dropdown.",
                    columnName, duration);
        logger.error("Available filter columns on page may be different. Column name is case-sensitive!");

        // List all available filter inputs for debugging
        try {
            List<WebElement> allInputs = driver.findElements(By.xpath("//input[@title]"));
            List<String> titles = allInputs.stream()
                    .map(el -> el.getAttribute("title"))
                    .filter(t -> t != null && !t.isEmpty())
                    .distinct()
                    .collect(java.util.stream.Collectors.toList());
            logger.error("Available filter input titles: {}", titles);
        } catch (Exception e) {
            logger.debug("Could not list available filters: {}", e.getMessage());
        }

        throw new NoSuchElementException("No filter input/select found for column: " + columnName);
    }

    private WebElement findVisibleElementWithRetry(By locator, int maxRetries) {
        final long startTime = System.currentTimeMillis();
        logger.debug("findVisibleElementWithRetry: Starting search with {} retries, locator: {}", maxRetries, locator);

        for (int i = 0; i < maxRetries; i++) {
            long attemptStart = System.currentTimeMillis();
            logger.debug("Retry attempt {}/{} starting...", i + 1, maxRetries);

            WebElement element = findVisibleElement(locator);
            long attemptDuration = System.currentTimeMillis() - attemptStart;

            if (element != null) {
                long totalDuration = System.currentTimeMillis() - startTime;
                logger.info("Element found on attempt {}/{} (attempt: {}ms, total: {}ms)",
                           i + 1, maxRetries, attemptDuration, totalDuration);
                return element;
            }

            logger.debug("Element not found on attempt {}/{} (took {}ms)", i + 1, maxRetries, attemptDuration);

            if (i < maxRetries - 1) {
                logger.debug("Retrying after 300ms...");
                waits.waitForMilliseconds(300);
            }
        }
        long totalDuration = System.currentTimeMillis() - startTime;
        logger.warn("Element NOT FOUND after {} attempts (total: {}ms), locator: {}", maxRetries, totalDuration, locator);
        return null;
    }

    private WebElement findSelectElementWithRetry(String columnName, int maxRetries) {
        for (int i = 0; i < maxRetries; i++) {
            WebElement element = findSelectElement(columnName);
            if (element != null) {
                return element;
            }
            if (i < maxRetries - 1) {
                logger.debug("Select element not found on attempt {}, retrying after 300ms...", i + 1);
                waits.waitForMilliseconds(300);
            }
        }
        return null;
    }

    private WebElement findVisibleElement(By locator) {
        // Save current implicit wait and set to 0 for fast element detection
        long originalImplicitWait = 0; // We'll store the original value (though Selenium doesn't provide getter)
        try {
            // Set implicit wait to 0 to avoid waiting for non-existent elements
            driver.manage().timeouts().implicitlyWait(0, java.util.concurrent.TimeUnit.MILLISECONDS);

            List<WebElement> elements = driver.findElements(locator);
            return elements.stream()
                    .filter(el -> {
                        try {
                            return el.isDisplayed();
                        } catch (Exception e) {
                            return false;
                        }
                    })
                    .findFirst()
                    .orElse(null);
        } finally {
            // Restore implicit wait to default (5 seconds is common in this codebase)
            // Note: This is a workaround since we can't retrieve the original value
            driver.manage().timeouts().implicitlyWait(5, java.util.concurrent.TimeUnit.SECONDS);
        }
    }

    private WebElement findSelectElement(String columnName) {
        try {
            // Set implicit wait to 0 to avoid waiting for non-existent elements
            driver.manage().timeouts().implicitlyWait(0, java.util.concurrent.TimeUnit.MILLISECONDS);

            List<WebElement> selects = driver.findElements(By.xpath("//select[@title='" + columnName + "']"));
            return selects.stream()
                    .filter(this::isElementAvailable)
                    .findFirst()
                    .orElse(null);
        } finally {
            // Restore implicit wait to default
            driver.manage().timeouts().implicitlyWait(5, java.util.concurrent.TimeUnit.SECONDS);
        }
    }

    private boolean isElementAvailable(WebElement element) {
        try {
            return element.isDisplayed() || element.isEnabled();
        } catch (Exception e) {
            return false;
        }
    }

    private void applyFilterValue(WebElement filterElement, String filterValue) {
        final long startTime = System.currentTimeMillis();
        String elementType = filterElement.getTagName();
        logger.info("Applying filter value '{}' to {} element...", filterValue, elementType);

        long applyStart = System.currentTimeMillis();
        if (filterElement.getTagName().equalsIgnoreCase("select")) {
            handleSelectFilter(filterElement, filterValue);
        } else {
            handleInputFilter(filterElement, filterValue);
        }
        long applyDuration = System.currentTimeMillis() - applyStart;
        logger.info("Filter value applied in {} ms, now waiting for table processing...", applyDuration);

        long step2Start = System.currentTimeMillis();
        waitForTableProcessingToFinish();
        long step2Duration = System.currentTimeMillis() - step2Start;

        long totalDuration = System.currentTimeMillis() - startTime;
        logger.info("Filter applied - processing wait: {} ms, total apply time: {} ms",
                    step2Duration, totalDuration);
    }

    private void handleSelectFilter(WebElement selectElement, String value) {
        try {
            if (selectElement.isDisplayed()) {
                new Select(selectElement).selectByVisibleText(value);
            } else {
                setValueWithJS(selectElement, value);
            }
        } catch (Exception e) {
            setValueWithJS(selectElement, value);
        }
    }

    private void handleInputFilter(WebElement inputElement, String value) {
        final long startTime = System.currentTimeMillis();

        long scrollStart = System.currentTimeMillis();
        scrollToElement(inputElement);
        logger.debug("Scroll to element: {} ms", System.currentTimeMillis() - scrollStart);

        waits.waitForMilliseconds(300);
        logger.debug("Post-scroll wait (300ms): completed");

        long clickStart = System.currentTimeMillis();
        inputElement.click();
        logger.debug("Click element: {} ms", System.currentTimeMillis() - clickStart);

        long clearStart = System.currentTimeMillis();
        inputElement.clear();
        logger.debug("Clear element: {} ms", System.currentTimeMillis() - clearStart);

        String trimmedValue = value == null ? "" : value.trim();

        long setValueStart = System.currentTimeMillis();
        setInputValueWithJS(inputElement, trimmedValue);
        logger.debug("Set value with JS: {} ms", System.currentTimeMillis() - setValueStart);

        long enterStart = System.currentTimeMillis();
        inputElement.sendKeys(Keys.ENTER);
        long enterDuration = System.currentTimeMillis() - enterStart;

        long totalDuration = System.currentTimeMillis() - startTime;
        logger.info("Input filter handling completed in {} ms (sendKeys(ENTER) took {} ms)",
                   totalDuration, enterDuration);
    }

    private void setValueWithJS(WebElement element, String value) {
        ((JavascriptExecutor) driver).executeScript(
                "arguments[0].value = arguments[1]; arguments[0].dispatchEvent(new Event('change', { bubbles: true }));",
                element, value);
    }

    private void setInputValueWithJS(WebElement element, String value) {
        ((JavascriptExecutor) driver).executeScript(
                "arguments[0].value = arguments[1]; "
                        +
                "arguments[0].dispatchEvent(new Event('input', { bubbles: true })); "
                        +
                "arguments[0].dispatchEvent(new Event('change', { bubbles: true }));",
                element, value);
    }

    private void scrollToElement(WebElement element) {
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView({block: 'center'});", element);
    }

    private void executeWithRetry(Runnable action, int maxRetries, long waitBetweenRetries) {
        final long startTime = System.currentTimeMillis();
        int retries = maxRetries;
        int attemptNumber = 0;

        while (retries-- > 0) {
            attemptNumber++;
            long attemptStart = System.currentTimeMillis();

            try {
                logger.debug("Executing retry attempt {}/{}", attemptNumber, maxRetries);
                action.run();
                long attemptDuration = System.currentTimeMillis() - attemptStart;
                long totalDuration = System.currentTimeMillis() - startTime;
                logger.debug("Retry succeeded on attempt {} - attempt took {} ms, total retry time: {} ms",
                            attemptNumber, attemptDuration, totalDuration);
                return;
            } catch (StaleElementReferenceException e) {
                long attemptDuration = System.currentTimeMillis() - attemptStart;
                if (retries == 0) {
                    logger.error("All {} retry attempts failed - last attempt took {} ms", maxRetries, attemptDuration);
                    throw e;
                }
                logger.warn("Retry attempt {} failed with StaleElementReferenceException after {} ms, {} retries remaining",
                           attemptNumber, attemptDuration, retries);
                waits.waitForMilliseconds(waitBetweenRetries);
            }
        }
    }

    public void clearFilterByColumn(String columnName) {
        waitForTableProcessingToFinish();
        WebDriverWait wait = new WebDriverWait(driver, 5);

        WebElement filter = wait.until(
                ExpectedConditions.visibilityOfElementLocated(
                        By.xpath("//input[@title='" + columnName + "']")
                )
        );

        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView(true);", filter);
        filter.click();
        filter.clear();

        ((JavascriptExecutor) driver).executeScript(
                "arguments[0].value = '';"
                        +
                        "arguments[0].dispatchEvent(new Event('input', { bubbles: true }));"
                        +
                        "arguments[0].dispatchEvent(new Event('change', { bubbles: true }));",
                filter
        );

        filter.sendKeys(Keys.ENTER);
        waitForTableProcessingToFinish();
    }

    public void chooseElementFromTokenizedDropdown(WebElement dropdownElement, String value) {
        waits.waitForElementToBeClickableAndClick(dropdownElement);
        String resultChildPath = "//ul[contains(@class,'result')]/li";
        waits.waitForElementToBeClickable(By.xpath(resultChildPath));
        List<WebElement> elementsToChoose = driver
                .findElements(By.xpath(resultChildPath));
        Iterator<WebElement> iterator = elementsToChoose.iterator();
        while (iterator.hasNext()) {
            WebElement webElement = iterator.next();
            if (webElement.getText().equals(value)) {
                webElement.click();
                break;
            }
        }
    }

    public void chooseValueFromAnyDropdown(WebElement dropdownElement, By byElement) {
        waits.waitForElementToBeClickableAndClick(dropdownElement);
        waits.waitForElementToBeClickableAndClick(byElement);
    }

    public void chooseValueFromAnyDropdown(WebElement dropdownElement, WebElement elementToChoose) {
        waits.waitForElementToBeClickableAndClick(dropdownElement);
        waits.waitForElementToBeClickableAndClick(elementToChoose);
    }

    public void clickElementUntilIsPresented(WebElement webElement, WebElement loopStopIndicator) {
        while (isElementPresent(webElement) && !isElementPresent(loopStopIndicator)) {
            waits.waitForElementToBeClickableAndClick(webElement);
            waits.waitForProcessingToFinish(processingTable);
        }
        if (isElementPresent(loopStopIndicator)) {
            throw new RuntimeException("The loop was unexpectedly stopped");
        }
    }

    private List<Integer> splitDate(String date) {
        String[] splitDate = date.split("/");
        List<Integer> list = new ArrayList<>();
        for (String s : splitDate) {
            list.add(Integer.parseInt(s));
        }
        return list;
    }

    public boolean checkDateFormat(String date) {
        List<Integer> list = splitDate(date);
        boolean isDateCorrect;
        try {
            LocalDate.of(list.get(2), list.get(1), list.get(0));
            isDateCorrect = true;
        } catch (Exception dateTimeException) {
            isDateCorrect = false;
        }
        return isDateCorrect;
    }

    public void debuggingHighlightElement(WebElement element) {
        ((JavascriptExecutor) driver).executeScript("arguments[0].set Attribute(arguments[1], arguments[2])",
                element, "style", "border: 2px solid yellow; color: yellow; font-weight: bold;");
    }

    public String getTextWithUniqueTimestamp(String text) {
        Calendar calendar = Calendar.getInstance();
        int dayOfWeek = calendar.get(Calendar.DAY_OF_WEEK);

        if (dayOfWeek == Calendar.SUNDAY) {
            return "Monday";
        } else {
            Timestamp timestamp = new Timestamp(System.currentTimeMillis());
            if (text.equals("")) {
                return timestamp.toString();
            } else {
                return text + " " + timestamp.toString();
            }
        }
    }

    public String getSampleDate() {
        return "30/04/2025, 00:00:00";
    }

    public String getSampleDueDate() {
        return "30/04/2025";
    }



    public WebElement getSectionByName(String sectionName) {
        try {
            String xpath = ".//h3/a[text()='" + sectionName + "']/ancestor::div";
            waits.waitForElementVisibility(By.xpath(xpath));
            return driver.findElement(By.xpath(xpath));
        } catch (NoSuchElementException ex) {
            String xpath = ".//h3/a[contains(text(),'" + sectionName + "')]/ancestor::div";
            waits.waitForElementVisibility(By.xpath(xpath));
            return driver.findElement(By.xpath(xpath));
        }
    }

    public WebElement getPopupSectionByName(String sectionName) {
        if (sectionName.isEmpty()) {
            waits.waitForElementVisibility(By.xpath(getLocatorPropValue("XPATH_POPUPSECTION")));
            return driver.findElement(By.xpath(getLocatorPropValue("XPATH_POPUPSECTION")));
        }
        try {
            String xpath = ".//div[@aria-describedby='screenPopupContainer']//span[text()='"
                    + sectionName + "']/../..//div[@class='sectionContent']/..";
            waits.waitForElementVisibility(By.xpath(xpath));
            return driver.findElement(By.xpath(xpath));
        } catch (NoSuchElementException ex) {
            String xpath = ".//div[@aria-describedby='screenPopupContainer']//span[contains(text(),'"
                    + sectionName + "')]/../..//div[@class='sectionContent']/..";
            waits.waitForElementVisibility(By.xpath(xpath));
            return driver.findElement(By.xpath(xpath));
        }
    }

    public WebElement getSectionById(String sectionId) {
        String xpath = ".//div[@id='" + sectionId + "']/ancestor::div";
        waits.waitForElementVisibility(By.xpath(xpath));
        return driver.findElement(By.xpath(xpath));
    }

    public String getMessagesFileContent(String fileName) throws Throwable {
        String canonicalFileName = "../messages/" + fileName;
        DocumentBuilder dBuilder = DocumentBuilderFactory.newInstance().newDocumentBuilder();
        Document doc = dBuilder.parse(canonicalFileName);

        String messages;
        try {
            StringWriter sw = new StringWriter();
            TransformerFactory tf = TransformerFactory.newInstance();
            Transformer transformer = tf.newTransformer();
            transformer.setOutputProperty(OutputKeys.OMIT_XML_DECLARATION, "yes");
            transformer.setOutputProperty(OutputKeys.METHOD, "xml");
            transformer.setOutputProperty(OutputKeys.INDENT, "yes");
            transformer.setOutputProperty(OutputKeys.ENCODING, "UTF-8");

            transformer.transform(new DOMSource(doc), new StreamResult(sw));
            messages = sw.toString();
        } catch (Exception ex) {
            throw new RuntimeException("Error converting to String", ex);
        }
        return messages;
    }

    public String isAttributePresent(WebElement element, String attribute) {
        String result = "Attribute not found";
        try {
            String value = element.getAttribute(attribute);
            if (value != null) {
                result = attribute;
            }
        } catch (Exception e) {
            //ignore
        }
        return result;
    }

    public String getLocatorPropValue(String locatorName) {
        if (locatorProperties.getProperty(locatorName) != null) {
            return locatorProperties.getProperty(locatorName);
        }
        Assert.fail(String.format("Locator with name %1$s was not found", locatorName));
        return String.format("Locator with name %1$s was not found", locatorName);
    }

    public String getConfiguration(String configParameterName) {
        if (configurationProperties.getProperty(configParameterName) != null) {
            return configurationProperties.getProperty(configParameterName);
        }
        Assert.fail(String.format("Configuration parameter with name %1$s was not found", configParameterName));
        return String.format("Configuration parameter with name %1$s was not found", configParameterName);
    }

    public String getUserPeersBeginning(String user) {
        String peersNameBegining = "";
        switch (user) {
            case "admin":
                peersNameBegining = "";
                break;
            case "test_master_1l_investigator":
                peersNameBegining = "1L Investigator";
                break;
            case "test_master_2l_compliance":
                peersNameBegining = "2L Compliance";
                break;
            default:
                break;
        }
        return peersNameBegining;
    }

    public boolean areMapsEqual(Map<String, String> map1, Map<String, String> map2) {
        if (map1.size() != map2.size()) {
            return false;
        }
        return map1.entrySet().stream()
                .allMatch(entry -> entry.getValue().equals(map2.get(entry.getKey())));
    }

    public String getUserSystemName(String user) {
        switch (user) {
            case "admin":
                user = "System User";
                break;
            case "test_master_1l_investigator":
                user = "1L Investigator - MASTER";
                break;
            case "test_master_2l_compliance":
                user = "2L Compliance - MASTER";
                break;
            default:
                break;
        }
        return user;
    }

    public void fillTextField(WebElement field, String text) {
        if (!text.isEmpty()) {
            field.clear();
            try {
                field.click();
            } catch (WebDriverException e) {
                System.out.println(field + " is not clickable");
            }
            field.sendKeys(text);
        }
    }

    public String addZeroPrefixToGetTargetLength(String initialValue, int targetNumberLength) {
        int numberOfZerosToAdd = 0;
        if (initialValue.length() < targetNumberLength) {
            numberOfZerosToAdd = targetNumberLength - initialValue.length();
        }
        StringBuilder numberBuilder = new StringBuilder(initialValue);
        while (numberOfZerosToAdd > 0) {
            numberBuilder.insert(0, "0");
            numberOfZerosToAdd--;
        }
        return numberBuilder.toString();
    }

    public void waitForTableProcessingToFinish() {
        final long startTime = System.currentTimeMillis();
        String tableProcessing = ".//div[contains(@class, 'dataTables_processing')]";

        try {
            // Quick instant check - is processing indicator visible right now?
            long checkStart = System.currentTimeMillis();
            List<WebElement> elements = driver.findElements(By.xpath(tableProcessing));
            boolean isProcessingVisible = elements.stream().anyMatch(el -> {
                try {
                    return el.isDisplayed();
                } catch (Exception e) {
                    return false;
                }
            });
            long checkDuration = System.currentTimeMillis() - checkStart;

            if (isProcessingVisible) {
                // Processing is VISIBLE - wait for it to disappear
                logger.info("Table processing indicator is visible (checked in {}ms), waiting for it to disappear...", checkDuration);
                waits.waitForElementInvisibility(By.xpath(tableProcessing));
                long totalDuration = System.currentTimeMillis() - startTime;
                logger.info("Table processing finished (total: {} ms)", totalDuration);
            } else {
                // Processing is NOT visible - table might be already loaded OR will start processing soon
                // Wait a SHORT time (200ms) to see if processing starts
                logger.debug("Table processing not visible (checked in {}ms), brief wait to see if it starts...", checkDuration);
                waits.waitForMilliseconds(200);

                // Check again after brief wait
                elements = driver.findElements(By.xpath(tableProcessing));
                boolean appearedNow = elements.stream().anyMatch(el -> {
                    try {
                        return el.isDisplayed();
                    } catch (Exception e) {
                        return false;
                    }
                });

                if (appearedNow) {
                    // Processing started during our brief wait - wait for it to finish
                    logger.info("Table processing started, waiting for it to disappear...");
                    waits.waitForElementInvisibility(By.xpath(tableProcessing));
                    long totalDuration = System.currentTimeMillis() - startTime;
                    logger.info("Table processing finished (total: {} ms)", totalDuration);
                } else {
                    // Still not visible - table is already loaded!
                    long totalDuration = System.currentTimeMillis() - startTime;
                    logger.info("Table already loaded, no processing needed ({} ms)", totalDuration);
                }
            }
        } catch (Exception e) {
            long totalDuration = System.currentTimeMillis() - startTime;
            logger.warn("waitForTableProcessingToFinish error after {} ms: {}", totalDuration, e.getMessage());
        }
    }

    public String replaceNthPhraseOccurrence(String input, String target, int n, String replacement) {
        int index = 0;
        for (int i = 0; i < n; i++) {
            index = input.indexOf(target, index + 1);
            if (index == -1) {
                return input;
            }
        }
        return input.substring(0, index) + replacement + input.substring(index + target.length());
    }

    public String getListAsSingleMultilineValue(List<String> list) {
        StringBuilder content = new StringBuilder();
        for (String singleRow : list) {
            content.append(singleRow);
            if (!content.toString().equals("")) {
                content.append("\n");
            }
        }
        return removeLastSequenceOccurrence(content.toString(), "\n");
    }

    public ArrayList<String> generateNumberList(int start, int end) {
        ArrayList<String> numberList = new ArrayList<>();

        for (int i = start; i <= end; i++) {
            numberList.add(Integer.toString(i));
        }

        return numberList;
    }

    public String removeLastSequenceOccurrence(String str, String sequence) {
        return str.replaceFirst("(?s)(.*)" + sequence, "$1");
    }

    public String getNextAlphabetLetterFromSpecifiedRange(char currentLetter, String regex) throws Exception {
        int nextLetter = -1;
        for (int i = 65; i < 91; i++) {
            if ((int) currentLetter == i) {
                for (int j = i; j < 91; j++) {
                    if (String.valueOf((char) (j + 1)).matches(regex)) {
                        nextLetter = j + 1;
                        i = 91;
                        j = 91;
                    }
                }
            }
        }
        if (nextLetter == -1) {
            throw new Exception("There is no next letter in specified range");
        }
        return String.valueOf((char) nextLetter);
    }

    public void waitFor(String seconds) {
        try {
            waits.waitForSeconds(seconds);
        } catch (InterruptedException e) {
            throw new RuntimeException(e);
        }
    }

    public <K, V> Map.Entry<K, V> getFirstEntry(LinkedHashMap<K, V> linkedHashMap) {
        for (Map.Entry<K, V> entry : linkedHashMap.entrySet()) {
            return entry;
        }
        return null;
    }

    public boolean doesMapContainKeysAndValuesFromAnotherMap(Map<String, String> mapToSearchIn,
                                                             Map<String, String> mapWithValuesToFind) {
        boolean result = true;
        if (mapToSearchIn.size() < mapWithValuesToFind.size()) {
            throw new RuntimeException("mapToSearchIn cannot be smaller than mapWithValuesToFind");
        }
        for (String key : mapWithValuesToFind.keySet()) {
            if (!mapToSearchIn.get(key).equalsIgnoreCase(mapWithValuesToFind.get(key))) {
                result = false;
            }
        }
        return result;
    }

    public boolean compareListsAndShowDifferences(List<String> list1, List<String> list2) {
        boolean result = true;
        if (list1 != null && list2 != null) {
            int listSize1 = list1.size();
            int listSize2 = list2.size();
            int i = 0;
            boolean list1BiggerOrEqual = listSize1 >= listSize2;
            List<String> biggerList = list1BiggerOrEqual ? list1 : list2;
            String biggerListName = list1BiggerOrEqual ? "list1" : "list2";
            List<String> smallerList = list1BiggerOrEqual ? list2 : list1;

            for (String biggerListElement : biggerList) {
                boolean doesSmallerListContain = smallerList.contains(biggerListElement);
                if (!doesSmallerListContain) {
                    result = false;
                    logger.warn("!!!  doListsContainSameElements() -> " + biggerListName
                            + " has the element: '" + biggerListElement
                            + "' BUT the second list does not have it. !!!");
                }
                i++;
            }
            if (!result) {
                logger.warn("doListsContainSameElements() -> Elements of compared lists are not equal");
            }
        } else {
            logger.warn("doListsContainSameElements() -> One of the passed lists has a null value.");
        }
        return result;
    }

    public void clickUsingJavascript(WebElement element) {
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].click();", element);
    }

    public boolean isColumnValuePresent(String columnName, String expectedValue) {
        waitForTableProcessingToFinish();
        WebDriverWait wait = new WebDriverWait(driver, 5);

        // Find the column index for the column header
        List<WebElement> headers = wait.until(
                ExpectedConditions.visibilityOfAllElementsLocatedBy(
                        By.xpath("//table//th")
                )
        );
        int colIndex = -1;
        for (int i = 0; i < headers.size(); i++) {
            if (columnName.equals(headers.get(i).getText().trim())) {
                colIndex = i + 1; // XPath is 1-based
                break;
            }
        }
        if (colIndex == -1) {
            return false; // header not found
        }

        // Locate first data row for that column
        List<WebElement> dataCells = driver.findElements(By.xpath(
                "//table//tr[not(contains(@class,'filter'))][position()>1]/td[" + colIndex + "]"
        ));
        if (dataCells.isEmpty()) {
            dataCells = driver.findElements(By.xpath(
                    "//table//tbody/tr[1]/td[" + colIndex + "]"
            ));
        }
        if (dataCells.isEmpty()) {
            return false;
        }

        String actualValue = dataCells.get(0).getText().trim();
        String trimmedExpectedValue = expectedValue == null ? "" : expectedValue.trim();
        return actualValue.equals(trimmedExpectedValue);
    }

    public WebDriver getDriver() {
        return this.driver;
    }

    public static String generateRandomAlphanumeric(int length) {
        if (length < 1) {
            throw new IllegalArgumentException("length must be > 0");
        }
        StringBuilder sb = new StringBuilder(length);
        for (int i = 0; i < length; i++) {
            int idx = SECURE_RANDOM.nextInt(ALPHANUM.length());
            sb.append(ALPHANUM.charAt(idx));
        }
        return sb.toString();
    }

    public static String xpathLiteral(String value) {
        if (value == null) {
            return "''";
        }
        if (!value.contains("'")) {
            // Safe to wrap in single quotes
            return "'" + value + "'";
        }
        if (!value.contains("\"")) {
            // Safe to wrap in double quotes
            return "\"" + value + "\"";
        }
        // Contains both single and double quotes: split on double quotes and concat pieces
        String[] parts = value.split("\"", -1); // keep trailing empty part if any
        StringBuilder sb = new StringBuilder("concat(");
        for (int i = 0; i < parts.length; i++) {
            if (i > 0) {
                sb.append(", '\"', ");
            }
            sb.append("'").append(parts[i]).append("'");
        }
        sb.append(")");
        return sb.toString();
    }

    public WebElement findDropdownByNameOrId(String listName) {
        List<By> locators = Arrays.asList(
                By.name(listName),
                By.id(listName),
                By.xpath("//select[@name='" + listName + "']")
        );
        for (By locator : locators) {
            try {
                return driver.findElement(locator);
            } catch (java.util.NoSuchElementException ignored) { }
        }
        throw new java.util.NoSuchElementException("Dropdown with name '" + listName + "' not found.");
    }

    public boolean selectDropdownValueByJs(WebElement dropdown, String value) {
        String script = "var sel=arguments[0],val=arguments[1];"
                + "for(var i=0;i<sel.options.length;i++){"
                + " if(sel.options[i].text.trim()===val.trim()){"
                + "  sel.selectedIndex=i;"
                + "  sel.dispatchEvent(new Event('change', {bubbles:true}));"
                + "  return true;"
                + " }"
                + "} return false;";
        return (Boolean) ((JavascriptExecutor) driver).executeScript(script, dropdown, value);
    }

    public static String resolveText(String rawText) {
        if ("REMEMBERED".equals(rawText)) {
            String remembered = ScenarioDataContainer.getInstance().getValue("REMEMBERED");
            return remembered != null ? remembered.trim() : "";
        }
        try {
            String resolved = new Utils().getOrConvertValueNew(rawText);
            return resolved != null ? resolved.trim() : (rawText != null ? rawText.trim() : "");
        } catch (NoSuchFieldException e) {
            return rawText != null ? rawText.trim() : "";
        }
    }

    public static String buildRowXpath(String first, String second) {
        String firstLitLower = xpathLiteral(first.toLowerCase(Locale.ROOT));
        String secondLitLower = xpathLiteral(second.toLowerCase(Locale.ROOT));
        String strictPredicate =
                ".//td[translate(normalize-space(string(.)),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz') = "
                        + firstLitLower + "] and .//td[translate(normalize-space(string(.)),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz') = "
                        + secondLitLower + "]";
        String relaxedPredicate =
                "contains(translate(normalize-space(string(.)),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'), "
                        + firstLitLower + ") and contains(translate(normalize-space(string(.)),'ABCDEFGHIJKLMNOPQRSTUVWXYZ','abcdefghijklmnopqrstuvwxyz'), "
                        + secondLitLower + ")";
        return "//tr[" + strictPredicate + "] | //tr[" + relaxedPredicate + "]";
    }

    public static List<WebElement> findRowsWithBothTexts(WebDriver driver, String first, String second) {
        String rowXpath = buildRowXpath(first, second);
        return driver.findElements(By.xpath(rowXpath));
    }

    public void assertTableContainsMatchingRow(String tableId, List<WebElement> tableRows, List<String> expectedRowValues) {
        List<List<String>> actualTableData = extractTableData(tableRows);
        List<String> normalizedExpectedValues = normalizeRowValues(expectedRowValues);

        String debugInfo = buildDebugInfo(expectedRowValues, actualTableData);

        boolean hasMatchingRow = actualTableData.stream()
                .map(this::normalizeRowValues)
                .anyMatch(actualRow -> isExactRowMatch(actualRow, normalizedExpectedValues));

        String errorMessage = String.format("Table with id '%s' should contain an exact matching row.\n"
                        + "Expected row values: %s\n"
                        + "Expected row must have exactly %d columns with values in the exact order specified.\n"
                        + "Debug information:\n%s",
                        tableId, expectedRowValues, expectedRowValues.size(), debugInfo);
        assertWithMessage(errorMessage)
                .that(hasMatchingRow)
                .isTrue();
    }

    public List<List<String>> extractTableData(List<WebElement> tableRows) {
        return tableRows.stream()
                .map(row -> row.findElements(By.tagName("td")))
                .map(cells -> cells.stream()
                        .map(cell -> cell.getText().trim())
                        .collect(Collectors.toList()))
                .collect(Collectors.toList());
    }

    public List<String> normalizeRowValues(List<String> rowValues) {
        return rowValues.stream()
                .map(value -> value == null ? "" : value)
                .collect(Collectors.toList());
    }

    public boolean isExactRowMatch(List<String> actualRow, List<String> expectedRow) {
        return actualRow.size() == expectedRow.size()
                && actualRow.equals(expectedRow);
    }

    public String buildDebugInfo(List<String> expectedRowValues, List<List<String>> actualTableData) {
        StringBuilder debugInfo = new StringBuilder();
        debugInfo.append(String.format("Looking for row with values: %s\n", expectedRowValues));
        for (int i = 0; i < actualTableData.size(); i++) {
            List<String> actualRow = actualTableData.get(i);
            debugInfo.append(String.format("Table row %d: %s\n", i + 1, actualRow));
        }

        return debugInfo.toString();
    }

    public void ensureFieldElementIsVisible(WebElement fieldElement) {
        // Use TestNG Assert to validate the element is not null
        Assert.assertNotNull(fieldElement, "Field element should not be null");
        if (!fieldElement.isDisplayed()) {
            fieldElement.click();
            Assert.assertTrue(fieldElement.isDisplayed(),
                    "Element should be displayed after clicking");
        }
    }

    public String getFieldElementValue(WebElement fieldElement) {
        Assert.assertNotNull(fieldElement, "Field element should not be null when getting value");
        String value = fieldElement.getAttribute("value");
        return value != null ? value.trim() : null;
    }

    public void validateTreeContainer(String containerLocator) {
        By containerBy = By.xpath(containerLocator);
        assertWithMessage("Container should exist at locator: " + containerLocator)
                .that(isElementPresent(containerBy))
                .isTrue();

        String eTreeXpath = containerLocator + "//div[@class='eTree']";
        assertWithMessage("eTree container should exist in specified container")
                .that(isElementPresent(By.xpath(eTreeXpath)))
                .isTrue();
    }

    public String buildTreeNodeXPath(String containerLocator, String nodeText, int level) {
        switch (level) {
            case 1:
                return containerLocator + "//div[contains(@class,'eTree')]//a[contains(@class,'node') and contains(text(),'" + nodeText + "')]";
            case 2:
                return containerLocator + "//div[contains(@id,'d_')]//a[contains(@class,'node') and contains(text(),'" + nodeText + "')]";
            case 3:
                return containerLocator + "//div[contains(@id,'d')]//a[contains(@class,'node') and contains(text(),'" + nodeText + "')]";
            default:
                throw new IllegalArgumentException("Unsupported tree level: " + level);
        }
    }


    public String buildExpandableNodeXPath(String containerLocator, String nodeText) {
        return containerLocator + "//a[contains(@class,'expandableTreeNode')]//following-sibling::a[contains(text(),'" + nodeText + "')]"
               + " | " + containerLocator + "//a[contains(@class,'expandableTreeNode')]/parent::div//a[contains(text(),'" + nodeText + "')]"
               + " | " + containerLocator + "//a[contains(text(),'" + nodeText + "')]/preceding-sibling::a[contains(@class,'expandableTreeNode')]";
    }

    public void validateTreeNode(String containerLocator, String nodeText, int level, String errorPrefix) {
        String xpath = buildTreeNodeXPath(containerLocator, nodeText, level);
        assertWithMessage(errorPrefix + " node '" + nodeText + "' should exist as level " + level + " node")
                .that(isElementPresent(By.xpath(xpath)))
                .isTrue();
    }

    public void validateExpandableTreeNode(String containerLocator, String nodeText, int level) {
        String xpath = buildExpandableNodeXPath(containerLocator, nodeText);
        assertWithMessage("Level " + level + " node '" + nodeText + "' should have expandable tree functionality")
                .that(isElementPresent(By.xpath(xpath)))
                .isTrue();
    }

    public void validateTreeParentChildRelation(String containerLocator, String parentNode, String childNode, int childLevel) {
        String xpath;
        if (childLevel == 2) {
            xpath = containerLocator + "//a[contains(text(),'" + parentNode + "')]/ancestor::div[1]//following-sibling::div//a[contains(text(),'" + childNode + "')]"
                   + " | " + containerLocator + "//div[.//a[contains(text(),'" + parentNode + "')]]//div[contains(@id,'d_')]//a[contains(text(),'" + childNode + "')]";
        } else {
            xpath = containerLocator + "//div[.//a[contains(text(),'" + parentNode + "')]]//div[contains(@id,'d')]//a[contains(text(),'" + childNode + "')]";
        }

        assertWithMessage("Level " + childLevel + " node '" + childNode + "' should be properly nested under parent node '" + parentNode + "'")
                .that(isElementPresent(By.xpath(xpath)))
                .isTrue();
    }

    public void checkTreeJavaScriptInitialization(String containerLocator) {
        String jsTreeScriptXpath = containerLocator + "//script[contains(text(),'treeSection') or contains(text(),'ETree')]";
        if (isElementPresent(By.xpath(jsTreeScriptXpath))) {
            logger.info("Tree JavaScript initialization detected and verified");
        }
    }

    public void assertFieldElementHasValue(String fieldName, String actualValue, String expectedValue) {
        Assert.assertNotNull(fieldName, "Field name should not be null");
        String normalizedActual = normalizeFieldValue(actualValue);
        String normalizedExpected = normalizeFieldValue(expectedValue);
        String testngMessage = String.format("Field '%s' value should match. Expected: '%s', Actual: '%s'",
                fieldName, expectedValue, actualValue);
        Assert.assertEquals(normalizedActual, normalizedExpected, testngMessage);
        String errorMessage = String.format("Field '%s' value mismatch.\nExpected: '%s'\nActual: '%s'",
                fieldName, expectedValue, actualValue);
        assertWithMessage(errorMessage)
                .that(normalizedActual)
                .isEqualTo(normalizedExpected);
    }

    private String normalizeFieldValue(String value) {
        return (value == null || value.isEmpty()) ? "" : value;
    }


    public void assertFieldElementExists(String fieldName) {
        Assert.assertNotNull(fieldName, "Field name should not be null");
        Assert.assertFalse(fieldName.trim().isEmpty(), "Field name should not be empty");
        By xpath = By.xpath("//*[@name='" + fieldName + "']");
        boolean elementExists = isElementPresent(xpath);
        Assert.assertTrue(elementExists,
                String.format("Element with field name '%s' should be present on the page", fieldName));
        String errorMessage = String.format("Element with field name '%s' should be present", fieldName);
        assertWithMessage(errorMessage)
                .that(elementExists)
                .isTrue();
    }

    public WebElement getFieldElementByName(String fieldName) {
        Assert.assertNotNull(fieldName, "Field name should not be null when finding element");
        Assert.assertFalse(fieldName.trim().isEmpty(), "Field name should not be empty when finding element");
        By xpath = By.xpath("//*[@name='" + fieldName + "']");
        WebElement element = driver.findElement(xpath);
        Assert.assertNotNull(element,
                String.format("Element with field name '%s' should be found and not null", fieldName));
        return element;
    }


    public void assertElementsWithTextsNotPresent(List<String> texts) {
        Assert.assertNotNull(texts, "Text list should not be null");
        Assert.assertFalse(texts.isEmpty(), "Text list should not be empty");
        for (String text : texts) {
            Assert.assertNotNull(text, "Text should not be null");
            By xpath = By.xpath(buildContainsTextXpath(text));
            boolean elementPresent = isElementPresent(xpath);
            Assert.assertFalse(elementPresent,
                    String.format("Element containing text '%s' should not be present", text));
            assertWithMessage("Element containing text '%s' should not be present", text)
                    .that(elementPresent)
                    .isFalse();
        }
    }

    public void assertElementsWithIdsPresent(List<String> ids) {
        Assert.assertNotNull(ids, "ID list should not be null");
        Assert.assertFalse(ids.isEmpty(), "ID list should not be empty");
        for (String id : ids) {
            Assert.assertNotNull(id, "ID should not be null");
            Assert.assertFalse(id.trim().isEmpty(), "ID should not be empty");
            By elementId = By.id(id);
            boolean elementPresent = isElementPresent(elementId);
            Assert.assertTrue(elementPresent,
                    String.format("Element with ID '%s' should be present", id));
            assertWithMessage("Element with ID '%s' should be present", id)
                    .that(elementPresent)
                    .isTrue();
        }
    }

    public void assertEmailPreviewContainsText(String text) {
        Assert.assertNotNull(text, "Text should not be null");
        By xpath = By.xpath("//*[@id=\"WLM_AddEmail_EimIntrow0\"]/td[4]/textarea[contains(text(),'" + text + "')]");
        boolean elementPresent = isElementPresent(xpath);
        Assert.assertTrue(elementPresent,
                String.format("Email preview should contain text '%s'", text));
        assertWithMessage("Email preview should contain text '%s'", text)
                .that(elementPresent)
                .isTrue();
    }

    public List<String> extractFirstColumnDataFromTable() {
        WebElement tableBody = driver.findElement(By.tagName("tbody"));
        Assert.assertNotNull(tableBody, "Table body should be present");
        List<WebElement> rows = tableBody.findElements(By.tagName("tr"));
        List<String> actualDataList = new ArrayList<>();
        for (WebElement row : rows) {
            List<WebElement> cols = row.findElements(By.tagName("td"));
            if (!cols.isEmpty()) {
                WebElement indexNameCol = cols.get(0);
                actualDataList.add(indexNameCol.getText());
            }
        }
        return actualDataList;
    }

    public void assertDataListContainsExpectedItems(List<String> actualDataList, List<String> expectedDataList) {
        Assert.assertNotNull(actualDataList, "Actual data list should not be null");
        Assert.assertNotNull(expectedDataList, "Expected data list should not be null");
        Assert.assertFalse(expectedDataList.isEmpty(), "Expected data list should not be empty");
        for (String expectedData : expectedDataList) {
            Assert.assertNotNull(expectedData, "Expected data item should not be null");
            Assert.assertTrue(actualDataList.contains(expectedData),
                    String.format("Table should contain data item '%s'. Actual data: %s",
                            expectedData, actualDataList));
            assertWithMessage("Table should contain data item '%s'. Actual data: %s",
                    expectedData, actualDataList)
                    .that(actualDataList.contains(expectedData))
                    .isTrue();
        }
    }

    public WebElement assertTableExistsAndGetElement(String tableId) {
        Assert.assertNotNull(tableId, "Table ID should not be null");
        Assert.assertFalse(tableId.trim().isEmpty(), "Table ID should not be empty");
        WebElement table = driver.findElement(By.id(tableId));
        Assert.assertNotNull(table, String.format("Table with ID '%s' should exist", tableId));
        assertWithMessage("Table with id '%s' should exist", tableId)
                .that(table)
                .isNotNull();
        return table;
    }

    public List<WebElement> assertTableHasRowsAndGetThem(WebElement table, String tableId) {
        Assert.assertNotNull(table, "Table element should not be null");
        Assert.assertNotNull(tableId, "Table ID should not be null");
        List<WebElement> tableRows = table.findElements(By.xpath(".//tbody/tr"));
        Assert.assertFalse(tableRows.isEmpty(),
                String.format("Table with ID '%s' should contain at least one row", tableId));
        assertWithMessage("Table with id '%s' should contain at least one row", tableId)
                .that(tableRows)
                .isNotEmpty();

        return tableRows;
    }

    public List<Map.Entry<String, String>> parseFieldValuePairsFromFile(String filePath) {
        List<Map.Entry<String, String>> pairs = new ArrayList<>();
        File file = new File(filePath);

        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                line = line.trim();
                // Skip empty lines and comments
                if (line.isEmpty() || line.startsWith("#")) {
                    continue;
                }
                // Split on the first | character to separate key and value
                String[] parts = line.split("\\|", 2);
                if (parts.length == 2) {
                    String key = parts[0].trim();
                    String value = parts[1].trim();
                    pairs.add(new AbstractMap.SimpleEntry<>(key, value));
                }
            }
        } catch (IOException e) {
            throw new RuntimeException("Failed to read field-value pairs from file: " + filePath, e);
        }

        return pairs;
    }

    public static String normalizeText(String s) {
        return s == null ? "" : s.trim().replaceAll("\\s+", " ");
    }

    public List<Map.Entry<String, String>> extractNormalizedPairsFromTableElement(WebElement table) {
        List<Map.Entry<String, String>> pairs = new ArrayList<>();
        List<WebElement> rows = table.findElements(By.xpath(".//tbody/tr"));
        for (WebElement row : rows) {
            List<WebElement> cells = row.findElements(By.tagName("td"));
            if (cells.size() < 2) {
                continue;
            }
            String key   = normalizeText(cells.get(0).getText());
            String value = normalizeText(cells.get(1).getText());
            if (key.equalsIgnoreCase("Name") && value.equalsIgnoreCase("Value")) {
                continue; // skip header row
            }
            pairs.add(new AbstractMap.SimpleEntry<>(key, value));
        }
        return pairs;
    }

    public List<Map.Entry<String, String>> extractFieldValuePairsFromTable(WebDriver driver, String tableId) {
        List<Map.Entry<String, String>> pairs = new ArrayList<>();
        WebElement table = driver.findElement(By.id(tableId));
        List<WebElement> rows = table.findElements(By.xpath(".//tbody/tr"));

        for (WebElement row : rows) {
            List<WebElement> cells = row.findElements(By.tagName("td"));
            if (cells.size() >= 2) {
                String key = cells.get(0).getText().trim();
                String value = cells.get(1).getText().trim();
                pairs.add(new AbstractMap.SimpleEntry<>(key, value));
            }
        }

        return pairs;
    }

    public Map<Map.Entry<String, String>, Integer> countOccurrences(List<Map.Entry<String, String>> pairs) {
        Map<Map.Entry<String, String>, Integer> counts = new HashMap<>();
        for (Map.Entry<String, String> pair : pairs) {
            counts.put(pair, counts.getOrDefault(pair, 0) + 1);
        }
        return counts;
    }

    public boolean validateExpectedPairsPresent(Map<Map.Entry<String, String>, Integer> expectedCounts,
                                                Map<Map.Entry<String, String>, Integer> actualCounts) {
        for (Map.Entry<Map.Entry<String, String>, Integer> expected : expectedCounts.entrySet()) {
            Map.Entry<String, String> pair = expected.getKey();
            int expectedCount = expected.getValue();
            int actualCount = actualCounts.getOrDefault(pair, 0);

            if (actualCount < expectedCount) {
                return false;
            }
        }
        return true;
    }

    public String buildPairsMismatchReport(Map<Map.Entry<String, String>, Integer> expectedCounts,
                                          Map<Map.Entry<String, String>, Integer> actualCounts) {
        StringBuilder report = new StringBuilder();

        for (Map.Entry<Map.Entry<String, String>, Integer> expected : expectedCounts.entrySet()) {
            Map.Entry<String, String> pair = expected.getKey();
            int expectedCount = expected.getValue();
            int actualCount = actualCounts.getOrDefault(pair, 0);

            if (actualCount < expectedCount) {
                report.append(String.format("\n  - Key='%s', Value='%s': expected %d occurrence(s), found %d",
                        pair.getKey(), pair.getValue(), expectedCount, actualCount));
            }
        }

        return report.toString();
    }

    public static Map<String, String> parseMessageBlocks(String xmlContent) {
        Map<String, String> messageBlocks = new HashMap<>();
        java.util.regex.Pattern messagePattern = java.util.regex.Pattern.compile("<Message>(.*?)</Message>", java.util.regex.Pattern.DOTALL);
        java.util.regex.Matcher messageMatcher = messagePattern.matcher(xmlContent);

        while (messageMatcher.find()) {
            String messageBlock = messageMatcher.group(1);
            java.util.regex.Pattern idPattern = java.util.regex.Pattern.compile("<Id>(.*?)</Id>");
            java.util.regex.Matcher idMatcher = idPattern.matcher(messageBlock);

            if (idMatcher.find()) {
                String messageId = idMatcher.group(1).trim();
                messageBlocks.put(messageId, messageBlock);
            }
        }

        return messageBlocks;
    }

    public static String extractFirstValue(String messageBlock) {
        java.util.regex.Pattern valuePattern = java.util.regex.Pattern.compile("<value><!\\[CDATA\\[(.*?)\\]\\]></value>");
        java.util.regex.Matcher valueMatcher = valuePattern.matcher(messageBlock);

        if (valueMatcher.find()) {
            return valueMatcher.group(1).trim();
        }
        return null;
    }

    public static String extractTransactionId(String messageBlock) {
        java.util.regex.Pattern trxIdPattern = java.util.regex.Pattern.compile(
                "<key><!\\[CDATA\\[trxId\\]]></key>\\s*<value><!\\[CDATA\\[(.*?)\\]]></value>",
                java.util.regex.Pattern.DOTALL
        );
        java.util.regex.Matcher trxIdMatcher = trxIdPattern.matcher(messageBlock);

        if (trxIdMatcher.find()) {
            return trxIdMatcher.group(1).trim();
        }
        return null;
    }

    public static int calculateRetryAttempts(int messageCount) {
        return Math.min(30, Math.max(15, messageCount / 10));
    }


    public List<WebElement> findElementsWithDiagnostics(String xpath, String columnClass, String expectedValue, int maxDebugElements) {
        List<WebElement> elements = driver.findElements(By.xpath(xpath));

        if (elements.isEmpty() && columnClass != null) {
            // Log diagnostic information
            String debugXpath = "//td[contains(@class,'" + columnClass + "')]//textarea";
            List<WebElement> debugElements = driver.findElements(By.xpath(debugXpath));

            if (!debugElements.isEmpty()) {
                logger.info("Found " + debugElements.size()
                        + " textarea elements in the column, but none matched the expected value.");
                logger.info("First few actual values in the column:");
                for (int i = 0; i < Math.min(maxDebugElements, debugElements.size()); i++) {
                    String actualValue = debugElements.get(i).getText();
                    String displayValue = actualValue.length() > 100
                            ? actualValue.substring(0, 100) + "... (length: "
                                    + actualValue.length() + ")"
                            : actualValue;
                    logger.info("  Value " + (i + 1) + ": " + displayValue);
                }
            } else {
                logger.info("No textarea elements found in column with class: " + columnClass);
            }
        }

        return elements;
    }

    public List<WebElement> findElementsWithDiagnostics(String xpath, String columnClass, String expectedValue) {
        return findElementsWithDiagnostics(xpath, columnClass, expectedValue, 3);
    }

    public boolean hasAnyCssClass(WebElement element, String cssClass) {
        String classAttr = element.getAttribute("class");
        if (classAttr != null) {
            for (String cls : classAttr.split("\\s+")) {
                if (cls.equals(cssClass)) {
                    return true;
                }
            }
        }
        List<WebElement> children = element.findElements(By.xpath(".//*[@class]"));
        for (WebElement child : children) {
            String childClass = child.getAttribute("class");
            if (childClass != null) {
                for (String cls : childClass.split("\\s+")) {
                    if (cls.equals(cssClass)) {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    public WebElement getRowByKeyInTable(WebElement table, String keyText, String tableId) {
        String rowXpath = String.format(".//tbody/tr[normalize-space(.//td[1])='%s']", keyText);
        List<WebElement> matchingRows = table.findElements(By.xpath(rowXpath));
        if (matchingRows.isEmpty()) {
            throw new AssertionError(
                    String.format("No row with key '%s' found in table '%s'.", keyText, tableId));
        }
        return matchingRows.get(0);
    }

    public WebElement getValueCellFromRow(WebElement row, String keyText, String tableId) {
        try {
            return row.findElement(By.xpath(".//td[2]"));
        } catch (NoSuchElementException e) {
            throw new AssertionError(
                    String.format("Row with key '%s' in table '%s' does not have a second column.", keyText, tableId));
        }
    }

    public void assertCssClass(WebElement cell, String cssClass, boolean shouldHave,
            String keyText, String tableId) {
        boolean classFound = hasAnyCssClass(cell, cssClass);
        if (shouldHave && !classFound) {
            throw new AssertionError(
                    String.format("Expected value cell for key '%s' in table '%s' to have CSS class '%s', but it does not.",
                            keyText, tableId, cssClass));
        }
        if (!shouldHave && classFound) {
            throw new AssertionError(
                    String.format("Expected value cell for key '%s' in table '%s' NOT to have CSS class '%s', but it does.",
                            keyText, tableId, cssClass));
        }
    }

    public void assertCssClassOnField(String fieldName, String containerId,
            boolean shouldHave, String cssClass) {
        List<WebElement> containerCandidates = driver.findElements(By.id(containerId));
        if (containerCandidates.isEmpty()) {
            containerCandidates = driver.findElements(
                    By.xpath("//*[contains(@id,'" + containerId + "')]"));
        }
        if (containerCandidates.isEmpty()) {
            throw new AssertionError(
                    String.format("Container '%s' not found on the page.", containerId));
        }
        WebElement container = containerCandidates.get(0);

        List<WebElement> spanCandidates = container.findElements(
                By.xpath(".//span[contains(@class,'fieldspan_" + fieldName + "')]"));

        if (!spanCandidates.isEmpty()) {
            assertCssClassOnElement(spanCandidates.get(0), cssClass, shouldHave, fieldName, containerId);
            return;
        }

        List<WebElement> inputCandidates = container.findElements(
                By.xpath(".//input[@name='" + fieldName + "']"));

        if (!inputCandidates.isEmpty()) {
            WebElement input = inputCandidates.get(0);
            WebElement target;
            try {
                target = input.findElement(By.xpath(
                        "./preceding-sibling::span[contains(@class,'pairRight')][1]"));
            } catch (NoSuchElementException ex) {
                try {
                    target = input.findElement(By.xpath("./ancestor::td[1]"));
                } catch (NoSuchElementException ignored) {
                    target = input;
                }
            }
            assertCssClassOnElement(target, cssClass, shouldHave, fieldName, containerId);
            return;
        }

        List<WebElement> rowCandidates = container.findElements(
                By.xpath(".//tbody/tr[normalize-space(.//td[1])='" + fieldName + "']"));

        if (!rowCandidates.isEmpty()) {
            WebElement valueCell = rowCandidates.get(0).findElement(By.xpath(".//td[2]"));
            assertCssClassOnElement(valueCell, cssClass, shouldHave, fieldName, containerId);
            return;
        }

        List<WebElement> highlightedSpans = container.findElements(
                By.xpath(".//span[normalize-space(.)='" + fieldName + "']"));

        if (!highlightedSpans.isEmpty()) {
            boolean anyMatches = highlightedSpans.stream()
                    .anyMatch(s -> hasAnyCssClass(s, cssClass));
            if (shouldHave && !anyMatches) {
                throw new AssertionError(String.format(
                        "Expected CSS class '%s' on text '%s' in container '%s', but it was not found.",
                        cssClass, fieldName, containerId));
            }
            if (!shouldHave && anyMatches) {
                throw new AssertionError(String.format(
                        "Expected CSS class '%s' to be absent on text '%s' in container '%s', but it was present.",
                        cssClass, fieldName, containerId));
            }
            return;
        }

        List<WebElement> pairRightSpans = container.findElements(
                By.xpath(".//span[contains(@class,'pairRight') and contains(.,'" + fieldName + "')]"));

        if (!pairRightSpans.isEmpty()) {
            boolean highlightedFragmentFound = false;
            for (WebElement pairRight : pairRightSpans) {
                List<WebElement> innerSpans = pairRight.findElements(
                        By.xpath(".//span[normalize-space(.)='" + fieldName + "']"));
                for (WebElement inner : innerSpans) {
                    if (hasAnyCssClass(inner, cssClass)) {
                        highlightedFragmentFound = true;
                        break;
                    }
                }
                if (highlightedFragmentFound) {
                    break;
                }
            }
            if (shouldHave && !highlightedFragmentFound) {
                throw new AssertionError(String.format(
                        "Expected CSS class '%s' on text fragment '%s' in container '%s', but it was not found.",
                        cssClass, fieldName, containerId));
            }
            if (!shouldHave && highlightedFragmentFound) {
                throw new AssertionError(String.format(
                        "Expected CSS class '%s' to be absent on text fragment '%s' in container '%s', but it was present.",
                        cssClass, fieldName, containerId));
            }
            return;
        }

        throw new AssertionError(
                String.format("Field '%s' not found in container '%s'. "
                        + "Tried: span[fieldspan_*], input[@name], key-value table row, span[text()], pairRight text fragment.",
                        fieldName, containerId));
    }

    private void assertCssClassOnElement(WebElement element, String cssClass,
            boolean shouldHave, String fieldName, String containerId) {
        boolean classFound = hasAnyCssClass(element, cssClass);
        if (shouldHave && !classFound) {
            throw new AssertionError(String.format(
                    "Expected CSS class '%s' on field '%s' in container '%s', but it was not found.",
                    cssClass, fieldName, containerId));
        }
        if (!shouldHave && classFound) {
            throw new AssertionError(String.format(
                    "Expected CSS class '%s' to be absent on field '%s' in container '%s', but it was present.",
                    cssClass, fieldName, containerId));
        }
    }

    public void assertElementsFound(String xpath, String columnName, String expectedValue, List<WebElement> elements) {
        if (elements.isEmpty()) {
            String valueDisplay = expectedValue.length() > 100
                    ? expectedValue.substring(0, 100) + "... (total length: "
                            + expectedValue.length() + ")"
                    : expectedValue;

            throw new AssertionError(
                    "Element not found in column '" + columnName + "' with expected value. "
                    + "Value: " + valueDisplay + ". "
                    + "XPath used: " + xpath + ". "
                    + "See logs for diagnostic details."
            );
        }
    }

    public int findColumnIndex(WebElement section, String columnName, String sectionName) {
        List<WebElement> headers = section.findElements(By.xpath(".//th"));
        for (int i = 0; i < headers.size(); i++) {
            if (headers.get(i).getText().trim().equalsIgnoreCase(columnName)) {
                return i + 1;
            }
        }
        throw new NoSuchElementException(
                "Column '" + columnName + "' not found in section '" + sectionName + "'");
    }

    public String getCellText(WebElement section, int columnIndex, String rowNumber,
            String sectionName) {
        List<WebElement> rows = section.findElements(
                By.xpath(".//tbody/tr[not(contains(@id,'HeaderRow'))]"));
        int rowIdx = Integer.parseInt(rowNumber) - 1;
        if (rowIdx < 0 || rowIdx >= rows.size()) {
            throw new NoSuchElementException(
                    "Row '" + rowNumber + "' not found in section '" + sectionName + "'");
        }
        return rows.get(rowIdx)
                .findElement(By.xpath("./td[" + columnIndex + "]"))
                .getText().trim();
    }

    public void assertCellValueMatchesExpected(String actualValue, String rawExpected,
            String envServerDate) throws NoSuchFieldException {
        String resolved = getOrConvertValue(rawExpected);
        if (resolved.contains("TODAYS_DATE")) {
            resolved = resolved.replace("TODAYS_DATE", envServerDate);
        }
        if (resolved.contains(".*") || resolved.contains(".+")
                || resolved.contains("\\d") || resolved.contains("[")
                || resolved.contains("(")) {
            org.assertj.core.api.Assertions.assertThat(actualValue).matches(resolved);
        } else {
            org.assertj.core.api.Assertions.assertThat(actualValue).isEqualTo(resolved);
        }
    }
}
