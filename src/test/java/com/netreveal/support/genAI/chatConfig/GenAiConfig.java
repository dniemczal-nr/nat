package com.netreveal.support.genAI.chatConfig;

import org.apache.commons.configuration2.Configuration;
import org.apache.commons.configuration2.builder.fluent.Configurations;
import org.apache.commons.configuration2.ex.ConfigurationException;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.File;

/**
* Class that sets configuration for the chat models.
 * e.g. @see src/test/java/com/netreveal/support/genAI/chatProviders package for better understanding
 * @author Bartosz Galazka (Poznan Office)
 */
public class GenAiConfig {
    private static final Logger logger = LogManager.getLogger();
    private Configuration config;

    private GenAiConfig(Configuration config) {
        this.config = config;
    }

    public static GenAiConfig getGenAiConfig(String configFilePath) {
        Configuration config = loadConfig(configFilePath);
        logger.info("Configuration loaded successfully from: " + configFilePath);
        return new GenAiConfig(config);
    }

    private static Configuration loadConfig(String fileName) {
        Configurations configs = new Configurations();
        try {
            return configs.properties(new File(fileName));
        } catch (ConfigurationException cex) {
            logger.error("Error reading configuration file: " + fileName, cex);
            throw new RuntimeException(cex);
        }
    }

    private String getAzureKeyCredentialName(String modelName) {
        switch (modelName) {
            case "gpt-4", "gpt-4-32k" -> {
                return "azureKeyCredential2";
            }
            case "gpt-4o" -> {
                return "azureKeyCredential1";
            }
            default -> {
                return null;
            }
        }
    }

    private String getAzureEndpointCredentialName(String modelName) {
        switch (modelName) {
            case "gpt-4", "gpt-4-32k" -> {
                return "azureEndpoint2";
            }
            case "gpt-4o" -> {
                return "azureEndpoint1";
            }
            default -> {
                return null;
            }
        }
    }

    public String getAzureApiKeyCredential(String modelName) {
        String keyCredentialName = getAzureKeyCredentialName(modelName);
        String keyCredential = config.getString(keyCredentialName, "");
        if (keyCredential == null || keyCredential.trim().isEmpty() || keyCredential.trim().equalsIgnoreCase("notset")) {
            throw new RuntimeException("apiKeyCredential NOT PASSED");
        }
        logParameter(keyCredentialName, keyCredential, "n/a");
        return keyCredential.trim();
    }

    public String getAzureApiEndpointCredential(String modelName) {
        String endpointCredentialName = getAzureEndpointCredentialName(modelName);
        String endpointCredential = config.getString(endpointCredentialName, "");
        if (endpointCredential == null || endpointCredential.trim().isEmpty() || endpointCredential.trim().equalsIgnoreCase("notset")) {
            throw new RuntimeException("endpointCredential NOT PASSED");
        }
        logParameter(endpointCredentialName, endpointCredential, "n/a");
        return endpointCredential.trim();
    }

    public String getModel(String defaultValue) {
        String model = config.getString("model", defaultValue);
        if (model == null || model.trim().isEmpty() || model.trim().equalsIgnoreCase("notset")) {
            logParameter("model", defaultValue, defaultValue);
            return defaultValue;
        }
        logParameter("model", model, defaultValue);
        return model.trim();
    }

    public double getTemperature(double defaultValue) {
        return getDoubleValue("temperature", defaultValue, 0.0, 1.0);
    }

    public int getMaxTokens(int defaultValue) {
        return getIntValue("maxTokens", defaultValue, 1, Integer.MAX_VALUE);
    }

    public double getTopP(double defaultValue) {
        return getDoubleValue("topP", defaultValue, 0.0, 1.0);
    }

    public double getFrequencyPenalty(double defaultValue) {
        return getDoubleValue("frequencyPenalty", defaultValue, -2.0, 2.0);
    }

    public double getPresencePenalty(double defaultValue) {
        return getDoubleValue("presencePenalty", defaultValue, -2.0, 2.0);
    }

    private double getDoubleValue(String key, double defaultValue, double min, double max) {
        String value = config.getString(key);
        if (value == null || value.trim().equalsIgnoreCase("notset")) {
            logParameter(key, "DEFAULT", Double.toString(defaultValue));
            return defaultValue;
        }

        try {
            double parsedValue = Double.parseDouble(value.trim());
            if (parsedValue < min || parsedValue > max) {
                logger.warn(key + " value out of range. Using default.");
                logParameter(key, "DEFAULT", Double.toString(defaultValue));
                return defaultValue;
            }
            logParameter(key, Double.toString(parsedValue), Double.toString(defaultValue));
            return parsedValue;
        } catch (NumberFormatException e) {
            logger.warn("Invalid " + key + " value in config. Using default.");
            logParameter(key, "DEFAULT", Double.toString(defaultValue));
            return defaultValue;
        }
    }

    private int getIntValue(String key, int defaultValue, int min, int max) {
        String value = config.getString(key);
        if (value == null || value.trim().equalsIgnoreCase("notset")) {
            logParameter(key, "DEFAULT", Integer.toString(defaultValue));
            return defaultValue;
        }

        try {
            int parsedValue = Integer.parseInt(value.trim());
            if (parsedValue < min || parsedValue > max) {
                logger.warn(key + " value out of range. Using default.");
                logParameter(key, "DEFAULT", Integer.toString(defaultValue));
                return defaultValue;
            }
            logParameter(key, Integer.toString(parsedValue), Integer.toString(defaultValue));
            return parsedValue;
        } catch (NumberFormatException e) {
            logger.warn("Invalid " + key + " value in config. Using default.");
            logParameter(key, "DEFAULT", Integer.toString(defaultValue));
            return defaultValue;
        }
    }

    private void logParameter(String name, String value, String defaultValue) {
        logger.info(name + ": " + value + " (Default: " + defaultValue + ")");
    }
}