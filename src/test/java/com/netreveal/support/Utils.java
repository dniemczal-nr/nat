package com.netreveal.support;

import com.frameworkium.core.ui.pages.BasePage;
import com.ibm.msg.client.jms.JmsConnectionFactory;
import com.ibm.msg.client.jms.JmsFactoryFactory;
import com.ibm.msg.client.wmq.WMQConstants;
import net.lingala.zip4j.core.ZipFile;
import net.lingala.zip4j.exception.ZipException;
import org.apache.commons.configuration.PropertiesConfiguration;
import org.apache.commons.io.FileUtils;
import org.openqa.selenium.*;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.testng.Assert;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

import javax.jms.*;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.transform.OutputKeys;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.dom.DOMSource;
import javax.xml.transform.stream.StreamResult;
import javax.xml.xpath.XPath;
import java.io.*;
import java.nio.file.Path;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.util.*;
import javax.xml.xpath.XPathConstants;
import javax.xml.xpath.XPathFactory;

import static java.lang.Thread.sleep;

@SuppressWarnings("unused")
public class Utils extends BasePage<Utils> {

    private final Waits waits = new Waits();
    private final Hashtable<String, String> replacementContainer = new Hashtable<>();
    private final Properties locatorProperties = new Properties();
    private final Properties configurationProperties = new Properties();
    private int failed = 0;
    private int passed = 0;
    private static final Integer DEFAULT_TIME_OUT = 15;

    public Utils() {
        String appVersion = System.getProperty("appVersion");
        String baseLocatorsFile = "config/generic/locators.properties";
        String projectTestPropertiesFile = "config/generic/projectConfiguration.properties";
        String projecttestPropertiesFile = "projectConfiguration.properties";
        @SuppressWarnings("unused") String testPropertiesFile = "configuration.properties";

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

        // Read core test properties

        // Read core test properties
        // Read all project locator properties
        try {
            InputStream inputStream = getClass().getClassLoader().getResourceAsStream(projecttestPropertiesFile);
            Properties projectDedicatedProperties = new Properties();
            projectDedicatedProperties.load(inputStream);
            configurationProperties.putAll(projectDedicatedProperties);
        } catch (Exception e) {
            logger.info("Project configuration file was not found.");
        }
    }

    public void increaseFailed() {
        failed++;
    }

    public void increasePassed() {
        passed++;
    }

    public int getFailed() {
        return failed;
    }

    public int getPassed() {
        return passed;
    }


    public String getVariable(String variable) {
        //using space in value throws Invalid column name exception
        variable = variable.replaceAll("\\s", "");
        return replacementContainer.get(variable);
    }

    public void putVariable(String variable, String value) {
        if (replacementContainer.contains(variable)) {
            replacementContainer.replace(variable, value);
        } else {
            replacementContainer.put(variable, value);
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
        /* if (rowNumber.contains("ROW_NUMBER")) {
            String temp = getVariable("ROW_NUMBER");
            if (temp != null) {
                return Integer.parseInt(temp);
            } else {
                throw new NoSuchFieldException("No variable: ROW_NUMBER in replacement container");
            }
        } else {*/
        return Integer.parseInt(getOrConvertValue(rowNumber));
        //}
    }

    public String getOrConvertValue(String variable) throws NoSuchFieldException {
        //if variable has format ALERT_ID-> it means this is variable from replacement container
        if (variable.matches("\\[(.*?)]")) {
            String temp = getVariable(variable.replaceAll("\\[(.*?)]", "$1"));
            if (temp != null) {
                return temp;
            } else {
                throw new NoSuchFieldException(
                        "No variable: " + variable.replaceAll("\\[(.*?)]", "$1") + " in replacement container");
            }
        } else {
            return variable;
        }
    }

    /**
     * It waits for the WebElement specified by locator until timeout expires. The timeOut can be set by the TIME_OUT
     * replacement container variable if exists otherwise defaultTimeOut is used
     *
     * @param locator By
     * @return WebDriverWait
     */
    public WebElement waitForElementVisibility(By locator) throws NoSuchElementException {
        try {
            String temp = getVariable("TIME_OUT");
            int timeOut = DEFAULT_TIME_OUT;
            if (temp != null) {
                timeOut = Integer.parseInt(temp);
            }
            return new WebDriverWait(driver, timeOut).until(ExpectedConditions.presenceOfElementLocated(locator));
        } catch (Exception e) {
            if (e instanceof NoSuchElementException) {
                // not found
                throw new NoSuchElementException(
                        "[BEAST can't locate the element: " + locator.toString() + "]/n " + e.getMessage());
            } else {
                throw e;
            }
        }
    }

    /**
     * It waits for the WebElement specified by locator until defined timeout expires
     *
     * @param locator By
     * @param timeOut e.g. timeOut=10 sec
     * @return WebDriverWait
     */
    public WebElement waitForElementVisibility(By locator, Integer timeOut) {
        try {
            return new WebDriverWait(driver, timeOut).until(ExpectedConditions.presenceOfElementLocated(locator));
        } catch (Exception e) {
            if (e instanceof NoSuchElementException) {
                // not found
                throw new NoSuchElementException(
                        "[BEAST can't locate the element: " + locator.toString() + "]/n " + e.getMessage());
            } else {
                throw e;
            }
        }
    }

    private void clickActionForElement(WebElement element, String menuElementToWaitFor) {
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", element);
        Actions action = new Actions(driver);
        action.moveToElement(element).perform();
        waits.waitForElementToBeClickable(By.linkText(menuElementToWaitFor));
    }

    public void callScreen(String menuOption) {
        List<String> menuPath = new ArrayList<>(Arrays.asList(menuOption.split("->")));
        if (menuPath.size() == 1) {
            WebElement menuElement = driver.findElement(By.linkText(menuPath.get(0)));
            ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", menuElement);
            waits.waitForElementToBeClickable(menuElement);
            menuElement.click();
        } else {
            for (int i = 0; i <= menuPath.size() - 1; i++) {
                if (i == 0) {
                    waits.waitForElementToBeClickable(By.linkText(menuPath.get(i)));
                    WebElement menuElement = driver.findElement(By.linkText(menuPath.get(i)));
                    clickActionForElement(menuElement, menuPath.get(i + 1));
                } else {
                    By submenuItem = (By.xpath("//li[a[text()=\"" + menuPath.get(i - 1) + "\"]]"
                            + "//li[a[text()=\"" + menuPath.get(i) + "\"]]/a"));
                    waits.waitForElementToBeClickable(submenuItem);
                    WebElement menuElement = driver.findElement(submenuItem);
                    if (i == menuPath.size() - 1) {  // last menu option must be clicked
                        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", menuElement);
                        waits.waitForElementToBeClickable(menuElement);
                        menuElement.click();
                    } else {
                        clickActionForElement(menuElement, menuPath.get(i + 1));
                    }
                }
            }
        }
    }

    public void logoutFromApplication() {
        waits.waitForElementToBeClickableAndClick(By.linkText("Logout"));
    }

    public void goToHomepage() {
        waits.waitForElementToBeClickableAndClick(By.linkText("Home Page"));
    }

    /**
     * When the main menu is opened, it checks if menu option is visible.
     *
     * @param menuOption e.g. menuOpiton="Level_0{@code ->}Level_1{@code ->}Level_2" e.g.
     * menuOpiton="Administration{@code ->}Authentication{@code ->}Users"
     */
    public boolean isScreenVisible(String menuOption) {
        List<String> menuPath = new ArrayList<>(Arrays.asList(menuOption.split("->")));
        if (menuPath.size() == 1) {
            if (driver.findElements(By.linkText(menuPath.get(0))).size() == 0) {
                return false;
            }
            WebElement menuElement = driver.findElement(By.linkText(menuPath.get(0)));
            ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", menuElement);
            waits.waitForElementToBeClickable(menuElement);
            Actions action = new Actions(driver);
            action.sendKeys(Keys.ESCAPE).pause(2000).perform();
            return true;
        } else {
            for (int i = 0; i <= menuPath.size() - 1; i++) {
                if (i == 0) {
                    if (driver.findElements(By.linkText(menuPath.get(i))).size() == 0) {
                        return false;
                    }
                    waits.waitForElementToBeClickable(By.linkText(menuPath.get(i)));
                    WebElement menuElement = driver.findElement(By.linkText(menuPath.get(i)));
                    clickActionForElement(menuElement, menuPath.get(i + 1));
                } else {
                    By submenuItem = (By.xpath("//li[a[contains(text(),\"" + menuPath.get(i - 1) + "\")]]"
                            + "//li[a[contains(text(),\"" + menuPath.get(i) + "\")]]/a"));
                    waits.waitForElementToBeClickable(submenuItem);
                    WebElement menuElement = driver.findElement(submenuItem);
                    if (i == menuPath.size() - 1) {  // last menu option must be clicked
                        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", menuElement);
                        waits.waitForElementToBeClickable(menuElement);
                        Actions action = new Actions(driver);
                        action.sendKeys(Keys.ESCAPE).pause(2000).perform();
                        return true;
                    } else {
                        clickActionForElement(menuElement, menuPath.get(i + 1));
                    }
                }
            }
        }
        return false;
    }

    /**
     * When the main menu is opened, it checks if menu option is visible.
     *
     * @param menuOption e.g. menuOpiton="Level_0{@code ->}Level_1{@code ->}Level_2" e.g.
     * menuOpiton="Administration{@code ->}Authentication{@code ->}Users"
     */
    public boolean isScreenNotVisible(String menuOption) {
        List<String> menuPath = new ArrayList<>(Arrays.asList(menuOption.split("->")));
        if (menuPath.size() == 1) {
            if (driver.findElements(By.linkText(menuPath.get(0))).size() == 0) {
                return false;
            }
            WebElement menuElement = driver.findElement(By.linkText(menuPath.get(0)));
            ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", menuElement);
            Actions action = new Actions(driver);
            action.sendKeys(Keys.ESCAPE).pause(2000).perform();
            return true;
        } else {
            for (int i = 0; i <= menuPath.size() - 1; i++) {
                if (i == 0) {
                    if (driver.findElements(By.linkText(menuPath.get(i))).size() == 0) {
                        return false;
                    }
                    waits.waitForElementToBeClickable(By.linkText(menuPath.get(i)));
                    WebElement menuElement = driver.findElement(By.linkText(menuPath.get(i)));
                    clickActionForElement(menuElement, menuPath.get(i + 1));
                } else {
                    By submenuItem = (By.xpath("//li[a[contains(text(),\"" + menuPath.get(i - 1) + "\")]]"
                            + "//li[a[contains(text(),\"" + menuPath.get(i) + "\")]]/a"));
                    waits.waitForElementToBeClickable(submenuItem);
                    WebElement menuElement = driver.findElement(submenuItem);
                    if (i == menuPath.size() - 1) {  // last menu option must be clicked
                        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", menuElement);
                        waits.waitForElementToBeClickable(menuElement);
                        Actions action = new Actions(driver);
                        action.sendKeys(Keys.ESCAPE).pause(2000).perform();
                        return true;
                    } else {
                        return false;
                    }
                }
            }
        }
        return false;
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
            // we search for message number
            xpath = ".//Message[position()=" + getOrConvertValue(messageToFind) + "]";
        } else if (searchType.equalsIgnoreCase("id")) {
            // we search for message number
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
            String id = ((NodeList) xPath.compile(".//Id").evaluate(node, XPathConstants.NODESET)).item(0)
                    .getTextContent();
            // simple normalization
            id = id.replaceAll("([\\r\\n\\t])", "").trim();
            // store message id in RC
            //putVariable("MESSAGE_ID_" + getOrConvertValue(messageToFind), id);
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
                throw new FileNotFoundException(
                        "property file '" + propFileName + "' not found in the path:" + propFileName);
            }
            result = prop.getProperty(propertyName);
        } catch (Exception e) {
            System.out.println("Exception: " + e);
        } finally {
            assert inputStream != null;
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

    public boolean isElementPresent(By by) {
        return !driver.findElements(by).isEmpty();
    }

    public boolean isElementPresent(WebElement webElement) {
        try {
            webElement.getText();
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    /**
     * It sets the property with name and value into the file in WORKSPACE directory.
     *
     * @param propertyName e.g. propertName="P1_TOTAL"
     * @param propertyValue e.g. propertyValue="6"
     * @param fileName e.g. fileName="test_results.txt"
     * @throws Throwable exception
     */
    @SuppressWarnings("ResultOfMethodCallIgnored")
    public void putPropertyValue(String propertyName, String propertyValue, String fileName) throws Throwable {

        String propFileName = new File(System.getProperty("workspace") + "/" + fileName).getCanonicalPath();
        File propertyFile = new File(propFileName);
        if (!propertyFile.exists()) {
            propertyFile.createNewFile();
        }
        PropertiesConfiguration config = new org.apache.commons.configuration.PropertiesConfiguration(propFileName);
        config.setProperty(propertyName, propertyValue);
        config.save();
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

    public void selectElementByVisibleText(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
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
        ((JavascriptExecutor) driver)
                .executeScript("arguments[0].set Attribute(arguments[1], arguments[2])", element, "style",
                        "border: 2px solid yellow; color: yellow; font-weight: bold;");
    }

    public String getTextWithUniqueTimestamp(String text) {
        Timestamp timestamp = new Timestamp(System.currentTimeMillis());
        if (text.equals("")) {
            return timestamp.toString();
        } else {
            return text + " " + timestamp.toString();
        }
    }

    public String getSampleDate() {
        return "30/04/2025 00:00:00";
    }


    // GENERIC //
    public WebElement getSectionByName(String sectionName) {
        try {
            String xpath = ".//h3/a[text()='" + sectionName + "']/ancestor::div";
            //            waits.waitForElementVisibility(By.xpath(xpath));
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
            String xpath = ".//div[@aria-describedby='screenPopupContainer']//span[text()='" + sectionName
                    + "']/../..//div[@class='sectionContent']/..";
            waits.waitForElementVisibility(By.xpath(xpath));
            return driver.findElement(By.xpath(xpath));
        } catch (NoSuchElementException ex) {
            String xpath = ".//div[@aria-describedby='screenPopupContainer']//span[contains(text(),'" + sectionName
                    + "')]/../..//div[@class='sectionContent']/..";
            waits.waitForElementVisibility(By.xpath(xpath));
            return driver.findElement(By.xpath(xpath));
        }
    }

    public WebElement getSectionById(String sectionId) {
        String xpath = ".//div[@id='" + sectionId + "'] | .//table[@id='" + sectionId + "']";
        waits.waitForElementVisibility(By.xpath(xpath));
        return driver.findElement(By.xpath(xpath));
    }

    public WebElement getFormName(String formName) {
        String xpath = ".//form[@name='" + formName + "']";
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

    public String isAttribtuePresent(WebElement element, String attribute) {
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

    public void openPlusMinusIcon() {
        waits.waitForElementToBeClickableAndClick(By.xpath("//span[text()='+/- Columns']"));
    }

    public void openLoadView() {
        waits.waitForElementToBeClickableAndClick(By.xpath("//span[text()='Load View']"));
    }
}