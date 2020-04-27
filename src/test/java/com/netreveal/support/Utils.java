package com.netreveal.support;

import com.frameworkium.core.ui.pages.BasePage;
import com.ibm.msg.client.jms.JmsConnectionFactory;
import com.ibm.msg.client.jms.JmsFactoryFactory;
import com.ibm.msg.client.wmq.WMQConstants;
import net.lingala.zip4j.core.ZipFile;
import net.lingala.zip4j.exception.ZipException;
import org.apache.commons.configuration.PropertiesConfiguration;
import org.apache.commons.io.FileUtils;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.ui.Select;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

import java.io.*;
import java.nio.file.Path;
import java.time.LocalDate;
import java.time.Period;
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


public class Utils extends BasePage<Utils> {

    private Waits waits = new Waits();

    private Hashtable<String, String> replacementContainer = new Hashtable<>();

    public Utils() {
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
        if (variable.endsWith("->")) {
            String temp = getVariable(variable.replace("->", ""));
            if (temp != null) {
                return temp;
            } else {
                throw new NoSuchFieldException("No variable: " + variable.replace("->", "")
                        + " in replacement container");
            }
        } else {
            return variable;
        }
    }

    public void hoverActionForElement(WebElement element, String xpathToWaitFor) {
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", element);
        Actions action = new Actions(driver);
        action.moveToElement(element).perform();
        waits.waitForElementToBeClickable(By.xpath(xpathToWaitFor));
    }

    public void hoverActionForElement(WebElement element, WebElement menuElementToWaitFor) {
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", element);
        Actions action = new Actions(driver);
        action.moveToElement(element).perform();
        waits.waitForElementToBeClickable(menuElementToWaitFor);
    }

    /**
     * This method will work for navigation item with at least 2 levels. Less than that would require modification.
     * @param menuOption
     */

    public void callScreen(String menuOption) {
        List<String> menuPath = new ArrayList<String>(Arrays.asList(menuOption.split("->")));
        String xpathToLast = "//nav//li[contains(.,\'" + menuPath.get(0) + "\')]";
        for (int i = 0; i <= menuPath.size() - 1; i++) {
            if (i == 0) {
                waits.waitForElementToBeClickable(By.xpath(xpathToLast));

            } else if (i == menuPath.size() - 1) { // last menu option must be clicked
                WebElement menuElement = driver.findElement(By.xpath(xpathToLast));
                hoverActionForElement(menuElement, xpathToLast);
                xpathToLast += "//a[contains(.,\'" + menuPath.get(i) + "\')]";

                waits.waitForElementToBeClickable(By.xpath(xpathToLast));
                WebElement lastMenuElement = driver.findElement(By.xpath(xpathToLast));

                ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", lastMenuElement);
                waits.waitForElementToBeClickable(lastMenuElement);
                lastMenuElement.click();
            } else {
                WebElement menuElement = driver.findElement(By.xpath(xpathToLast));
                hoverActionForElement(menuElement, xpathToLast);
                xpathToLast += "//li[contains(.,\'" + menuPath.get(i) + "\')]";
                waits.waitForElementToBeClickable(By.xpath(xpathToLast));
            }
        }
    }

    /**
     * <p>
     * It returns the text of the message from the file. The file can contain the path which is relative to the
     * BROWSER_CONTAINER_DIRECTORY parameter from mainParameters.properties.
     * The browser validate the absolute file path on the server where the test (maven) is running.
     * In our case browser is running as a docker container with maven on the same server. If these are not on the same
     * VM it can't locate the file.
     * As the browser runs as the container, the file must be copied before test to the mapped directory on VM,
     * e.g. /tmp/downloads. Additionally, it sets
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
     * :59:REVOLUTIONARY ORGANIZATION 18 NOVEMBER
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
     * @param messageToFind e.g. messageToFind="1" if searchType="number" or messageToFind="4_ACR#C#0001#003g"
     *                      if searchType="id"
     * @param searchType    e.g. searchType="number" or searchType="id"
     * @return message content
     * @throws Exception exception
     */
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
        String atFilesDir = getPropertyValue("BROWSER_CONTAINER_DIRECTORY");
        String canonicalFileName = new File(atFilesDir + "/" + fileName).getCanonicalPath();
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
            String id = ((NodeList) xPath.compile(".//Id").evaluate(node, XPathConstants.NODESET))
                    .item(0).getTextContent();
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
            String propFileName = new File(System.getProperty("workspace") + "/"
                    + System.getProperty("projectName") + "/properties/mainParameters.properties").getCanonicalPath();

            //inputStream = getClass().getClassLoader().getResourceAsStream(propFileName);
            inputStream = new FileInputStream(propFileName);
            prop.load(inputStream);
            result = prop.getProperty(propertyName);

        } catch (Exception e) {
            System.out.println("Exception: " + e);
        } finally {
            if (inputStream != null) {
                inputStream.close();
            }
        }
        return result;
    }

    private JmsConnectionFactory prepareJMSCF() throws Throwable {

        // Create variables for the connection to MQ
        String HOST = getPropertyValue("MQ_HOST_NAME"); // Host name or IP address
        int PORT = Integer.parseInt(getPropertyValue("MQ_PORT")); // Listener port for your queue manager
        String channel = "SYSTEM.ADMIN.SVRCONN"; // Channel name
        String qmgr = getPropertyValue("MQ_MANAGER_NAME"); // Queue manager name
        String appUser = getPropertyValue("MQ_USER"); // User name that application uses to connect to MQ
        String appPassword = getPropertyValue("MQ_PASSW"); // Password that the application uses

        // Create a connection factory
        JmsFactoryFactory ff = JmsFactoryFactory.getInstance(WMQConstants.WMQ_PROVIDER);
        JmsConnectionFactory cf = ff.createConnectionFactory();

        // Set the properties
        cf.setStringProperty(WMQConstants.WMQ_HOST_NAME, HOST);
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
        JMSConsumer consumer = context.createConsumer(destination); // autoclosable
        return consumer.receiveBody(String.class, 5000);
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

    public void sendKeyByWebElementAndText(WebElement element, String value) {
        waits.waitForElementVisibility(element);
        element.sendKeys(value);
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

    public boolean checkDateFormat(List<String> dates) {
        List<Integer> list;
        boolean isDateCorrect = false;
        for (String element : dates) {
            try {
                list = splitDate(element);
                LocalDate.of(list.get(2), list.get(1), list.get(0));
                isDateCorrect = true;
            } catch (Exception dateTimeException) {
                throw new IllegalArgumentException(dateTimeException);
            }
        }
        return isDateCorrect;
    }

    public Map<String, Integer> sortMapByValue(Map<String, Integer> mapToSort) {
        return mapToSort.entrySet()
                .stream()
                .sorted((Map.Entry.<String, Integer>comparingByValue().reversed()))
                .collect(Collectors.toMap(Map.Entry::getKey, Map.Entry::getValue, (e1, e2) -> e1, LinkedHashMap::new));
    }

    public void debuggingHighlightElement(WebElement element) {
        ((JavascriptExecutor) driver).executeScript("arguments[0].set Attribute(arguments[1], arguments[2])",
                element, "style", "border: 2px solid yellow; color: yellow; font-weight: bold;");
    }

    public int calculateAge(LocalDate birthDate, LocalDate currentDate) {
        if (birthDate != null) {
            return Period.between(birthDate, currentDate).getYears();
        } else {
            return 0;
        }
    }

    public void clickOnLowerLevelWebElementByXpath(String start, String destination) {
        waits.waitForElementToBeClickableAndClick(By.xpath(start));
        waits.waitForElementVisibility(By.xpath(destination));
        new Actions(driver)
                .moveToElement(driver.findElement(By.xpath(start)))
                .pause(3000)
                .moveToElement(driver.findElement(By.xpath(destination)))
                .click(driver.findElement(By.xpath(destination)));
        waits.waitForElementVisibility(By.xpath(destination));
    }

    public boolean isDropdown(WebElement element) {
        try {
            element.findElement(By.xpath(".//option"));
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public String getPathToFileInProjectRoot(String pathFromProjectRootToFile) {
        String filePath = new File("").getAbsolutePath();
        return filePath.concat("/" + pathFromProjectRootToFile);
    }
}