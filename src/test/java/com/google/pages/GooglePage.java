package com.google.pages;

import com.frameworkium.core.ui.pages.BasePage;
import io.qameta.allure.Step;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.How;

public class GooglePage extends BasePage<GooglePage> {


    @FindBy(name = "q")
    private WebElement searchField;

    public static GooglePage open() {
        return new GooglePage().get("https://www.google.com");
    }

    public void search(String query) {
        searchField.sendKeys(query + Keys.ENTER);
    }

    public String getInfoHeaderText() {
        return getTitle().toLowerCase().split("-")[0];
    }
}
