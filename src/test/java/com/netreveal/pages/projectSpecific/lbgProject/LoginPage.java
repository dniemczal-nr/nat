package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
//import org.openqa.selenium.By;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;

public class LoginPage extends CommonNetRevealPage<HomePage> {


        @FindBy(name = "username")
        public static WebElement username;

        @FindBy(name = "password")
        public static WebElement password;

        @FindBy(xpath = "//*[@id='loginForm']/button")
        public static WebElement submit;

        @FindBy(xpath = "//h1")
        public static WebElement header_text;

        @FindBy(id = "content")
        public static WebElement logout_text;




}
