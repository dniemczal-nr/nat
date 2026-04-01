package com.netreveal.support;

import org.testng.asserts.SoftAssert;

public class SoftAssertManager {
    private static SoftAssertManager instance;
    private SoftAssert softAssert;

    private SoftAssertManager() {
        softAssert = new org.testng.asserts.SoftAssert();
    }

    public static SoftAssertManager getInstance() {
        if (instance == null) {
            instance = new SoftAssertManager();
        }
        return instance;
    }

    public void assertAll() {
        softAssert.assertAll();
    }

    // Example method to add a soft assertion
    public void assertTrue(boolean condition, String message) {
        softAssert.assertTrue(condition, message);
    }

    public void assertEqual(String expected,String actual) {
        softAssert.assertEquals(expected,actual, "expected : " + expected + " but found :\n " + actual);
    }

    public void assertEqual(String expected, String actual, String message) {
        softAssert.assertEquals(expected, actual, message);
    }
}