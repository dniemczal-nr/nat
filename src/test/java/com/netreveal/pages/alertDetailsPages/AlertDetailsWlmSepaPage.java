package com.netreveal.pages.alertDetailsPages;

import org.openqa.selenium.WebElement;

import java.util.List;

public class AlertDetailsWlmSepaPage extends AlertDetailsPage<AlertDetailsWlmSepaPage> {

    public static AlertDetailsWlmSepaPage initAlertDetailsWlmSepaPage() {
        return new AlertDetailsWlmSepaPage().get();
    }

    @Override
    public void addNote(String note) {
    }

    @Override
    public boolean isButtonOnToolbarVisible(String buttonName) {
        return false;
    }

    @Override
    public boolean isTabPresent(String tabName) {
        return false;
    }

    @Override
    public boolean isElementPresent(String element) {
        return false;
    }

    @Override
    public boolean findProvidedNotesText(String text) {
        return false;
    }

    @Override
    public List<WebElement> getRelatedAlerts() {
        return null;
    }

    @Override
    public String getAlertsId() {
        return null;
    }

    @Override
    public String getAlertsStatus() {
        return null;
    }

    @Override
    public String getAssignedToValue() {
        return null;
    }

    @Override
    public void openTab(String tabName) {
    }

    @Override
    public void maximizeSection(String section) {
    }

    @Override
    public void openAlertsCase() {
    }
}