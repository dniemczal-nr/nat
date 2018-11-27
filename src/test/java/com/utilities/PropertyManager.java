package com.utilities;

import java.io.FileInputStream;
import java.io.IOException;
import java.util.Properties;

//**********************************************************************************************************
//Author: Onur Baskirt
//Description: PropertyManager class reads global configurations and use them during test execution.
//**********************************************************************************************************
public class PropertyManager {

    private static PropertyManager instance;
    private static final Object lock = new Object();
    private String urlV61;
    private String urlV76;
    private String urlDefault;
    //private String propertyFilePath = "../resources/config/environment.properties";
    private String propertyFilePath = "src/test/resources/config/environment.properties";
    private static String username;
    private static String password;


    //Create a Singleton instance. We need only one instance of Property Manager.
    public static PropertyManager getInstance() {
        if (instance == null) {
            synchronized (lock) {

                instance = new PropertyManager();
                instance.loadData();
            }
        }
        return instance;
    }

    //Get all configuration data and assign to related fields.
    private void loadData() {
        //Declare a properties object
        Properties prop = new Properties();

        //Read configuration.properties file
        try {
            prop.load(new FileInputStream(propertyFilePath));
            //prop.load(this.getClass().getClassLoader().getResourceAsStream("environment.properties"));
        } catch (IOException e) {
            System.out.println("Configuration properties file cannot be found");
        }

        //Get properties from configuration.properties
        username = prop.getProperty("username");
        password = prop.getProperty("password");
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

    public String username() {
        return username;
    }

    public String password() {
        return password;
    }
}
