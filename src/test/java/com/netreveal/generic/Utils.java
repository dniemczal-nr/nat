package com.netreveal.generic;

import com.frameworkium.core.ui.pages.BasePage;
import com.ibm.msg.client.jms.JmsConnectionFactory;
import com.ibm.msg.client.jms.JmsFactoryFactory;
import com.ibm.msg.client.wmq.WMQConstants;
import org.openqa.selenium.*;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;
import org.testng.Assert;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

import java.io.*;
import java.util.*;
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
    private Hashtable<String, String> replacementContainer = new Hashtable<>();
    private Properties locatorProperties = new Properties();
    private Properties configurationProperties = new Properties();
    private int failed = 0;
    private int passed = 0;
    private static final Integer DEFAULT_TIME_OUT = 15;

    public Utils() {

        String appVersion = System.getProperty("appVersion");
        String baseLocatorsFile = "config/generic/locators.properties";
        String projectLocatorsFile = "projectLocators.properties";

        String testPropertiesFile = "configuration.properties";
        String projecttestPropertiesFile = "projectConfiguration.properties";

        try {
            InputStream inputStream = getClass().getClassLoader().getResourceAsStream(baseLocatorsFile);
            locatorProperties.load(inputStream);
            System.out.println("LOCATOR PROPERTIES");
            locatorProperties.forEach((x,y) -> System.out.println(x.toString() + y.toString()));
        } catch (Exception e) {
            logger.error("Base locators file was not found.");
        }

        try {
            InputStream inputStream = getClass().getClassLoader().getResourceAsStream(projectLocatorsFile);
            Properties projectDedicatedProperties = new Properties();
            projectDedicatedProperties.load(inputStream);
            locatorProperties.putAll(projectDedicatedProperties);
        } catch (Exception e) {
            logger.info("Project locators file was not found.");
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
        return replacementContainer.get(variable);
    }

    public void putVariable(String variable, String value) {
        if (replacementContainer.contains(variable)) {
            replacementContainer.replace(variable, value);
        } else {
            replacementContainer.put(variable, value);
        }
    }

    public int getRowNumber(String rowNumber) throws Throwable {
        return Integer.parseInt(getOrConvertValue(rowNumber));
    }

    public String getOrConvertValue(String variable) throws Throwable {
        if (variable.matches("\\[(.*?)]")) {
            String temp = getVariable(variable.replaceAll("\\[(.*?)]", "$1"));
            if (temp != null) {
                return temp;
            } else {
                throw new NoSuchFieldException("No variable: " + variable
                        .replaceAll("\\[(.*?)]", "$1") + " in replacement container");
            }
        } else {
            return variable;
        }
    }

    public WebElement waitForElementVisibility(By locator) throws NoSuchElementException {
        try {
            String temp = getVariable("TIME_OUT");
            Integer timeOut = DEFAULT_TIME_OUT;
            if (temp != null) {
                timeOut = Integer.parseInt(temp);
            }
            return new WebDriverWait(driver, timeOut).until(ExpectedConditions.presenceOfElementLocated(locator));
        } catch (Exception e) {
            if (e instanceof NoSuchElementException) {
                // not found
                throw new NoSuchElementException("[BEAST can't locate the element: " + locator.toString()
                        + "]/n " + e.getMessage());
            } else {
                throw e;
            }
        }
    }

    public WebElement waitForElementVisibility(By locator, Integer timeOut) {
        try {
            return new WebDriverWait(driver, timeOut).until(ExpectedConditions.presenceOfElementLocated(locator));
        } catch (Exception e) {
            if (e instanceof NoSuchElementException) {
                // not found
                throw new NoSuchElementException("[BEAST can't locate the element: " + locator.toString() + "]/n "
                        + e.getMessage());
            } else {
                throw e;
            }
        }
    }

    public void goToMainMenuSection() throws InterruptedException {
        try {
            waitForElementVisibility(By.xpath(getLocatorPropValue("XPATH_MENU_SHOW_BUTTON")));
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].click();", driver.findElement(By.xpath(
                    getLocatorPropValue("XPATH_MENU_SHOW_BUTTON"))));
            sleep(2000);
        } catch (ScriptTimeoutException e) {
            if (driver.findElements(By.xpath(
                    ".//div[@id='displayApplicationMenu' and contains(@style,'display: block')]")).size() == 0) {
                waitForElementVisibility(By.xpath(getLocatorPropValue("XPATH_MENU_SHOW_BUTTON")));
                JavascriptExecutor executor = (JavascriptExecutor) driver;
                executor.executeScript("arguments[0].click();", driver.findElement(By.xpath(
                        getLocatorPropValue("XPATH_MENU_SHOW_BUTTON"))));
                sleep(2000);
            }
        }
    }

    private void clickActionForElement(WebElement element) {
        Actions action = new Actions(driver);
        action.moveToElement(element).pause(3000).perform();
    }

    public void callScreen(String menuOption) {
        List<String> menuPath = new ArrayList<>(Arrays.asList(menuOption.split("->")));
        String menuMainLoc = getLocatorPropValue("XPATH_MENU_MAIN");
        String menuItemLoc = getLocatorPropValue("XPATH_MENU_ITEM");

        WebElement menuMainElement = waitForElementVisibility(By.xpath(menuMainLoc));
        String xpath = String.format(menuItemLoc, menuPath.get(0));
        for (int i = 0; i <= menuPath.size() - 1; i++) {
            WebElement menuElement = menuMainElement.findElement(By.xpath(xpath));
            if (i == menuPath.size() - 1) {  // last menu option must be clicked
                menuElement.click();
            } else {
                clickActionForElement(menuElement);
                xpath += String.format(menuItemLoc, menuPath.get(i + 1));
            }
        }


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
            String propFileName = "mainParameters.properties";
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

    public WebElement getSectionByName(String sectionName) {
        try {
            String xpath = ".//h3/a[text()='" + sectionName + "']/ancestor::div";
            waitForElementVisibility(By.xpath(xpath));
            return driver.findElement(By.xpath(xpath));
        } catch (NoSuchElementException ex) {
            String xpath = ".//h3/a[contains(text(),'" + sectionName + "')]/ancestor::div";
            waitForElementVisibility(By.xpath(xpath));
            return driver.findElement(By.xpath(xpath));
        }
    }

    public WebElement getPopupSectionByName(String sectionName) {
        if (sectionName.isEmpty()) {
            waitForElementVisibility(By.xpath(getLocatorPropValue("XPATH_POPUPSECTION")));
            return driver.findElement(By.xpath(getLocatorPropValue("XPATH_POPUPSECTION")));
        }
        try {
            String xpath = ".//div[@aria-describedby='screenPopupContainer']//span[text()='"
                    + sectionName + "']/../..//div[@class='sectionContent']/..";
            waitForElementVisibility(By.xpath(xpath));
            return driver.findElement(By.xpath(xpath));
        } catch (NoSuchElementException ex) {
            String xpath = ".//div[@aria-describedby='screenPopupContainer']//span[contains(text(),'"
                    + sectionName + "')]/../..//div[@class='sectionContent']/..";
            waitForElementVisibility(By.xpath(xpath));
            return driver.findElement(By.xpath(xpath));
        }
    }


    public WebElement getSectionById(String sectionId) {
        String xpath = ".//div[@id='" + sectionId + "']/ancestor::div";
        waitForElementVisibility(By.xpath(xpath));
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
}