package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class HomePage extends CommonNetRevealPage<HomePage> {

    @FindBy(xpath = "//table[contains(@id, 'Tasks')]//tr[not(contains(@id, 'Header'))]")
    private List<WebElement> listedTasks;

    @FindBy(xpath = "//table[contains(@id, 'Tasks')]")
    private WebElement earliestTaskTable;

    public static HomePage initHomePage() {
        return new HomePage().get();
    }

    public int getAmountOfListedTasks() {
        waits.waitForElementVisibility(earliestTaskTable);
        return listedTasks.size();
    }
}
