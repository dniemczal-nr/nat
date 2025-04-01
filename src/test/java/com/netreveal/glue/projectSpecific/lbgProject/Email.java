package com.netreveal.glue.projectSpecific.lbgProject;


import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;
import java.util.concurrent.TimeUnit;
import org.junit.Assert;
import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;
import com.netreveal.glue.projectSpecific.lbgProject.commonFunctions.Common;
import com.netreveal.pages.projectSpecific.lbgProject.*;
import com.netreveal.glue.projectSpecific.lbgProject.reusable.*;
import io.cucumber.java.en.Given;

public  class Email extends Common {
    WebDriver driver = getDriver();

    public Email() throws IOException {
        super();
        // TODO Auto-generated constructor stub
    }

    @Given("^Launch mailbox$")
    public void launchMailbox() throws Throwable {
        driver.manage().timeouts().pageLoadTimeout(30, TimeUnit.SECONDS);//Webpage
        driver.manage().timeouts().implicitlyWait(10, TimeUnit.SECONDS);
        Thread.sleep(3000);
        driver.get("https://excaiv0004.IAGLOBAL.LLOYDSTSB.COM/Owa");
        Thread.sleep(3000);
        driver.findElement(By.xpath("//*[@id=\"details-button\"]")).click();
        driver.findElement(By.xpath("//*[@id=\"proceed-link\"]")).click();
        driver.get("https://SRVAPPNGTMNCA02:S7sbMoevJC+2Hm@excaiv0004.iaglobal.lloydstsb.com/Owa");
        Element.click(EmailPage.settings, "Settings");
        Thread.sleep(3000);
        Element.click(EmailPage.displaySettings, "Display Settings");
        Thread.sleep(3000);
        Element.click(EmailPage.readingPane, "Reading Pane");
        Thread.sleep(3000);
        Element.click(EmailPage.letMeSelectMessage, "let me select message");
        Thread.sleep(3000);
        Element.click(EmailPage.selectFirstMessage, "select first message");
        Thread.sleep(3000);
        Element.click(EmailPage.cancel, "cancel");
        Thread.sleep(3000);
        Element.click(EmailPage.download, "download");
        Thread.sleep(3000);
        String txt = Element.getText(EmailPage.subjectName);
        Thread.sleep(6000);
        String readLine;
        String line = null ;
        StringBuffer sb = new StringBuffer();
        FileReader f = new FileReader("C:\\Users\\8776496\\Downloads\\" + txt) ;
        BufferedReader br = new BufferedReader(f);
        while ((readLine = br.readLine()) != null) {
            line = readLine;
            sb.append(line);
        }
        Assert.assertTrue(sb.toString().contains(Constants.disclosureId));
    }

    @Given("^Launch mailbox for sending approved disclosure file$")
    public void launchMailboxForSendingApprovedDisclosureFile() throws Throwable {
        driver.manage().timeouts().pageLoadTimeout(30, TimeUnit.SECONDS);//Webpage
        driver.manage().timeouts().implicitlyWait(10, TimeUnit.SECONDS);
        Thread.sleep(3000);
        driver.get("https://excaiv0004.IAGLOBAL.LLOYDSTSB.COM/Owa");
        Thread.sleep(3000);
        driver.findElement(By.xpath("//*[@id=\"details-button\"]")).click();
        driver.findElement(By.xpath("//*[@id=\"proceed-link\"]")).click();
        driver.get("https://SRVAPPNGTMNCA02:S7sbMoevJC+2Hm@excaiv0004.iaglobal.lloydstsb.com/Owa");
        Element.click(EmailPage.settings, "Settings");
        Thread.sleep(3000);
        Element.click(EmailPage.displaySettings, "Display Settings");
        Thread.sleep(3000);
        Element.click(EmailPage.readingPane, "Reading Pane");
        Thread.sleep(3000);
        Element.click(EmailPage.letMeSelectMessage, "let me select message");
        Thread.sleep(3000);
        Element.click(EmailPage.selectFirstMessage, "select first message");
        Thread.sleep(3000);
        Element.click(EmailPage.cancel, "cancel");
        Thread.sleep(3000);
        Element.click(EmailPage.download, "download");
        Thread.sleep(3000);
        String txt = Element.getText(EmailPage.subjectName);
        Thread.sleep(6000);
        String readLine;
        String line = null;
        StringBuffer sb = new StringBuffer();
        FileReader f = new FileReader("C:\\Users\\8776496\\Downloads\\" + txt) ;
        BufferedReader br = new BufferedReader(f);
        while ((readLine = br.readLine()) != null) {
            line = readLine;
            sb.append(line);
        }
        Assert.assertTrue(sb.toString().contains(Constants.disclosureId));
    }
}