package com.netreveal.support;

import com.frameworkium.core.ui.pages.BasePage;
import com.ibm.msg.client.jms.JmsConnectionFactory;
import com.ibm.msg.client.jms.JmsFactoryFactory;
import com.ibm.msg.client.wmq.WMQConstants;
import com.util.Config;
import net.lingala.zip4j.core.ZipFile;
import net.lingala.zip4j.exception.ZipException;
import org.apache.commons.io.FileUtils;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.*;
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
import java.nio.file.Path;
import java.sql.Timestamp;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.time.LocalDateTime;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.*;
import java.util.stream.Collectors;

import static java.lang.Thread.sleep;

public class Utils extends BasePage<Utils> {

    private Waits waits = new Waits();
    private Hashtable<String, String> replacementContainer = new Hashtable<>();
    private Properties locatorProperties = new Properties();
    private Properties configurationProperties = new Properties();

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
        if (replacementContainer.contains(variable)) {
            replacementContainer.replace(variable, value);
        } else {
            replacementContainer.put(variable, value);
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

    public String getCurrentDateFormatted(String pattern) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(pattern);
        Calendar c = Calendar.getInstance();
        return simpleDateFormat.format(c.getTime());
    }

    public String getDateFormatted(String date, String pattern) throws ParseException {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(pattern);
        Date dateToWorkOn = simpleDateFormat.parse(date);
        Calendar calendar = Calendar.getInstance();
        calendar.setTime(dateToWorkOn);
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

    public int compareTwoStringDates(String date1, String patternOfDate1, String date2, String patternOfDate2) {
        try {
            Date dateToCompare1 = new SimpleDateFormat(patternOfDate1).parse(date1);
            Date dateToCompare2 = new SimpleDateFormat(patternOfDate2).parse(date2);
            return dateToCompare1.compareTo(dateToCompare2);
        } catch (ParseException e) {
            throw new RuntimeException(e);
        }
    }

    public String getDateFromValueWithoutSeparators(String dateWithoutSeparators) {
        return dateWithoutSeparators.substring(0, 4) + "-" + dateWithoutSeparators.substring(4, 6)
                + "-" + dateWithoutSeparators.substring(6, 8);
    }

    public void batchIngest(String sourcePath) {
        batchIngest(sourcePath, null);
    }

    public void batchIngest(List<String> sourcePaths) {
        if (sourcePaths == null || sourcePaths.isEmpty()) {
            throw new IllegalArgumentException("At least one source path is required for batch ingestion");
        }
        logger.debug("batchIngest(list) called with sourcePaths={}", sourcePaths);

        incrementEndofdayForDefaultOrgunit();

        RemoteServerConnection remoteServerConnection = new RemoteServerConnection();
        try {
            remoteServerConnection.setConnection(Config.getBatchServerUserName(), Config.getBatchServerHost(),
                    Integer.parseInt(Config.getBatchServerPort()), Config.getBatchServerPrivateKeyLocalPath());
            remoteServerConnection.setSftpChannelConnection();

            String endofday = remoteServerConnection.readFileFromRemoteDirectory(
                    "endofday.txt", Config.getAcquisitionFolderOnBatchServerPath()).trim();
            putVariable("endofday", endofday);
            logger.debug("Resolved endofday='{}' for batchIngest(list)", endofday);

            List<String> uploadedFileNames = new ArrayList<>();
            for (String sourcePath : sourcePaths) {
                uploadedFileNames.add(uploadFileForBatchIngest(remoteServerConnection, sourcePath, null, endofday));
            }

            waitForAcquisitionToFinish(uploadedFileNames);
        } finally {
            try {
                remoteServerConnection.disconnectSftpChannel();
            } catch (Exception ex) {
                logger.debug("SFTP channel disconnect skipped", ex);
            }
            try {
                remoteServerConnection.disconnectSession();
            } catch (Exception ex) {
                logger.debug("Session disconnect skipped", ex);
            }
        }
    }

    public void batchIngest(String sourcePath, String targetFileName) {
        logger.debug("batchIngest(single) called with sourcePath='{}', targetFileName='{}'", sourcePath, targetFileName);
        incrementEndofdayForDefaultOrgunit();

        RemoteServerConnection remoteServerConnection = new RemoteServerConnection();
        try {
            remoteServerConnection.setConnection(Config.getBatchServerUserName(), Config.getBatchServerHost(),
                    Integer.parseInt(Config.getBatchServerPort()), Config.getBatchServerPrivateKeyLocalPath());
            remoteServerConnection.setSftpChannelConnection();

            String endofday = remoteServerConnection.readFileFromRemoteDirectory(
                    "endofday.txt", Config.getAcquisitionFolderOnBatchServerPath()).trim();
            putVariable("endofday", endofday);
            logger.debug("Resolved endofday='{}' for batchIngest(single)", endofday);
            String uploadedFileName = uploadFileForBatchIngest(remoteServerConnection, sourcePath, targetFileName, endofday);
            waitForAcquisitionToFinish(List.of(uploadedFileName));
        } finally {
            try {
                remoteServerConnection.disconnectSftpChannel();
            } catch (Exception ex) {
                logger.debug("SFTP channel disconnect skipped", ex);
            }
            try {
                remoteServerConnection.disconnectSession();
            } catch (Exception ex) {
                logger.debug("Session disconnect skipped", ex);
            }
        }
    }

    private String uploadFileForBatchIngest(RemoteServerConnection remoteServerConnection,
                                            String sourcePath,
                                            String targetFileName,
                                            String endofday) {
        String resolvedSourcePath = sourcePath.replace("YYYYMMDD", endofday);
        String resolvedTargetFileName = resolveTargetFileName(resolvedSourcePath, targetFileName, endofday);
        logger.debug("Preparing batch upload. sourcePath='{}', resolvedSourcePath='{}', targetFileName='{}', resolvedTargetFileName='{}'",
                sourcePath,
                resolvedSourcePath,
                targetFileName,
                resolvedTargetFileName);

        boolean isResolvedPathTempCopyCreated = false;
        File resolvedSourceFile = new File(resolvedSourcePath);
        if (!resolvedSourceFile.exists()) {
            File templateSourceFile = new File(sourcePath);
            if (templateSourceFile.exists() && sourcePath.contains("YYYYMMDD")) {
                new TestDataHandler().copyExplicitFile(sourcePath, resolvedSourcePath);
                isResolvedPathTempCopyCreated = true;
                logger.debug("Created temporary resolved source file from template. template='{}', resolved='{}'",
                        sourcePath,
                        resolvedSourcePath);
            }
        }

        String uploadPath = resolvedSourcePath;
        boolean isTempCopyCreated = false;
        String sourceFileName = new File(resolvedSourcePath).getName();
        if (!sourceFileName.equals(resolvedTargetFileName)) {
            int sourceLastSlash = resolvedSourcePath.lastIndexOf('/');
            String sourceDirectory = sourceLastSlash >= 0 ? resolvedSourcePath.substring(0, sourceLastSlash + 1) : "";
            uploadPath = sourceDirectory + resolvedTargetFileName;
            new TestDataHandler().copyExplicitFile(resolvedSourcePath, uploadPath);
            isTempCopyCreated = true;
            logger.debug("Created temporary upload file with target name. from='{}', to='{}'", resolvedSourcePath, uploadPath);
        }

        logger.debug("Uploading file. uploadPath='{}', waitingFolder='{}'",
                uploadPath,
                Config.getAcquisitionWaitingFolderOnBatchServerPath());
        remoteServerConnection.putFileInRemoteDirectory(uploadPath,
                Config.getAcquisitionWaitingFolderOnBatchServerPath());

        if (isTempCopyCreated) {
            boolean ignored = new File(uploadPath).delete();
            logger.debug("Deleted temporary upload file '{}': {}", uploadPath, ignored);
        }
        if (isResolvedPathTempCopyCreated) {
            boolean ignored = new File(resolvedSourcePath).delete();
            logger.debug("Deleted temporary resolved source file '{}': {}", resolvedSourcePath, ignored);
        }

        return resolvedTargetFileName;
    }
    
    

    private String resolveTargetFileName(String resolvedSourcePath, String targetFileName, String endofday) {
        if (targetFileName == null || targetFileName.isBlank()) {
            return new File(resolvedSourcePath).getName();
        }
        return targetFileName.replace("YYYYMMDD", endofday);
    }

    void incrementEndofdayForDefaultOrgunit() {
        String command = """
                filename="endofday.txt"
                cd /opt/netreveal_batch/data/acquisition
                current_date=$(cat "$filename")
                current_timestamp=$(date -d "$current_date" +%s)
                next_timestamp="$((current_timestamp + 86400))"
                next_date=$(date -d "@$next_timestamp" +%Y%m%d)
                echo "$next_date" > "$filename"
                """;
        new RemoteServerConnection().sendSshCommand(
                Config.getBatchServerUserName(),
                Config.getBatchServerHost(),
                Integer.parseInt(Config.getBatchServerPort()),
                Config.getBatchServerPrivateKeyLocalPath(),
                command);
    }

    private void waitForAcquisitionToFinish(List<String> expectedFileNames) {
        String acquisitionPath = Config.getAcquisitionWaitingFolderOnBatchServerPath();
        List<String> filesToWatch = expectedFileNames == null
                ? List.of()
                : expectedFileNames.stream()
                .filter(Objects::nonNull)
                .filter(name -> !name.isBlank())
                .distinct()
                .toList();

        String waitCondition;
        if (filesToWatch.isEmpty()) {
            waitCondition = String.format("[ -d \"%s\" ] && find \"%s\" -mindepth 1 -print -quit | grep -q .",
                    acquisitionPath,
                    acquisitionPath);
        } else {
            String filePresenceCondition = filesToWatch.stream()
                    .map(fileName -> String.format("[ -e \"%s/%s\" ]", acquisitionPath, fileName))
                    .collect(Collectors.joining(" || "));
            waitCondition = String.format("[ -d \"%s\" ] && ( %s )", acquisitionPath, filePresenceCondition);
        }

        String watchedFilesLabel = filesToWatch.isEmpty() ? "<all files in waiting folder>" : String.join(",", filesToWatch);
        logger.debug("Waiting for acquisition completion. acquisitionPath='{}', filesToWatch={}", acquisitionPath, filesToWatch);
        String command = """
                elapsed=0
                timeout=600
                while %s; do
                  if [ "$elapsed" -ge "$timeout" ]; then
                    echo "Timed out waiting for acquisition to finish. Waiting folder: %s"
                    echo "Watched files: %s"
                    ls -la "%s" || true
                    exit 1
                  fi
                  echo "Waiting for acquisition to finish... watched files: %s"
                  sleep 5
                  elapsed=$((elapsed + 5))
                done
                echo "Acquisition finished."
                """.formatted(waitCondition, acquisitionPath, watchedFilesLabel, acquisitionPath, watchedFilesLabel);
        logger.debug("Executing acquisition wait command with timeout=600s and watchedFiles='{}'", watchedFilesLabel);
        String waitOutput = new RemoteServerConnection().sendSshCommand(
                Config.getBatchServerUserName(),
                Config.getBatchServerHost(),
                Integer.parseInt(Config.getBatchServerPort()),
                Config.getBatchServerPrivateKeyLocalPath(),
                command);
        logger.debug("Acquisition wait command output: {}", waitOutput);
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

    private void clickActionForElement(WebElement element, String menuElementToWaitFor) {
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", element);
        Actions action = new Actions(driver);
        action.moveToElement(element).perform();
        waits.waitForElementToBeClickable(By.linkText(menuElementToWaitFor));
    }

    public void callScreen(String menuOption) {
        List<String> menuPath = new ArrayList<String>(Arrays.asList(menuOption.split("->")));
        String lastElementXpath = "//nav//li[contains(.,\'" + menuPath.get(0) + "\')]";
        for (int i = 0; i <= menuPath.size() - 1; i++) {
            if (i == 0) {
                waits.waitForElementToBeClickable(By.xpath(lastElementXpath));
            } else if (i == menuPath.size() - 1) { // last menu option must be clicked
                WebElement menuElement = driver.findElement(By.xpath(lastElementXpath));
                hoverActionForElement(menuElement, lastElementXpath);
                lastElementXpath += "//a[contains(.,\'" + menuPath.get(i) + "\')]";

                waits.waitForElementToBeClickable(By.xpath(lastElementXpath));
                WebElement lastMenuElement = driver.findElement(By.xpath(lastElementXpath));

                ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", lastMenuElement);
                waits.waitForElementToBeClickable(lastMenuElement);
                lastMenuElement.click();
            } else {
                WebElement menuElement = driver.findElement(By.xpath(lastElementXpath));
                hoverActionForElement(menuElement, lastElementXpath);
                lastElementXpath += "//li[contains(.,\'" + menuPath.get(i) + "\')]";
                waits.waitForElementToBeClickable(By.xpath(lastElementXpath));
            }
        }
    }

    public Map<String, String> convertListOfMapsIntoMap(List<Map<String, String>> listOfMaps) {
        return listOfMaps
                .stream()
                .collect(Collectors.toMap(listEntry -> listEntry.get("field"), listEntry -> listEntry.get("value")));
    }

    public boolean areMapsEqual(Map<String, String> map1, Map<String, String> map2) {
        if (map1.size() != map2.size()) {
            return false;
        }
        return map1.entrySet().stream()
                .allMatch(entry -> entry.getValue().equals(map2.get(entry.getKey())));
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

    public void waitFor(String seconds) {
        try {
            waits.waitForSeconds(seconds);
        } catch (InterruptedException e) {
            throw new RuntimeException(e);
        }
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
        waitForTableProcessingToFinish();
        WebElement filter = driver.findElement(By.xpath("//input[@title='" + columnName + "']"));
        filter.clear();
        filter.sendKeys(filterValue + Keys.ENTER);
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

    public void clickUsingJavascript(WebElement element) {
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        executor.executeScript("arguments[0].click();", element);
    }

    public String getTextUsingJavascript(String xpath) {
        JavascriptExecutor executor = (JavascriptExecutor) driver;
        return (String) executor.executeScript(
                "var xpath = arguments[0];" +
                "var result = document.evaluate(xpath, document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null);" +
                "return result.singleNodeValue ? result.singleNodeValue.textContent : null;",
                xpath);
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
        Timestamp timestamp = new Timestamp(System.currentTimeMillis());
        if (text.equals("")) {
            return timestamp.toString();
        } else {
            return text + " " + timestamp.toString();
        }
    }

    public String getSampleDate() {
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy, HH:mm:ss");
        // Keep task datetime safely in the future to avoid server-side "earlier than present moment" validation.
        return LocalDateTime.now().plusDays(1).withHour(12).withMinute(0).withSecond(0).format(formatter);
    }

    public String getSampleDueDate() {
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
        return LocalDate.now().plusDays(1).format(formatter);
    }


    // GENERIC //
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
        String tableProcessing = ".//div[contains(@class, 'dataTables_processing')]";
        try {
            waits.waitForElementVisibility(By.xpath(tableProcessing), 5);
            waits.waitForElementInvisibility(By.xpath(tableProcessing));
        } catch (Exception ignored) {
        }
    }

    public String getListAsSingleMultilineValue(List<String> list) {
        StringBuilder content = new StringBuilder();
        for (String singleRow : list) {
            content.append(singleRow);
            if (!content.toString().equals("")) {
                content.append("\n");
            }
        }
        return content.toString();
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

    public static void scrollBy(int verticalPixels, WebDriver driver) {
        JavascriptExecutor js = (JavascriptExecutor) driver;
        js.executeScript("window.scrollBy(0, arguments[0])", verticalPixels);
    }
}
