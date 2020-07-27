package com.netreveal.generic.support;

import com.frameworkium.core.ui.pages.BasePage;
import com.ibm.msg.client.jms.JmsConnectionFactory;
import com.ibm.msg.client.jms.JmsFactoryFactory;
import com.ibm.msg.client.wmq.WMQConstants;
import org.apache.commons.configuration.PropertiesConfiguration;
import org.openqa.selenium.*;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.ui.ExpectedConditions;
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
import javax.xml.xpath.XPathConstants;
import javax.xml.xpath.XPathFactory;
import java.io.*;
import java.util.*;

import static java.lang.Thread.sleep;


/**
 * <h1>Set of auxiliary functions</h1>
 */
public class Utils extends BasePage<Utils> {

    /**
     * Replacement container definition
     */
    private Hashtable<String, String> replacementContainer = new Hashtable<>();
    private Properties locatorProperties = new Properties();
    private Properties configurationProperties = new Properties();
    private int failed = 0;
    private int passed = 0;
    private static final Integer DEFAULT_TIME_OUT = 15;

    public Utils() {

        String appVersion = System.getProperty("appVersion");
        String baseLocatorsFile = "locators.properties";
        String projectLocatorsFile = "projectLocators.properties";


        String testPropertiesFile = "configuration.properties";
        String projecttestPropertiesFile = "projectConfiguration.properties";


        // Read all locator locator properties
        try {
            InputStream inputStream = getClass().getClassLoader().getResourceAsStream(baseLocatorsFile);
            locatorProperties.load(inputStream);
        } catch (Exception e) {
            logger.error("Base locators file was not found.");
        }

        // Read all project locator properties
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
            }catch (Exception e) {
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

    public void increaseFailed(){
        failed++;
    }

    public void increasePassed() {
        passed++;
    }

    public int getFailed() {
        return failed;
    }

    public int getPassed() {
        return  passed;
    }
    /**
     * It returns value of the variable from the replacement container.
     *
     * @param variable e.g. variable="ALERT_IDENTIFIER"
     * @return value from the replacement container
     */
    public String getVariable(String variable) {
        return replacementContainer.get(variable);
    }

    /**
     * I crates or replace the variable with value in the replacement container
     *
     * @param variable e.g. variable ="ALERT_IDENTIFIER"
     * @param value    e.g. value="CDD201812230004"
     */
    public void putVariable(String variable, String value) {
        if (replacementContainer.contains(variable)) {
            replacementContainer.replace(variable, value);
        } else {
            replacementContainer.put(variable, value);
        }
    }

    /**
     * It returns the row number. if rowNumber="ROW_NUMBER" than it returns value from the replacement container, otherwise the original value (number)
     *
     * @param rowNumber e.g. rowNumber="3" or rowNumber="ROW_NUMBER"
     * @return row number
     * @throws Throwable exception
     */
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

    /**
     * It returns value of variable from the replacement container if it given in curly brackets [], otherwise it returns the original value
     *
     * @param variable e.g. variable="CDD201812230006" or variable="[ALERT_IDENTIFIER]"
     * @return value
     * @throws Throwable exception
     */
    public String getOrConvertValue(String variable) throws Throwable {
        //if variable has format ALERT_ID-> it means this is variable from replacement container
        if (variable.matches("\\[(.*?)]")) {
            String temp = getVariable(variable.replaceAll("\\[(.*?)]", "$1"));
            if (temp != null) {
                return temp;
            } else {
                throw new NoSuchFieldException("No variable: " + variable.replaceAll("\\[(.*?)]", "$1") + " in replacement container");
            }
        } else {
            return variable;
        }
    }

    /**
     * It waits for the WebElement specified by locator until timeout expires. The timeOut can be set by the TIME_OUT replacement container variable if exists otherwise defaultTimeOut is used
     *
     * @param locator By
     * @return WebDriverWait
     */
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
                throw new NoSuchElementException("[BEAST can't locate the element: " + locator.toString() + "]/n " + e.getMessage());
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
                throw new NoSuchElementException("[BEAST can't locate the element: " + locator.toString() + "]/n " + e.getMessage());
            } else {
                throw e;
            }
        }
    }

    /**
     * It opens main menu
     *
     * @throws InterruptedException exception
     */
    public void goToMainMenuSection() throws InterruptedException {
        try {
            waitForElementVisibility(By.xpath(getLocatorPropValue("XPATH_MENU_SHOW_BUTTON")));
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].click();", driver.findElement(By.xpath(getLocatorPropValue("XPATH_MENU_SHOW_BUTTON"))));
            sleep(2000);
        } catch (ScriptTimeoutException e) {
            if (driver.findElements(By.xpath(".//div[@id='displayApplicationMenu' and contains(@style,'display: block')]")).size()==0) {
                waitForElementVisibility(By.xpath(getLocatorPropValue("XPATH_MENU_SHOW_BUTTON")));
                JavascriptExecutor executor = (JavascriptExecutor) driver;
                executor.executeScript("arguments[0].click();", driver.findElement(By.xpath(getLocatorPropValue("XPATH_MENU_SHOW_BUTTON"))));
                sleep(2000);
            }
        }
    }

    /**
     * It opens menu option passed in element except the child item.
     *
     * @param element e.g. element=WebElement, menu option to open
     */
    private void clickActionForElement(WebElement element) {
        Actions action = new Actions(driver);
        action.moveToElement(element).pause(3000).perform();
    }

    /**
         * When the main menu is opened,  it navigates through the menu path and call the screen behind the last option.
         *
         * @param menuOption e.g. menuOpiton="Level_0{@code ->}Level_1{@code ->}Level_2" e.g. menuOpiton="Administration{@code ->}Authentication{@code ->}Users"
         */
        public void callScreen(String menuOption) {
            List<String> menuPath = new ArrayList<>(Arrays.asList(menuOption.split("->")));
            String menuMainLoc = getLocatorPropValue("XPATH_MENU_MAIN");
            String menuItemLoc = getLocatorPropValue("XPATH_MENU_ITEM");

            WebElement menuMainElement = waitForElementVisibility(By.xpath(menuMainLoc));
            String xpath = String.format(menuItemLoc,menuPath.get(0));
            for (int i = 0; i <= menuPath.size() - 1; i++) {
                WebElement menuElement = menuMainElement.findElement(By.xpath(xpath));
                if (i == menuPath.size() - 1) {  // last menu option must be clicked
                    menuElement.click();
                } else {
                    clickActionForElement(menuElement);
                    xpath += String.format(menuItemLoc,menuPath.get(i+1));
                }
            }


}
//BACKUP
//    List<String> menuPath = new ArrayList<>(Arrays.asList(menuOption.split("->")));
//
//        for (int i = 0; i <= menuPath.size() - 1; i++) {
//        waitForElementVisibility(By.linkText(menuPath.get(i)));
//
//        WebElement menuElement = driver.findElement(By.linkText(menuPath.get(i)));
//        if (i == menuPath.size() - 1) {  // last menu option must be clicked
//            menuElement.click();
//        } else {
//            clickActionForElement(menuElement);
//        }
//    }
//}


//    /**
//     * When the main menu is opened,  it navigates through the menu path and call the screen behind the last option.
//     *
//     * @param menuOption e.g. menuOpiton="Level_0{@code ->}Level_1{@code ->}Level_2" e.g. menuOpiton="Administration{@code ->}Authentication{@code ->}Users"
//     */
//    public void doNotCallScreen(String menuOption) {
//        List<String> menuPath = new ArrayList<>(Arrays.asList(menuOption.split("->")));
//
//        for (int i = 0; i <= menuPath.size() - 1; i++) {
//            WebElement menuElement = driver.findElement(By.linkText(menuPath.get(i)));
//            if (driver.findElement(By.linkText(menuPath.get(i))).isSelected()) {
//                if (i == menuPath.size() - 1) {  // last menu option must be clicked
//                    menuElement.click();
//                } else {
//                    clickActionForElement(menuElement);
//                }
//
//            } else {
//                    goToMainMenuSection();
//
//                }}
//            }

//
//         if (e instanceof NoSuchElementException) {
//        // not found
//        throw new NoSuchElementException("[BEAST can't locate the element: " + locator.toString() + "]/n " + e.getMessage());
//    } else {
//        throw e;

    /**
     * <p>
     * It returns the text of the message from the file. The file can contain the path which is relative to the BROWSER_CONTAINER_DIRECTORY parameter from mainParameters.properties.
     * The browser validate the absolute file path on the server where the test (maven) is running.
     * In our case browser is running as a docker container with maven on the same server. If these are not on the same VM it can't locate the file.
     * As the browser runs as the container, the file must be copied before test to the mapped directory on VM, e.g. /tmp/downloads. Additionally, it sets
     * the variable MESSAGE_ID with Id
     * </p>
     * <p>The file must be well-formed XML, e.g. </p>
     * <p>
     * {@code
     * <Messages>
     * <Message>
     * <Id><![CDATA[IBOFE11E2DXX103WBK#0#367E2286FFFFE02E#0]]></Id>
     * <Type><![CDATA[SWIFT]]></Type>
     * <Channel><![CDATA[SWIFT_DK]]></Channel>
     * <Data><![CDATA[{1:F01PTSAIETTAXXX0071016900}{2:I103BOFE11E2XDXXN}{X:{IUN:None}}{4:
     * :20:WBK
     * :23B:1234
     * :32A:111112QQQ4432412412412,
     * :50K:REVOLUTIONARY ORGANIZATION 17 NOVEMBER
     * :59:AL-JABBURI Sadi Tuma Abbas
     * :71A:AAA
     * -}]]>
     * </Data>
     * </Message>
     * <Message>
     * <Id><![CDATA[IBOFE11E2DXX103WBK#0#367E2286FFFFE02E#0]]></Id>
     * <Type><![CDATA[SWIFT]]></Type>
     * <Channel><![CDATA[SWIFT_CN]]></Channel>
     * <Data><![CDATA[{1:F01PTSAIETTAXXX0071016900}{2:I103BOFE11E2XDXXN}{X:{IUN:None}}{4:
     * :20:WBK
     * :23B:1234
     * :32A:111112QQQ4432412412412,
     * :50K:Maciej Mizgajski
     * :59:REVOLUTIONARY ORGANIZATION 17 NOVEMBER
     * :71A:AAA
     * -}]]>
     * </Data>
     * </Message>
     * <Message>
     * .....
     * .....
     * </Message>
     *
     * <Messages>
     * }
     * </p>
     * <p>Depending on the searchType, it returns n-th message in the file or the message having giving Id</p>
     *
     * @param fileName      e.g. fileName="WLM_trx_20181325.txt"
     * @param messageToFind e.g. messageToFind="1" if searchType="number" or messageToFind="4_ACR#C#0001#003g" if searchType="id"
     * @param searchType    e.g. searchType="number" or searchType="id"
     * @return message content
     * @throws Exception exception
     */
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
        String canonicalFileName ="../messages/" + fileName;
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
            String id = ((NodeList) xPath.compile(".//Id").evaluate(node, XPathConstants.NODESET)).item(0).getTextContent();
            // simple normalization
            id = id.replaceAll("(\\r|\\n|\\t)", "").trim();
            // store message id in RC
            //putVariable("MESSAGE_ID_" + getOrConvertValue(messageToFind), id);
            putVariable("MESSAGE_ID", id);
        }
        return sw.toString();
    }

    /**
     * It returns the value of the given parameter stored in the mainParameter.properties file
     *
     * @param propertyName e.g. MQ_HOST
     * @return e.g. value=IEDC1NKMDEVV0630
     * @throws Throwable Throwable
     */
    public String getPropertyValue(String propertyName) throws Throwable {
        String result = "";
        InputStream inputStream = null;
        try {
            Properties prop = new Properties();
            String propFileName = new File(System.getProperty("workspace") + "/" + System.getProperty("projectName") + "/properties/mainParameters.properties").getCanonicalPath();

            //inputStream = getClass().getClassLoader().getResourceAsStream(propFileName);
            inputStream = new FileInputStream(propFileName);
            if (inputStream != null) {
                prop.load(inputStream);
            } else {
                throw new FileNotFoundException("property file '" + propFileName + "' not found in the path:" + propFileName);
            }
            result = prop.getProperty(propertyName);

        } catch (Exception e) {
            System.out.println("Exception: " + e);
        } finally {
            inputStream.close();
        }
        return result;
    }

    /**
     * It create JMS connection factory based on the MQ properties from the mainParameter.properties file
     *
     * @return JmsConnectionFactory
     * @throws Throwable Throwable
     */
    private JmsConnectionFactory prepareJMSCF() throws Throwable {

        // Create variables for the connection to MQ
        String HOST = getPropertyValue("MQ_HOST_NAME"); // Host name or IP address
        int PORT = Integer.parseInt(getPropertyValue("MQ_PORT")); // Listener port for your queue manager
        String CHANNEL = "SYSTEM.ADMIN.SVRCONN"; // Channel name
        String QMGR = getPropertyValue("MQ_MANAGER_NAME"); // Queue manager name
        String APP_USER = getPropertyValue("MQ_USER"); // User name that application uses to connect to MQ
        String APP_PASSWORD = getPropertyValue("MQ_PASSW"); // Password that the application uses to connect to MQ

        // Create a connection factory
        JmsFactoryFactory ff = JmsFactoryFactory.getInstance(WMQConstants.WMQ_PROVIDER);
        JmsConnectionFactory cf = ff.createConnectionFactory();

        // Set the properties
        cf.setStringProperty(WMQConstants.WMQ_HOST_NAME, HOST);
        cf.setIntProperty(WMQConstants.WMQ_PORT, PORT);
        cf.setStringProperty(WMQConstants.WMQ_CHANNEL, CHANNEL);
        cf.setIntProperty(WMQConstants.WMQ_CONNECTION_MODE, WMQConstants.WMQ_CM_CLIENT);
        cf.setStringProperty(WMQConstants.WMQ_QUEUE_MANAGER, QMGR);
        cf.setStringProperty(WMQConstants.WMQ_APPLICATIONNAME, "Simple BEAST(JMS)");
        cf.setBooleanProperty(WMQConstants.USER_AUTHENTICATION_MQCSP, true);
        cf.setStringProperty(WMQConstants.USERID, APP_USER);
        cf.setStringProperty(WMQConstants.PASSWORD, APP_PASSWORD);
        return cf;
    }

    /**
     * It gets a message from the queue and returns it a string
     *
     * @param queueName e.g. queueName="DNB_QA_UI.RESPONSEQUEUEDE"
     * @return String msgText
     * @throws Throwable Throwable
     */
    public String getMsgFromQueue(String queueName) throws Throwable {

        JMSContext context = prepareJMSCF().createContext();
        Destination destination = context.createQueue("queue:///" + queueName);
        JMSConsumer consumer = context.createConsumer(destination); // auto closable
        return consumer.receiveBody(String.class, 5000); // in ms or 15 seconds
    }

    /**
     * It puts a text message to the queue.
     *
     * @param queueName e.g. queueName="DNB_QA_UI.RESPONSEQUEUEDE"
     * @param msgText   e.g. a SWIFT msg
     * @throws JMSException Throwable
     */
    public void putMsgToQueue(String queueName, String msgText) throws Throwable {

        JMSContext context = prepareJMSCF().createContext();
        Destination destination = context.createQueue("queue:///" + queueName);
        JMSProducer producer = context.createProducer();
        TextMessage message = context.createTextMessage(msgText);
        producer.send(destination, message);
    }

    /**
     * It clear all msgs from the given queue
     *
     * @param queueName e.g. queueName="DNB_QA_UI.RESPONSEQUEUEDE"
     * @throws Throwable Throwable
     */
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

    /**
     * It sets the property with name and value into the file in WORKSPACE directory.
     *
     * @param propertyName e.g. propertName="P1_TOTAL"
     * @param propertyValue e.g. propertyValue="6"
     * @param fileName e.g. fileName="test_results.txt"
     * @throws Throwable exception
     */
    public void putPropertyValue(String propertyName, String propertyValue, String fileName) throws Throwable {

        String propFileName = new File(System.getProperty("workspace") + "/" + fileName).getCanonicalPath();
        File propertyFile = new File(propFileName);
        if (!propertyFile.exists()) {
            propertyFile.createNewFile();
        }
        PropertiesConfiguration config = new PropertiesConfiguration(propFileName);
        config.setProperty(propertyName, propertyValue);
        config.save();
    }

    /**
     * It returns WebElements related to the section with given name.
     *
     * @param sectionName e.g. propertName="Matching Alerts"
     * @return section webElement identified by given sectionName variable
     */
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

    /**
     * It returns WebElements related to the popup section with given name.
     *
     * @param sectionName e.g. propertName="Matching Alerts"
     * @return section webElement identified by given sectionName variable
     */
    public WebElement getPopupSectionByName(String sectionName) {
        if (sectionName.isEmpty()) {
            waitForElementVisibility(By.xpath(getLocatorPropValue("XPATH_POPUPSECTION")));
            return driver.findElement(By.xpath(getLocatorPropValue("XPATH_POPUPSECTION")));
        }
        try {
            String xpath = ".//div[@aria-describedby='screenPopupContainer']//span[text()='" + sectionName + "']/../..//div[@class='sectionContent']/..";
            waitForElementVisibility(By.xpath(xpath));
            return driver.findElement(By.xpath(xpath));
        } catch (NoSuchElementException ex) {
            String xpath = ".//div[@aria-describedby='screenPopupContainer']//span[contains(text(),'" + sectionName + "')]/../..//div[@class='sectionContent']/..";
            waitForElementVisibility(By.xpath(xpath));
            return driver.findElement(By.xpath(xpath));
        }
    }

    
    public WebElement getSectionById(String sectionId) {
        String xpath = ".//div[@id='" + sectionId + "']/ancestor::div";
        waitForElementVisibility(By.xpath(xpath));
        return driver.findElement(By.xpath(xpath));
    }

    /**
     * <p>
     * It returns the full text of the all messages from the file. XML declaration will be omitted.
     * </p>
     * <p>The file must be well-formed XML, e.g. </p>
     * <p>
     * {@code
     * <Messages>
     * .....
     * .....
     * <Message>
     * </Message>
     * <Message>
     * .....
     * .....
     * </Message>
     *
     * <Messages>
     * }
     * </p>
     * <p>Depending on the searchType, it returns n-th message in the file or the message having giving Id</p>
     *
     * @param fileName      e.g. fileName="WLM_trx_20181325.txt"
     * @return message content
     * @throws Exception exception
     */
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
            messages=sw.toString();
        } catch (Exception ex) {
            throw new RuntimeException("Error converting to String", ex);
        }

        return messages;
    }

    public String isAttribtuePresent(WebElement element, String attribute) {
        String result = "Attribute not found";
        try {
            String value = element.getAttribute(attribute);
            if (value != null){
                result = attribute;
            }
        } catch (Exception e) {}

        return result;
    }

    public String getLocatorPropValue(String locatorName) {
        if (locatorProperties.getProperty(locatorName) != null) {
            return locatorProperties.getProperty(locatorName);
        }
        Assert.fail(String.format("Locator with name %1$s was not found",locatorName));
        return String.format("Locator with name %1$s was not found",locatorName);
    }

    public String getConfiguration(String configParameterName) {
        if (configurationProperties.getProperty(configParameterName) != null) {
            return configurationProperties.getProperty(configParameterName);
        }
        Assert.fail(String.format("Configuration parameter with name %1$s was not found",configParameterName));
        return String.format("Configuration parameter with name %1$s was not found",configParameterName);
    }
}