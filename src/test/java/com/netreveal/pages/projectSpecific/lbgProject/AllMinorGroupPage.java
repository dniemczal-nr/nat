package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;

import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;

public class AllMinorGroupPage extends CommonNetRevealPage<HomePage> {



        @FindBy(name = "MINORGROUP_NAME")
        public static WebElement inputName;
        @FindBy(name = "MINORGROUP_IDENTIFIER")
        public static WebElement inputMinorGroupId;
        @FindBy(name = "DESCRIPTION")
        public static WebElement inputDescription;
        @FindBy(name = "allMinor.CREATED_BY")
        public static WebElement input_CreatedBy;
        @FindBy(name = "allMinor.ASSIGNED_TO")
        public static WebElement inputAssignedTo;
        @FindBy(name = "INVESTIGATION_LENGTH_FROM")
        public static WebElement inputAgeFrom;
        @FindBy(name = "INVESTIGATION_LENGTH_TO")
        public static WebElement inputAgeTo;
        @FindBy(name = "CLOSED_TIMESTAMP_FROM")
        public static WebElement inputClosedFrom;
        @FindBy(name = "CLOSED_TIMESTAMP_TO")
        public static WebElement inputClosedTo;

        //dropdown
        @FindBy(name = "STATUS_CODE")
        public static WebElement dropdownMinorGroupStatus;
        @FindBy(name = "DOMAIN_ID")
        public static WebElement dropdownTypeSubType;
        @FindBy(name = "ORG_UNIT_ID")
        public static WebElement dropdownOrgUnit;
        @FindBy(name = "RISK")
        public static WebElement dropdownRisk;
        @FindBy(name = "PRIORITY")
        public static WebElement dropdown_Priority;
        @FindBy(name = "RANGE_NAME")
        public static WebElement dropdownNumberOfCases;

        //button
        @FindBy(id = "clear_spanicon")
        public static WebElement buttonClear;
        @FindBy(id = "Search_spanicon")
        public static WebElement buttonSearch;
        @FindBy(xpath = "//a[text()='Next']")
        public static WebElement button_Next;
        @FindBy(xpath = "//span[text()='Cases']/img")
        public static WebElement imgButtonCases;
        @FindBy(xpath = "//img[@alt='Link another Case to this Minor Group']")
        public static WebElement imgButtonLinkCaseToMinorGroup;

        //table
        //All minor group search result table
        @FindBy(xpath = "//td[contains(@class,'Name')]/a")
        public static WebElement tableColumnName;
        @FindBy(xpath = "//td[contains(@class,'Status')]")
        public static WebElement tableColumnStatus;
        @FindBy(xpath = "//td[contains(@class,'TypeSubType')]")
        public static WebElement tableColumnTypeSubType;
        @FindBy(xpath = "//td[contains(@class,'NumCases')]")
        public static WebElement tableColumnNoOfCases;
        @FindBy(xpath = "//td[contains(@class,'AssignedTo')]")
        public static WebElement tableColumnAssignedTo;
        @FindBy(xpath = "//td[contains(@class,'InvestigationLength')]")
        public static WebElement tableColumnMinorGroupAge;
        @FindBy(xpath = "//td[contains(@class,'DueDate')]")
        public static WebElement table_column_Due_Date;
        @FindBy(xpath = "//td[contains(@class,'Orgunit')]")
        public static WebElement tableColumnOrgUnit;

        //MinorGroup Linked Cases table
        @FindBy(xpath = "//td[contains(@class,'NAME')]")
        public static WebElement table_column_Case_Name;
        @FindBy(xpath = "//td[contains(@class,'CASE_IDENTIFIER')]")
        public static WebElement tableColumnCaseId;
        @FindBy(xpath = "//td[contains(@class,'UNLINK_IMG_SRC')]")
        public static WebElement tableColumnUnlink;

        //label
        @FindBy(xpath = "//span[contains(@class,'Identifier') and contains(@class,'Right')]")
        public static WebElement labelIdentifier;
        @FindBy(xpath = "//span[contains(@class,'ClosedOn') and contains(@class,'Right') ]")
        public static WebElement labelClosedOn;
}
