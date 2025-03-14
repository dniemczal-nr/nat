package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;

public class EmployeesPage extends CommonNetRevealPage<HomePage> {

        //inputs
        @FindBy(name = "EMPLOYEE_ID")
        public static WebElement inputEmployeeId;

        //button
        @FindBy(id = "Search_spanicon")
        public static WebElement buttonSearch;

        @FindBy(id = "clear_spanicon")
        public static WebElement buttonClear;

        //table
        @FindBy(xpath = "//td[contains(@class,'SELECT_EMPLOYEE')]/a")
        public static WebElement tableSelectEmployee;
}
