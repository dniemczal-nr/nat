package com.netreveal.pages;

import org.openqa.selenium.By;

public class LoginQuicknavHelperPage extends CommonNetRevealPage<LoginQuicknavHelperPage> {
    public static LoginQuicknavHelperPage initMyTempPage() {
        return new LoginQuicknavHelperPage();
    }
    
    public void searchAllAlerts() {
        driver.findElement(By.id("forms-text-field-username")).sendKeys("admin");
        driver.findElement(By.id("forms-text-field-password")).sendKeys("password");
        driver.findElement(By.xpath("//button[text()='Login']")).click();
        driver.get(driver.findElement(By.xpath("//*[@id=\"menu-item_group_work_path_menu-item_all_alerts_path\"]/a")).getAttribute("href"));
        if (driver.findElement(By.id("Search_spanicon")).getText().equals("Search")) {
            System.out.println("success peaches!");
        }
    }
}
