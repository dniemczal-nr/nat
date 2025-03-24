package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
//import org.openqa.selenium.By;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;

public class MinorGroupPage extends CommonNetRevealPage<HomePage> {

        @FindBy(name = "NAME")
        public static WebElement input_Name;

        // button
        @FindBy(xpath = "//span[text()='Save']")
        public static WebElement button_Save;

        @FindBy(xpath = "//a[contains(@class,'disabled')]/span[text()='Save']")
        public static WebElement button_Save_Disabled;

        @FindBy(xpath = "//*[text()='Assign (Single Action)']")
        public static WebElement button_Assign;

        @FindBy(xpath = "//*[text()='Close']")
        public static WebElement button_Close;

        @FindBy(xpath = "//input[contains(@name,'check')]")
        public static WebElement table_column_checkBox;

        @FindBy(xpath = "//td[contains(@class,'Name')]/a")
        public static WebElement tablecell_MinorGroupName;

        @FindBy(xpath = "//img[@alt='Assign Minor Group']")
        public static WebElement button_Mass_Assign;

        @FindBy(xpath = "//a[contains(@class,'disabled')]/span[text()='Assign']")
        public static WebElement button_Mass_Assign_disabled;
    }
