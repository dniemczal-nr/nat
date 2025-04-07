package com.netreveal.glue.projectSpecific.lbgProject.commonFunctions;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.fail;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileReader;
import java.io.IOException;
//import java.nio.file.Files;
import java.sql.Connection;
import java.sql.DriverManager;
//import java.sql.ResultSet;
import java.sql.SQLException;
//import java.sql.Statement;
//import java.time.Duration;
//import java.util.Collections;
import java.util.Properties;
import java.util.concurrent.TimeUnit;

import com.netreveal.support.Waits;
import io.qameta.allure.Allure;
import org.apache.commons.io.FileUtils;
//import org.openqa.selenium.By;
import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
//import org.openqa.selenium.chrome.ChromeOptions;
import org.openqa.selenium.edge.EdgeDriver;
import org.openqa.selenium.edge.EdgeOptions;
//import org.openqa.selenium.remote.DesiredCapabilities;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

//import com.cucumber.listener.Reporter;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;

//import cucumber.api.java.en.When;


public class Common {

    public static WebDriver driver;
    public WebDriverWait wait;
    public static Waits waits;
    public Properties property;

    public WebDriver getDriver() throws IOException {
        property = new Properties();
        String projectPath = System.getProperty("user.dir");
        String relativePath = "\\src\\main\\resources\\Netreveal.properties";
        String fullPath = projectPath + relativePath;
        FileInputStream file = new FileInputStream(fullPath);
        property.load(file);
        String flag = property.getProperty("HeadlessFlag");
        System.setProperty("webdriver.edge.driver", "C:\\Tools\\msedgedriver.exe");
        String tempDirectory = "C:/Program Files";
        EdgeOptions option = new EdgeOptions();
        File tempFolder = new File(tempDirectory);
        if (tempFolder.exists() && tempFolder.isDirectory()) {
            deleteDirectory(tempFolder);
        } else {
            System.out.println("Folder does not exist");
        }
        option.setCapability("ms:edgeOptions","{\"loggingPrefs\": {\"browser\":\"OFF\", \"driver\": \"OFF\"}}");
        driver = new EdgeDriver(option);
        driver.manage().window().maximize();
        driver.manage().timeouts().pageLoadTimeout(30, TimeUnit.SECONDS);
        return driver;
    }

    public static void deleteDirectory(File file) {
        File[] subfolders = file.listFiles(File::isDirectory);
        if (subfolders.length != 0) {
            for (File subfolder : subfolders) {
                System.out.println(subfolder.getName());
                if (subfolder.getName().contains("msedge_url_fetcher") || subfolder.getName().contains("scoped_dir")
                        || subfolder.getName().contains("edge_BITS")
                        || subfolder.getName().contains("chrome_PuffinComponentUnpacker")) {
                    try {
                        FileUtils.forceDelete(subfolder);
                    } catch (IOException e) {
                        System.out.println(subfolder + "will not be deleted");
                    }
                }
            }
        }
    }

    private Properties properties;
    private final String propertyFilePath = "src//main//resources//Netreveal.properties";

    public static void compareStrings(String Expectedvalue, String Actualvalue) {
        try {
            assertEquals(Expectedvalue,Actualvalue);
            Allure.step("matching values");
        } catch (AssertionError e) {
            String message = e.getMessage();
            fail(message);
            Allure.description(message);
        }
    }

    public Properties common() {
        BufferedReader reader;
        try {
            reader = new BufferedReader(new FileReader(propertyFilePath));
            properties = new Properties();
            try {
                properties.load(reader);
                reader.close();
            } catch (IOException e) {
                e.printStackTrace();
            }
        } catch (FileNotFoundException e) {
            e.printStackTrace();
            throw new RuntimeException("Configuration.properties not found at " + propertyFilePath);
        }
        return properties;
    }

    public void visibilityOfElement(WebElement element) {
        wait = new WebDriverWait(driver, 60);
        wait.until(ExpectedConditions.visibilityOf(element));
    }

    public JsonNode readJsonFile(String filePath) throws IOException {
        ObjectMapper objectMapper = new ObjectMapper();
        File file = new File(filePath);
        return objectMapper.readTree(file);
    }

    public String getTestDataJsonPath(String FolderName) throws IOException {
        property = new Properties();
        String projectPath = System.getProperty("user.dir");
        String relativePath = "\\src\\main\\resources\\Netreveal.properties";
        String fullPath = projectPath + relativePath;
        FileInputStream file = new FileInputStream(fullPath);
        property.load(file);
        String url = property.getProperty("URL");
        String relativeDataPath = property.getProperty("relativeDataPath");
        String filePath = projectPath + relativeDataPath + "\\" + FolderName + "\\data.json";
        return filePath;
    }

    public Connection connectToDB() throws ClassNotFoundException, IOException, SQLException {
        property = new Properties();
        String projectPath = System.getProperty("user.dir");
        String relativePath = "\\src\\main\\resources\\Netreveal.properties";
        String fullPath = projectPath + relativePath;
        FileInputStream file = new FileInputStream(fullPath);
        property.load(file);
        String DBConnectionURL = property.getProperty("ConnectionURL");
        String user = property.getProperty("DBUserName");
        String password = property.getProperty("DBPassword");
        Connection connection = DriverManager.getConnection(DBConnectionURL, user, password);
        System.out.println("Connected to Oracle Database");
        return connection;
    }

    public void connections(String DBConnectionURL, String user, String password) {
        try (Connection connection = DriverManager.getConnection(DBConnectionURL, user, password)) {
            System.out.println("Connected to Oracle Database");
        } catch (SQLException e) {
            System.err.println("Error connecting to Oracle Database");
            e.printStackTrace();
        }
    }

    public By getByFromElement(WebElement element) {
        By by = null;
        String[] pathVariables = (element.toString().split("->")[1].replaceFirst("(?s)(.*)\\]",
                "$1" + "")).split(":");
        String selector = pathVariables[0].trim();
        String value = pathVariables[1].trim();
        switch (selector) {
            case "id":
                by = By.id(value);
                break;
            case "className":
                by = By.className(value);
                break;
            case "tagName":
                by = By.tagName(value);
                break;
            case "xpath":
                by = By.xpath(value);
                break;
            case "cssSelector":
                by = By.cssSelector(value);
                break;
            case "linkText":
                by = By.linkText(value);
                break;
            case "name":
                by = By.name(value);
                break;
            case "partialLinkText":
                by = By.partialLinkText(value);
                break;
            default:
                throw new IllegalStateException("locator : " + selector + " not found!!!");
        }
        return by;
    }
}