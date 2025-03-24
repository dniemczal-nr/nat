package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
//import org.openqa.selenium.By;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;

public class EmailPage extends CommonNetRevealPage<HomePage> {

    @FindBy(xpath = "//*[@title=\"Settings\"]")
    public static WebElement Settings;

    @FindBy(xpath = "//*[@aria-label=\"Display settings\"]")
    public static WebElement DisplaySettings;

    @FindBy(xpath = "//*[@id='_ariaId_233']")
    public static WebElement ReadingPane;

    @FindBy(xpath = "//*[@aria-label='Let me select the message']")
    public static WebElement let_me_select_message;

    @FindBy(xpath = "//*[@aria-label='Select the first message in the list']")
    public static WebElement select_first_message;

    @FindBy(xpath = "//*[@id='_ariaId_230']")
    public static WebElement cancel;

    @FindBy(xpath = "//*[@class=\"image _az_w owaimg csimg image-r_txt-png\"]")
    public static WebElement download;

    @FindBy(xpath = "//*[@class=\"_lv_01 lvHighlightSubjectClass lvHighlightAllClass\"]")
    public static WebElement subject_name;
}
