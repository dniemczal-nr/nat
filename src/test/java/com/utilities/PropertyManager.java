package com.utilities;

import java.io.FileInputStream;
import java.io.IOException;
import java.util.Properties;

public class PropertyManager {

    private static PropertyManager instance;
    private static final Object lock = new Object();
    private String urlV61;
    private String urlV76;
    private String urlDefault;

    public static PropertyManager getInstance() {
        if (instance == null) {
            synchronized (lock) {
                instance = new PropertyManager();
                instance.loadData();
            }
        }
        return instance;
    }

    private void loadData() {
        Properties prop = new Properties();
        String propertyFilePath = "src/test/resources/config/environment.properties";

        try {
            prop.load(new FileInputStream(propertyFilePath));
        } catch (IOException e) {
            System.out.println("Environment properties file cannot be found");
        }

        urlV61 = prop.getProperty("urlV6.1");
        urlV76 = prop.getProperty("urlV7.6");
        urlDefault = prop.getProperty("urlDefault");
    }

    public String getUrlV76() {
        return urlV76;
    }

    public String getUrlV61() {
        return urlV61;
    }

    public String getUrlDefault() {
        return urlDefault;
    }

}
