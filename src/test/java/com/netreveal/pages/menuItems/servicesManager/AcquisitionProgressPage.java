package com.netreveal.pages.menuItems.servicesManager;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;

public class AcquisitionProgressPage extends CommonNetRevealPage<AcquisitionProgressPage> {
    public static AcquisitionProgressPage initAcquisitionProgressPage() {
        return new AcquisitionProgressPage().get();
    }

    @FindBy(xpath = "//td[contains(@class, 'endofday')]//span")
    private WebElement endOfDay;

    public void storeEndOfDay() {
        scenarioDataContainer.putValue("endofday", endOfDay.getText());
    }

    public String incrementDateByOne() {
        String date = scenarioDataContainer.getValue("CURRENTDAY");
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyyMMdd");
        try {
            LocalDate localDate = LocalDate.parse(date, formatter);
            LocalDate incrementedDate = localDate.plusDays(1);
            return incrementedDate.format(formatter);
        } catch (DateTimeParseException e) {
            throw new DateTimeParseException("Invalid date format: " + date, date, 0);
        }
    }
}

