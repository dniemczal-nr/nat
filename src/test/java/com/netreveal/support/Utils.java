package com.netreveal.support;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.frameworkium.core.ui.pages.BasePage;
import com.ibm.msg.client.jms.JmsConnectionFactory;
import com.ibm.msg.client.jms.JmsFactoryFactory;
import com.ibm.msg.client.wmq.WMQConstants;
import io.cucumber.datatable.DataTable;
import io.qameta.allure.Allure;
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

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.sql.Timestamp;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeFormatterBuilder;
import java.time.temporal.ChronoField;
import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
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
    private Hashtable<String, String> replacementContainer = new Hashtable<>();
    private Properties locatorProperties = new Properties();
    private Properties configurationProperties = new Properties();
    private static Utils instance;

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

    public String extractValueFromPattern(String input, String regex) {
        Pattern pattern = Pattern.compile(regex);
        Matcher matcher = pattern.matcher(input);

        if (matcher.find()) {
            return matcher.groupCount() >= 1
                    ? matcher.group(1)
                    : matcher.group();
        }

        throw new IllegalArgumentException("Pattern not found");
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

    public String addDaysToDate(String dateStr, int daysToAdd, String pattern) {
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern(pattern);
        LocalDate date = LocalDate.parse(dateStr, formatter);
        LocalDate newDate = date.plusDays(daysToAdd);
        return newDate.format(formatter);
    }

    public long parseMbValueFromConsole(String value) {
        value = value.trim().toUpperCase();

        if (value.endsWith("M")) {
            value = value.substring(0, value.length() - 1);
        }
        return Long.parseLong(value);
    }

    public boolean hasEnoughFreeSpaceMb(String freeSpaceMb, long requiredMb) {
        long freeMb = parseMbValueFromConsole(freeSpaceMb);
        return freeMb >= requiredMb;
    }

    public String incrementLastTwoDigits(String input) {
        if (input == null || input.length() < 2) {
            throw new IllegalArgumentException("Input must have at least 2 characters");
        }
        String lastTwo = input.substring(input.length() - 2);

        if (!lastTwo.matches("\\d{2}")) {
            throw new IllegalArgumentException("Last two characters must be digits");
        }
        int value = Integer.parseInt(lastTwo);
        value++;
        String newLastTwo = String.format("%02d", value);
        return input.substring(0, input.length() - 2) + newLastTwo;
    }

    public String getCurrentDateFormatted(String pattern) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(pattern);
        Calendar c = Calendar.getInstance();
        return simpleDateFormat.format(c.getTime());
    }

    public File takeScreenshotAndReturnFile() {
        return ((TakesScreenshot) driver).getScreenshotAs(OutputType.FILE);
    }

    public String getDateTimeStamp() {
        return new java.text.SimpleDateFormat("yyyyMMdd_HHmmss_SSS").format(new java.util.Date());
    }

    public void takeScreenshotAndAttachToTheCurrentStep(String screenshotName) {
        waits.waitForProcessingToFinish(processingTable);
        byte[] screenshot = ((TakesScreenshot) driver)
                .getScreenshotAs(OutputType.BYTES);
        Allure.addAttachment(screenshotName + "_" + getDateTimeStamp(), "image/png",
                new ByteArrayInputStream(screenshot), ".png");
    }

    public void takePageSourceAndAttachToTheCurrentStep(String pageSourceName) {
        waits.waitForProcessingToFinish(processingTable);
        byte[] pageSource = get().driver.getPageSource().getBytes(StandardCharsets.UTF_8);
        Allure.addAttachment(pageSourceName + "_" + getDateTimeStamp(), "text/html",
                new ByteArrayInputStream(pageSource), ".html");
    }

    public void saveScreenshotFile(File file, String destinationPath) {
        try {
            File destFile = new File(destinationPath);
            File parentDir = destFile.getParentFile();
            if (!parentDir.exists()) {
                parentDir.mkdirs();
            }
            Files.copy(file.toPath(), destFile.toPath(), StandardCopyOption.REPLACE_EXISTING);
            logger.info("SCREENSHOT '{}' has been saved TO: {}", file.getName(), destinationPath);
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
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

    public String getYoungestDate(List<String> dates) {

        if (dates == null || dates.isEmpty()) {
            throw new IllegalArgumentException("LIST CANNOT BE EMPTY.");
        }

        DateTimeFormatter formatter = new DateTimeFormatterBuilder()
                .appendPattern("yyyy-MM-dd")
                .optionalStart()
                .appendLiteral(" ")
                .appendPattern("HH")
                .optionalStart()
                .appendLiteral(":")
                .appendPattern("mm")
                .optionalStart()
                .appendLiteral(":")
                .appendPattern("ss")
                .optionalEnd()
                .optionalEnd()
                .optionalEnd()
                .parseDefaulting(ChronoField.HOUR_OF_DAY, 0)
                .parseDefaulting(ChronoField.MINUTE_OF_HOUR, 0)
                .parseDefaulting(ChronoField.SECOND_OF_MINUTE, 0)
                .toFormatter();

        return dates.stream()
                .map(date -> LocalDateTime.parse(date, formatter))
                .max(LocalDateTime::compareTo)
                .orElseThrow()
                .format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"));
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
        return "30/04/2025, 00:00:00";
    }

    public String getSampleDueDate() {
        return "30/04/2025";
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
        String tableProcessing = ".//div[contains(@class, 'dataTables_processing')]";
        try {
            waits.waitForElementVisibility(By.xpath(tableProcessing), 5);
            waits.waitForElementInvisibility(By.xpath(tableProcessing));
        } catch (Exception ignored) {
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

    public String mapToJsonString(Map<String, String> map) {
        try {
            ObjectMapper mapper = new ObjectMapper();
            return mapper.writeValueAsString(map);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public void logListOfMapsEntriesAsJsonString(List<Map<String, String>> listOfMap) {
        String infoHeader = "Stored list entries:\n";
        StringBuilder allEntries = new StringBuilder();
        for (Map<String, String> entry : listOfMap) {
            String entryJsonString = mapToJsonString(entry);
            allEntries.append(entryJsonString).append("\n");
        }
        logger.info(infoHeader + allEntries);
        Allure.addAttachment(infoHeader, allEntries.toString());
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

    public void assertTableContainsRows(String tableIdentifier, DataTable gherkinTable) {
        List<List<String>> cells = gherkinTable.cells();
        if (cells.isEmpty()) {
            throw new AssertionError("Empty Gherkin DataTable.");
        }

        List<String> expectedHeader = normalizeRow(cells.get(0));
        List<List<String>> expectedRows = cells.subList(1, cells.size()).stream()
                .map(this::normalizeRow)
                .collect(Collectors.toList());

        WebElement table = findTable(tableIdentifier);

        List<String> actualHeader = table.findElements(By.cssSelector("thead tr th")).stream()
                .map(e -> normalize(e.getText()))
                .collect(Collectors.toList());

        if (!actualHeader.equals(expectedHeader)) {
            throw new AssertionError("Headers do not match.\nExpected: " + expectedHeader + "\nActual: " + actualHeader);
        }
        List<List<String>> actualRows = table.findElements(By.cssSelector("tbody tr")).stream()
                .map(tr -> tr.findElements(By.cssSelector("td")).stream()
                        .map(e -> normalize(e.getText()))
                        .collect(Collectors.toList()))
                .collect(Collectors.toList());

        for (List<String> expected : expectedRows) {
            boolean match = actualRows.stream().anyMatch(actual -> rowsEqual(expected, actual));
            if (!match) {
                throw new AssertionError("Missing expected row: " + expected + "\nAvailable rows: " + actualRows);
            }
        }
    }

    public void assertTableEqualsInOrder(String tableIdentifier, DataTable gherkinTable) {
        List<List<String>> cells = gherkinTable.cells();
        if (cells.isEmpty()) {
            throw new AssertionError("Empty Gherkin DataTable.");
        }

        List<String> expectedHeader = normalizeRow(cells.get(0));
        List<List<String>> expectedRows = cells.subList(1, cells.size()).stream()
                .map(this::normalizeRow)
                .collect(Collectors.toList());

        WebElement table = findTable(tableIdentifier);

        List<String> actualHeader = table.findElements(By.cssSelector("thead tr th")).stream()
                .map(e -> normalize(e.getText()))
                .collect(Collectors.toList());
        if (!actualHeader.equals(expectedHeader)) {
            throw new AssertionError("Headers do not match.\nExpected: " + expectedHeader + "\nActual: " + actualHeader);
        }

        List<List<String>> actualRows = table.findElements(By.cssSelector("tbody tr")).stream()
                .map(tr -> tr.findElements(By.cssSelector("td")).stream()
                        .map(e -> normalize(e.getText()))
                        .collect(Collectors.toList()))
                .collect(Collectors.toList());

        if (expectedRows.size() != actualRows.size()) {
            throw new AssertionError("Row count mismatch. Expected: " + expectedRows.size() + ", actual: " + actualRows.size());
        }

        for (int i = 0; i < expectedRows.size(); i++) {
            if (!rowsEqual(expectedRows.get(i), actualRows.get(i))) {
                throw new AssertionError("Row " + (i + 1) + " does not match.\nExpected: " + expectedRows.get(i) + "\nActual: " + actualRows.get(i));
            }
        }
    }

    private WebElement findTable(String tableIdentifier) {
        List<WebElement> list = driver.findElements(By.xpath("//table[caption[normalize-space()='" + tableIdentifier + "']]"));
        if (!list.isEmpty()) {
            return list.get(0);
        }
        list = driver.findElements(By.xpath("//table[@aria-label='" + tableIdentifier + "']"));
        if (!list.isEmpty()) {
            return list.get(0);
        }
        list = driver.findElements(By.id(tableIdentifier));
        if (!list.isEmpty()) {
            return list.get(0);
        }
        list = driver.findElements(By.xpath("//table[contains(@id, '" + tableIdentifier + "')]"));
        if (!list.isEmpty()) {
            return list.get(0);
        }
        String[] tokens = tableIdentifier.trim().split("\\s+");
        StringBuilder xp = new StringBuilder("//table");
        for (String t : tokens) {
            xp.append("[contains(concat(' ', normalize-space(@class), ' '), ' ").append(t).append(" ')]");
        }
        list = driver.findElements(By.xpath(xp.toString()));
        if (!list.isEmpty()) {
            return list.get(0);
        }
        wait.until(ExpectedConditions.presenceOfElementLocated(By.cssSelector("table")));
        throw new NoSuchElementException("Table not found by identifier: " + tableIdentifier);
    }

    private String normalize(String s) {
        if (s == null) {
            return "";
        }
        return s.replace('\u00A0', ' ').trim();
    }

    public boolean waitUntilTableWithIdPartIsNotVisible(String idFragment) {
        By tableLocator = By.xpath("//table[contains(@id,'" + idFragment + "')]");
        return wait.until(ExpectedConditions.invisibilityOfElementLocated(tableLocator));
    }

    private List<String> normalizeRow(List<String> row) {
        return row.stream().map(this::normalize).collect(Collectors.toList());
    }

    // Row comparison: empty expected cell means the cell must be blank
    private boolean rowsEqual(List<String> expected, List<String> actual) {
        if (actual.size() < expected.size()) {
            return false;
        }
        for (int i = 0; i < expected.size(); i++) {
            String e = expected.get(i);
            String a = actual.get(i);
            if (e.isEmpty()) {
                if (!a.isBlank()) {
                    return false;
                }
            } else {
                if (!e.equals(a)) {
                    return false;
                }
            }
        }
        return true;
    }

    public void assertPair(String labelText, String expectedValue) {
        WebElement valueEl = findRightValueByLabel(labelText, null);
        String actual = normalize(valueEl.getText());
        String expected = normalize(expectedValue);
        if (!expected.equals(actual)) {
            throw new AssertionError("Value mismatch for label '" + labelText + "'. Expected: '" + expected + "', actual: '" + actual + "'");
        }
    }

    public void assertPairs(DataTable gherkinTable) {
        List<List<String>> rows = gherkinTable.cells();
        if (rows.size() < 2) {
            throw new AssertionError("DataTable must have a header and at least one pair row.");
        }
        for (int i = 1; i < rows.size(); i++) {
            List<String> r = rows.get(i);
            if (r.size() < 2) {
                throw new AssertionError("Each row must have 2 columns: label and value. Row index: " + i);
            }
            String label = r.get(0);
            String expected = r.get(1);
            assertPair(label, expected);
        }
    }

    public void assertPairsWithin(By containerLocator, DataTable gherkinTable) {
        WebElement container = wait.until(ExpectedConditions.presenceOfElementLocated(containerLocator));
        List<List<String>> rows = gherkinTable.cells();
        if (rows.size() < 2) {
            throw new AssertionError("DataTable must have a header and at least one pair row.");
        }
        for (int i = 1; i < rows.size(); i++) {
            List<String> r = rows.get(i);
            if (r.size() < 2) {
                throw new AssertionError("Each row must have 2 columns: label and value. Row index: " + i);
            }
            String label = r.get(0);
            String expected = normalize(r.get(1));
            WebElement valueEl = findRightValueByLabel(label, container);
            String actual = normalize(valueEl.getText());
            if (!expected.equals(actual)) {
                throw new AssertionError("Value mismatch for label '" + label + "' within container. Expected: '" + expected + "', actual: '" + actual + "'");
            }
        }
    }

    private WebElement findRightValueByLabel(String labelText, WebElement scope) {
        String labelLiteral = toXPathLiteral(labelText);
        String baseXpath =
                "label[normalize-space()=" + labelLiteral + "]"
                        + "/ancestor::*[contains(concat(' ', normalize-space(@class), ' '), ' pairLeft ')][1]"
                        + "/following-sibling::*[contains(concat(' ', normalize-space(@class), ' '), ' pairRight ')][1]";
        String xpath = (scope == null ? "//" : ".//") + baseXpath;
        By locator = By.xpath(xpath);
        if (scope == null) {
            return wait.until(ExpectedConditions.presenceOfElementLocated(locator));
        } else {
            return wait.until(d -> scope.findElement(locator));
        }
    }

    private String toXPathLiteral(String s) {
        if (s.indexOf('\'') == -1) {
            return "'" + s + "'";
        } else if (s.indexOf('"') == -1) {
            return "\"" + s + "\"";
        } else {
            return "concat('" + s.replace("'", "',\"'\",'") + "')";
        }
    }
}
