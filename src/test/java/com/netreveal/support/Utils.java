package com.netreveal.support;

import com.frameworkium.core.ui.pages.BasePage;
import com.google.common.collect.MapDifference;
import com.google.common.collect.Maps;
import com.ibm.msg.client.jms.JmsConnectionFactory;
import com.ibm.msg.client.jms.JmsFactoryFactory;
import com.ibm.msg.client.wmq.WMQConstants;
import com.util.Config;
import net.lingala.zip4j.core.ZipFile;
import net.lingala.zip4j.exception.ZipException;
import net.schmizz.sshj.SSHClient;
import net.schmizz.sshj.connection.channel.direct.Session;
import net.schmizz.sshj.transport.verification.PromiscuousVerifier;
import net.schmizz.sshj.userauth.keyprovider.KeyProvider;
import net.schmizz.sshj.xfer.FileSystemFile;
import org.apache.commons.configuration.PropertiesConfiguration;
import org.apache.commons.io.FileUtils;
import org.openqa.selenium.*;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.ui.Select;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

import java.io.*;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.NoSuchElementException;
import java.util.function.Predicate;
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

import static com.util.Config.getNordeaQaUsername;
import static java.lang.Thread.sleep;

public class Utils extends BasePage<Utils> {

    private Properties locatorProperties = new Properties();
    private Hashtable<String, String> replacementContainer = new Hashtable<>();
    private Waits waits = new Waits();

    public static String prepareListToSqlInStatement(List<String> list) {
        return String.format("('%s')", String.join("','", list));
    }

    public List<Map<String, String>> getMapsFromTable(WebElement table, WebElement tableHead) {
        List<Map<String, String>> rows = new LinkedList<>();
        List<String> columnNames = getColumnNamesFromTable(tableHead);
        for (WebElement tableRow : table.findElements(By.tagName("tr"))) {
            HashMap<String, String> row = getRow(columnNames, tableRow);
            if (!row.isEmpty()) {
                rows.add(row);
            }
        }
        return rows;
    }

    public List<String> getColumnNamesFromTable(WebElement table) {
        return table.findElements(By.tagName("th")).stream().map(head -> {
            if (head.getText().isEmpty()) {
                return head.getAttribute("class").trim();
            } else {
                return head.getText().trim();
            }
        }).collect(Collectors.toList());
    }

    private HashMap<String, String> getRow(List<String> columnNames, WebElement tableRow) {
        int columnIndex = 0;
        HashMap<String, String> row = new HashMap<>();
        try {
            for (WebElement tableCell : tableRow.findElements(By.tagName("td"))) {
                row.put(columnNames.get(columnIndex), tableCell.getText().trim());
                columnIndex += 1;
            }
        } catch (IndexOutOfBoundsException ex) {
            throw new IndexOutOfBoundsException("Table on screen is malformed");
        }
        return row;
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

    public void goToMainMenuSection() throws InterruptedException {
        waits.waitForElementVisibility(By.xpath(".//button[@id='dd-trigger']"));
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].click();", driver.findElement(By.xpath(".//button[@id='dd-trigger']")));
        sleep(2000);
    }

    private void clickActionForElement(WebElement element, String menuElementToWaitFor) {
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", element);
        Actions action = new Actions(driver);
        action.moveToElement(element).perform();
        waits.waitForElementToBeClickable(By.linkText(menuElementToWaitFor));
    }

    private void clickActionForElement(WebElement element, String menuElementToWaitFor, int timeout) {
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", element);
        Actions action = new Actions(driver);
        action.moveToElement(element).perform();
        waits.waitForElementToBeClickable(By.linkText(menuElementToWaitFor), timeout);
    }

    /**
     * Opens application menu by provided path in format: menu item->sub menu item->sub menu item
     */
    public void callScreen(String menuOption) {
        List<String> menuPath = new ArrayList<>(Arrays.asList(menuOption.split("->")));
        for (int i = 0; i <= menuPath.size() - 1; i++) {
            if (i == 0) {
                waits.waitForElementToBeClickableAndClick(By.xpath(
                        "//li[Span[contains(text(),'" + menuPath.get(i) + "')]]"));
            } else {
                By submenuItem = (By.xpath("//li[*[contains(text(),'" + menuPath.get(i - 1) + "')]]"
                        + "/div/ul/li[*[contains(text(),'" + menuPath.get(i) + "')]]/*[1]"));
                waits.waitForElementToBeClickable(submenuItem);
                WebElement menuElement = driver.findElement(submenuItem);
                if (i == menuPath.size() - 1) { // last menu option must be clicked
                    ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", menuElement);
                    waits.waitForElementToBeClickableAndClick(menuElement);
                } else {
                    clickActionForElement(menuElement, menuPath.get(i + 1));
                }
            }
        }
    }

    public void callScreen(String menuOption, int timeout) {
        List<String> menuPath = new ArrayList<>(Arrays.asList(menuOption.split("->")));
        for (int i = 0; i <= menuPath.size() - 1; i++) {
            if (i == 0) {
                waits.waitForElementToBeClickableAndClick(By.linkText(menuPath.get(i)), timeout);
            } else {
                By submenuItem = (By.xpath("//li[a[contains(text(),\"" + menuPath.get(i - 1) + "\")]]"
                        + "/ul/li[a[contains(text(),\"" + menuPath.get(i) + "\")]]/a"));
                waits.waitForElementToBeClickable(submenuItem, timeout);
                WebElement menuElement = driver.findElement(submenuItem);
                if (i == menuPath.size() - 1) { // last menu option must be clicked
                    ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", menuElement);
                    waits.waitForElementToBeClickable(menuElement, timeout);
                    menuElement.click();
                } else {
                    clickActionForElement(menuElement, menuPath.get(i + 1), timeout);
                }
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
        // Create a connection factory
        JmsFactoryFactory ff = JmsFactoryFactory.getInstance(WMQConstants.WMQ_PROVIDER);
        JmsConnectionFactory cf = ff.createConnectionFactory();
        // Set the properties
        cf.setStringProperty(WMQConstants.WMQ_HOST_NAME, Config.getMqHostname());
        cf.setIntProperty(WMQConstants.WMQ_PORT, Config.getMqPort());
        cf.setStringProperty(WMQConstants.WMQ_CHANNEL, Config.getMqChannel());
        cf.setIntProperty(WMQConstants.WMQ_CONNECTION_MODE, WMQConstants.WMQ_CM_CLIENT);
        cf.setStringProperty(WMQConstants.WMQ_QUEUE_MANAGER, Config.getMqManager());
        cf.setStringProperty(WMQConstants.WMQ_APPLICATIONNAME, "Simple BEAST(JMS)");
        cf.setBooleanProperty(WMQConstants.USER_AUTHENTICATION_MQCSP, true);
        cf.setStringProperty(WMQConstants.USERID, Config.getMqUsername());
        cf.setStringProperty(WMQConstants.PASSWORD, Config.getMqPassword());
        return cf;
    }

    public String getMsgFromQueue(String queueName) throws Throwable {
        JMSContext context = prepareJMSCF().createContext();
        Destination destination = context.createQueue("queue:///" + queueName);
        JMSConsumer consumer = context.createConsumer(destination); // autoclosable
        return consumer.receiveBody(String.class, 50000);
    }

    public String getMsgFromQueue(String queueName, String messageId) throws Throwable {
        JMSContext context = prepareJMSCF().createContext();
        QueueBrowser qb = context.createBrowser(context.createQueue("queue:///" + queueName));
        Enumeration e = qb.getEnumeration();
        String msgContent = "";
        while (e.hasMoreElements()) {
            TextMessage message = (TextMessage) e.nextElement();
            if (message.getText().contains(messageId)) {
                msgContent = message.getText();
                System.out.println(msgContent);
                break;
            }
        }
        return msgContent;
    }

    public void putMsgToQueue(String queueName, String msgText) throws Throwable {
        JMSContext context = prepareJMSCF().createContext();
        Destination destination = context.createQueue("queue:///" + queueName);
        JMSProducer producer = context.createProducer();
        TextMessage message = context.createTextMessage(msgText);
        producer.send(destination, message);
    }

    public void putMsgsInQueue(String queueName, List<MqMessage> msgs) throws Throwable {
        JMSContext context = prepareJMSCF().createContext();
        Destination destination = context.createQueue("queue:///" + queueName);
        JMSProducer producer = context.createProducer();
        for (MqMessage msg : msgs) {
            TextMessage message = context.createTextMessage(msg.getBody());
            producer.send(destination, message);
            Thread.sleep(800);
        }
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
        try {
            driver.findElement(by);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isElementPresent(WebElement webElement) {
        try {
            webElement.getText();
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isButtonPresentInSection(String buttonCaption, String sectionCaption) {
        WebElement section = driver.findElement(By.xpath("//a[text()=\"" + sectionCaption + "\"]//ancestor::div"));
        waits.waitForElementVisibility(section);
        String buttonXpath = ".//span[text()='" + buttonCaption + "'] | //a[text()='" + buttonCaption + "']";
        try {
            section.findElement(By.xpath(buttonXpath)).getText();
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isTabVisible(String tabName) {
        return isElementPresent(new By.ByLinkText(tabName));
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

    /**
     * @param fileToDownload
     * @param serverHostname
     * @param savePath
     * @throws IOException
     */
    public void scpDownload(String fileToDownload, String serverHostname, String savePath) throws IOException {
        Path path = Paths.get(savePath);
        if (Files.notExists(path.getParent())) {
            Files.createDirectories(path.getParent());
        }
        if (Files.notExists(path)) {
            SSHClient ssh = new SSHClient();
            ssh.addHostKeyVerifier(new PromiscuousVerifier());
            ssh.connect(serverHostname);
            String keyfilePath = ".\\OPENSSH_NORDEA_UPGRADE_NR_TEMPLATE.ppk";
            KeyProvider keyProvider = ssh.loadKeys(keyfilePath);
            try {
                ssh.authPublickey(getNordeaQaUsername(), keyProvider);
                try (Session session = ssh.startSession()) {
                    ssh.newSCPFileTransfer().download(fileToDownload,
                            new FileSystemFile(savePath));
                }
            } finally {
                ssh.disconnect();
                ssh.close();
            }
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

    public void selectElementByPartOfVisibleText(WebElement elementDropdown, String value) {
        elementDropdown.findElement(By.xpath(".//option[contains(text(), '" + value + "')]")).click();
    }

    /**
     * Moves cursor to element in parameter.
     * When using pageObject factory element is an instance of WrapsElement interface, this causes
     * problems with Actions.moveToElement(), which tries to cast element to Locatable
     * to avoid cast exception if element is instance of WrapsElement interface, WebElement
     * is extracted by getWrappedElement() method.
     *
     * @param element Web element to move cursor to
     */
    public void moveToElement(WebElement element) {
        if (element instanceof WrapsElement) {
            element = ((WrapsElement) element).getWrappedElement();
        }
        Actions action = new Actions(driver);
        action.moveToElement(element).pause(3000).perform();
    }

    public boolean checkIfElementLocatedByLinkTextIsPresent(String actionLinkName) {
        List<WebElement> listOfLinks = driver.findElements(By.linkText(actionLinkName));
        boolean isDisplayed = false;
        if (listOfLinks.size() != 0) {
            isDisplayed = true;
        }
        return isDisplayed;
    }

    public void fillTextField(WebElement field, String text) {
        if (!text.isEmpty()) {
            field.clear();
            try {
                field.click();
            } catch (WebDriverException e) {
                System.out.println(field.toString() + " is not clickable");
            }
            field.sendKeys(text);
        }
    }

    public void maximiseSection(WebElement section) {
        System.out.println(section);
        System.out.println(section.getAttribute("id"));
        System.out.println(section.getText());
        WebElement minMaxButton = section.findElement(By.xpath("//*[contains(@class,\"minMaxButton\")]/span"));
        waits.waitForElementToBeClickable(minMaxButton);
        System.out.println("=== Section");
        System.out.println(section.findElement(By.xpath("//*[contains(@class,\"minMaxButton\")]/span")));
        System.out.println(section.findElements(By.xpath("//*[contains(@class,\"minMaxButton\")]/span")));

        System.out.println("=== minMaxButton");
        System.out.println(minMaxButton.getAttribute("title"));
        System.out.println(minMaxButton.getAttribute("title").equals("Maximise"));

        System.out.println("=== title");
        System.out.println(driver.findElement(By.xpath(
                "//div[contains(@id,\"outerSection\")][contains(@id,\"AllMatches_\")]"
                        + "//*[contains(@class,\"minMaxButton\")]/span")).getAttribute("title"));


        if (minMaxButton.getAttribute("title").equals("Maximise")) {
            minMaxButton.click();
            System.out.println("Clicked");
        }
    }

    public void maximiseSection(String sectionName) {
        WebElement minMaxButton = driver.findElement(By.xpath("//a[text()='" + sectionName + "']//ancestor::div//"
                + "a[@class='minMaxButton']"));
        waits.waitForElementToBeClickable(minMaxButton);
        if (minMaxButton.getAttribute("title").equals("Maximise")) {
            minMaxButton.click();
        }
    }

    public void maximiseParentSection(WebElement element) {
        waits.waitForElementVisibility(element);
        WebElement minMaxButton = element.findElement(By.xpath(".//ancestor::div//a[@class='minMaxButton']"));
        if (isElementPresent(minMaxButton) && minMaxButton.getAttribute("title").equals("Maximise")) {
            minMaxButton.click();
        }
    }

    public void minimiseSection(String sectionName) {
        WebElement minMaxButton = driver.findElement(By.xpath("//a[text()='" + sectionName + "']//ancestor::div//"
                + "a[@class='minMaxButton']"));
        waits.waitForElementToBeClickable(minMaxButton);
        if (minMaxButton.getAttribute("title").equals("Minimise")) {
            minMaxButton.click();
        }
    }

    public void waitForTableProcessingToFinish() {
        String tableProcessing = ".//div[contains(@class, 'dataTables_processing')]";
        try {
            waits.waitForElementVisibility(By.xpath(tableProcessing), 5);
            waits.waitForElementInvisibility(By.xpath(tableProcessing));
        } catch (Exception ignored) {
        }
    }

    public void sortByColumnInOrder(String columnLabel, String order) {
        String columnLabelXpath = ".//div[@class='DataTables_sort_wrapper'][text()='";
        waits.waitForElementVisibility(By.xpath(".//div[@class='DataTables_sort_wrapper'][text()='"
                + columnLabel + "']"));
        String currentSortOrder = driver.findElement(By.xpath(columnLabelXpath + columnLabel
                + "']/..")).getAttribute("aria-sort");
        order = order.toLowerCase();
        if (currentSortOrder == null) {
            if (order.contains("asc")) {
                driver.findElement(By.xpath(columnLabelXpath + columnLabel + "']")).click();
            } else {
                driver.findElement(By.xpath(columnLabelXpath + columnLabel + "']")).click();
                driver.findElement(By.xpath(columnLabelXpath + columnLabel + "']")).click();
            }
        } else if (currentSortOrder.contains("ascending") && order.contains("desc")) {
            driver.findElement(By.xpath(columnLabelXpath + columnLabel + "']")).click();
        } else if (currentSortOrder.contains("descending") && order.contains("asc")) {
            driver.findElement(By.xpath(columnLabelXpath + columnLabel + "']")).click();
        }
        waitForTableProcessingToFinish();
    }

    public int getNumberOfDropdownElements(WebElement webElement) {
        waits.waitForElementVisibility(webElement);
        Select dropdown = new Select(webElement);
        return (int) dropdown.getOptions().stream().filter(option -> !option.getText().isEmpty()).count();
    }

    /**
     * Returns a map list that contains common rows.
     * Common rows are expected map list rows that are included in compareTo map list.
     * Expected map list keySet must be a subSet of CompareTo map list keySet.
     *
     * @param compareTo map list to which the expected side is compared
     * @param expected  map list to be included in the compareTo map list
     * @return map list with common rows and keySet from expected map
     */
    public List<Map<String, String>> getCommonRowsFromTwoMapLists(
            List<Map<String, String>> compareTo, List<Map<String, String>> expected) {
        List<Map<String, String>> commonRows = new LinkedList<>();
        Set<String> keys = expected.get(0).keySet();
        for (Map<String, String> expectedRow : expected) {
            for (int i = 0; i < compareTo.size(); i++) {
                MapDifference<String, String> diff = Maps.difference(expectedRow, compareTo.get(i));
                Map<String, String> entriesInCommon = diff.entriesInCommon();
                if (entriesInCommon.keySet().containsAll(keys)) {
                    commonRows.add(expectedRow);
                    compareTo.remove(i);
                    break;
                }
            }
        }
        return commonRows;
    }

    public void filterSearchResults(WebElement textField, String value) {
        waitForTableProcessingToFinish();
        waits.waitForElementToBeClickable(textField);
        fillTextField(textField, value);
        textField.sendKeys(Keys.RETURN);
        waitForTableProcessingToFinish();
    }

    public int getNumberOfBrowserTabs() {
        return driver.getWindowHandles().size();
    }

    public List<String> getListOfUrlOfOpenedBrowserTabs(String desiredTitle) {
        List<String> urls = new ArrayList<>();
        String url;
        for (String windowHandle : driver.getWindowHandles()) {
            driver.switchTo().window(windowHandle);
            url = driver.getCurrentUrl();
            System.out.println(url);
            if (url.contains(desiredTitle)) {
                urls.add(url);
            }
        }
        return urls;
    }

    public void clickOnBrowserTabWithTitle(String title) {
        String getTitle;
        for (String windowHandle : driver.getWindowHandles()) {
            driver.switchTo().window(windowHandle);
            getTitle = driver.getTitle();
            System.out.println(getTitle);
            if (getTitle.contains(title)) {
                break;
            }
        }
    }

    public boolean containsName(final List<WebElement> list, final String name) {
        return list.stream().anyMatch(o -> o.getText().contains(name));
    }

    public List<String> getDropdownOptionsAsStrings(WebElement dropdown, Predicate<String> predicate) {
        waits.waitForElementToBeClickable(dropdown);
        return new Select(dropdown).getOptions()
                .stream()
                .map(WebElement::getText)
                .filter(predicate)
                .collect(Collectors.toList());
    }

    public List<String> getDropdownOptionsAsStrings(WebElement dropdown) {
        waits.waitForElementToBeClickable(dropdown);
        return new Select(dropdown).getOptions()
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }

    public void openNewBrowserTab() {
        JavascriptExecutor jse = (JavascriptExecutor) driver;
        jse.executeScript("window.open()");
    }

    public void switchToTab(int tab) {
        ArrayList<String> tabs = new ArrayList<>(driver.getWindowHandles());
        driver.switchTo().window(tabs.get(tab));
    }

    public void closeTab() {
        driver.switchTo().window(driver.getWindowHandle());
        driver.close();
    }

    public void deleteAllCookies() {
        driver.manage().deleteAllCookies();
    }

    public List<String> getListOfWebElementText(List<WebElement> l) {
        return l.stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<String> getDatesInAscOrder(List<WebElement> dates, String pattern) {
        waits.waitForElementVisibility(dates.get(0));
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern(pattern);
        return dates.stream()
                .map(x -> LocalDate.parse(x.getText(), formatter))
                .sorted()
                .map(formatter::format)
                .collect(Collectors.toList());
    }

    public List<String> getListOfTableColumns(WebElement tableWithoutBody) {
        return tableWithoutBody.findElements(By.xpath(".//th//div"))
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }

    public boolean isButtonDisabled(String buttonName) {
        return isElementPresent(By.xpath("//span[text()='" + buttonName + "']/ancestor::a[contains(@class,'disabled')] "
                + "| //a[text()='" + buttonName + "'][contains(@class,'disabled')]"));
    }

    public boolean isColumnPresentInTable(WebElement table, String columnName) {
        waits.waitForElementVisibility(table);
        return isElementPresent(By.xpath("//div[contains(@id, 'interactiveListTable')]"
                + "//th//div[text()='" + columnName + "']"));
    }

    public void filterResultsByColumnAndValue(String columnName, String filterValue) {
        waitForTableProcessingToFinish();
        WebElement filter = driver.findElement(By.xpath("//input[@title='" + columnName + "']"));
        filter.sendKeys(filterValue);
        waitForTableProcessingToFinish();
    }

    public void filterResultsByCheckReasonColumnWithValue(String filterValue) {
        waitForTableProcessingToFinish();
        WebElement filter = driver.findElement(By.xpath("//a[contains(text(), '" + filterValue + "')][1]"));
        filter.click();
        waitForTableProcessingToFinish();
    }

    public List<String> splitStringIntoListOfStrings(String stringToSplit, String regex) {
        return new ArrayList<>(Arrays.asList(stringToSplit.split(regex)));
    }

    public boolean isButtonEnabledAndDisplayed(String label) {
        By xpath = By.xpath("//span[text()='" + label + "'] | //span/img[@alt = '" + label + "']");
        WebElement button = driver.findElement(xpath);
        boolean isNotDisabled = !button.getAttribute("class").contains("disabled");
        return button.isEnabled() && button.isDisplayed() && isNotDisabled;
    }

    public boolean isButtonEnabledAndDisplayed(WebElement element) {
        boolean isNotDisabled = !element.getAttribute("class").contains("disabled");
        return element.isEnabled() && element.isDisplayed() && isNotDisabled;
    }

    public List<String> getValuesOfColumn(List<Map<String, String>> maps, String column) {
        return maps
                .stream()
                .map(row -> row.get(column))
                .collect(Collectors.toList());
    }

    /**
     *executes action depending on the value provided in Data Source column on All Alerts Page
     */
    public void selectResultFromTheColumnDropdown(String columnName, String value) {
        waitForTableProcessingToFinish();
        WebElement filter = driver.findElement(By.xpath("//input[@title='" + columnName + "']"));
        filter.clear();
        filter.click();
        switch (value) {
            case "":
                break;
            case "Connected_Party":
                driver.findElement(By.xpath("//a[contains(@id, 'ui-id-53')]")).click();
                break;
            case "Customer":
                driver.findElement(By.xpath("//a[contains(@id, 'ui-id-55')]")).click();
                break;
            case "GenericTransaction":
                driver.findElement(By.xpath("//a[contains(@id, 'ui-id-57')]")).click();
                break;
            case "SWIFT":
                driver.findElement(By.xpath("//a[contains(@id, 'ui-id-59')]")).click();
                break;
            case "SWIFT_MX":
                driver.findElement(By.xpath("//a[contains(@id, 'ui-id-61')]")).click();
                break;
            case "Securities":
                driver.findElement(By.xpath("//a[contains(@id, 'ui-id-63')]")).click();
                break;
            case "Subject":
                driver.findElement(By.xpath("//a[contains(@id, 'ui-id-65')]")).click();
                break;
            default:
                System.out.println("Value provided not matching of any possible options");
        }
        waitForTableProcessingToFinish();
    }
}