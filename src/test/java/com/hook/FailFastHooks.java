package com.hook;

import io.cucumber.java.After;
import io.cucumber.java.Scenario;
import io.cucumber.java.Status;
import org.testng.SkipException;

public class FailFastHooks {

    private static boolean testFailed = false;
    private static final String FAIL_FAST_ENABLED = System.getProperty("failFast", "false");

    @After(order = 0)
    public void afterStep(Scenario scenario) {
        // Check if fail-fast is enabled
        if (!"true".equalsIgnoreCase(FAIL_FAST_ENABLED)) {
            return;
        }

        // If any previous test failed, skip this one
        if (testFailed) {
            throw new SkipException("Skipping test - previous test failed (fail-fast mode)");
        }

        // Check if current scenario failed
        if (scenario.isFailed()) {
            testFailed = true;
            System.err.println("❌ TEST FAILED - STOPPING ALL TESTS (Fail-Fast Mode)");
            System.err.println("Failed Scenario: " + scenario.getName());
            System.err.println("Feature: " + scenario.getUri());

            // Force immediate exit
            throw new RuntimeException("Test failed - stopping execution immediately (fail-fast mode)");
        }
    }

    // Reset flag before all tests
    @io.cucumber.java.Before(order = Integer.MAX_VALUE)
    public void resetFailureFlag() {
        if ("true".equalsIgnoreCase(FAIL_FAST_ENABLED)) {
            testFailed = false;
        }
    }
}