package com.netreveal.support;

import org.testng.asserts.SoftAssert;

public class SoftAssertManager {
    private static final ThreadLocal<SoftAssertManager> instance = ThreadLocal.withInitial(SoftAssertManager::new);
    private final ThreadLocal<SoftAssert> softAssert = ThreadLocal.withInitial(SoftAssert::new);

    private SoftAssertManager() {
    }

    public static SoftAssertManager getInstance() {
        return instance.get();
    }

    public void assertAll() {
        softAssert.get().assertAll();
    }

    public void assertTrue(boolean condition, String message) {
        softAssert.get().assertTrue(condition, message);
    }

    public void assertEqual(String expected, String actual) {
        softAssert.get().assertEquals(expected, actual, "expected : " + expected + " but found :\n " + actual);
    }

    public void assertEqual(String expected, String actual, String message) {
        softAssert.get().assertEquals(expected, actual, message);
    }
}