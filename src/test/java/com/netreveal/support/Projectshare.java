package com.netreveal.support;

import com.frameworkium.core.ui.pages.BasePage;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.io.File;
import java.nio.file.Paths;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;


public class Projectshare extends BasePage<Projectshare> {
    private Waits waits = new Waits();

    @FindBy(linkText = "File")
    private WebElement file;

    @FindBy(xpath = "//li[@id=\"mp1_0_3\"]/div")
    private WebElement downloadCopy;

    public static Projectshare initProjectsharePage() {
        return new Projectshare().get();
    }

    public Projectshare open(String website) {
        return new Projectshare().get(website);
    }

    public void goToPage(String path) {
        List<String> menuPath = new ArrayList<String>(Arrays.asList(path.split("->")));
        for (int i = 0; i <= menuPath.size() - 1; i++) {
            waits.waitForElementToBeClickable(By.linkText(menuPath.get(i)));
            WebElement menuElement = driver.findElement(By.linkText(menuPath.get(i)));
            ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", menuElement);
            waits.waitForElementToBeClickable(menuElement);
            menuElement.click();
        }
    }

    public void downloadFileTo(String path, String type) throws InterruptedException {
        Thread.sleep(3000);
        waits.waitForElementToBeClickableAndClick(file);
        Thread.sleep(3000);
        waits.waitForElementToBeClickableAndClick(downloadCopy);
        Thread.sleep(5000);
        String downloadDirectory = System.getProperty("user.dir")
                + File.separator + "externalFiles"
                + File.separator + "downloadFiles" + File.separator;
        File[] directory = new File(downloadDirectory).listFiles();
        String targetDirectory = System.getProperty("user.dir")
                + File.separator + "TestFiles"
                + File.separator + "DataAquisition"
                + File.separator + "temp"
                + File.separator + type;
        File[] targetDir = new File(targetDirectory).listFiles();
        String filename = "";
        assert directory != null;
        for (File file : directory) {
            if (file.isFile()) {
                filename = (file.getName());
            }
        }
        assert targetDir != null;
        for (File file : targetDir) {
            if (file.isFile()) {
                file.delete();
            }
        }
        File renameFile = new File(downloadDirectory + filename);
        System.out.println(renameFile);
        File targetFile = Paths.get(System.getProperty("user.dir")
                + File.separator + path + File.separator + filename).toFile();
        if (targetFile.isFile()) {
            targetFile.delete();
        }
        if (renameFile.renameTo(
                new File(System.getProperty("user.dir") + File.separator + path + File.separator + filename))) {
            System.out.println(System.getProperty("user.dir") + File.separator + path + File.separator + filename);
            renameFile.delete();
            System.out.println("File moved successfully");
        } else {
            System.out.println(System.getProperty("user.dir") + File.separator + path + File.separator + filename);
            System.out.println("Failed to move the file");
        }

    }
}
