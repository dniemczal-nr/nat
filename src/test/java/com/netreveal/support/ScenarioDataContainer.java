package com.netreveal.support;

import com.netreveal.support.pages.AlertCheckEntry;
import com.netreveal.support.pages.User;
import io.restassured.response.Response;

import java.util.*;

public class ScenarioDataContainer {
    private static ScenarioDataContainer instance;

    public static ScenarioDataContainer getInstance() {
        if (instance == null) {
            instance = new ScenarioDataContainer();
        }
        return instance;
    }

    private ScenarioDataContainer() {
    }

    private HashMap<String, String> valueContainer = new HashMap<>();
    private HashMap<String, LinkedHashMap<String, LinkedHashMap<String, String>>> mapsContainer = new LinkedHashMap<>();
    private HashMap<String, List<String>> listContainer = new HashMap<>();
    private List<User> userList = new ArrayList<>();
    private List<AlertCheckEntry> alertCheckEntryList = new ArrayList<>();
    private List<Map<String, String>> listOfMaps = new ArrayList<>();
    private Map<String, Map<String, String>> mapOfMaps = new HashMap<>();
    private Map<String, String> map = new LinkedHashMap<>();
    private StringBuilder testFinalMessage = new StringBuilder();
    private Map<String, Response> responseContainer = new HashMap<>();

    public void putValue(String key, String value) {
        Thread currentThread = Thread.currentThread();
        valueContainer.put(key + currentThread.getId(), value);
    }

    public String getTestFinalMessage() {
        return testFinalMessage.toString();
    }

    public void appendToTestFinalMessage(String messageToAppend) {
        testFinalMessage.append("\n").append(messageToAppend);
    }

    public void appendToTestFinalMessage(StringBuilder messageToAppend) {
        testFinalMessage.append("\n").append(messageToAppend);
    }

    public String getValue(String key) {
        Thread currentThread = Thread.currentThread();
        return valueContainer.get(key + currentThread.getId());
    }

    public void putUsers(List<User> userList) {
        this.userList = userList;
    }

    public List<User> getUsers() {
        return userList;
    }

    public void putAlertCheckEntries(List<AlertCheckEntry> alertCheckEntryList) {
        this.alertCheckEntryList = alertCheckEntryList;
    }

    public List<AlertCheckEntry> getAlertCheckEntries() {
        return alertCheckEntryList;
    }

    public void putMapOfMaps(String mapName, LinkedHashMap<String, LinkedHashMap<String, String>> mapOfMaps) {
        mapsContainer.put(mapName, mapOfMaps);
    }

    public LinkedHashMap<String, LinkedHashMap<String, String>> getMapOfMaps(String mapName) {
        return mapsContainer.get(mapName);
    }

    public List<Map<String, String>> getListOfMaps() {
        return listOfMaps;
    }

    public void putListOfMaps(List<Map<String, String>> listOfMaps) {
        this.listOfMaps = listOfMaps;
    }

    public Map<String, String> getMap() {
        return this.map;
    }

    public void putMap(Map<String, String> map) {
        this.map = map;
    }

    public void putList(String listName, List<String> list) {
        listContainer.put(listName, list);
    }

    public List<String> getList(String listName) {
        return listContainer.get(listName);
    }

    public void putRestAssuredResponse(String key, Response response) {
        responseContainer.put(key, response);
    }

    public Response getRestAssuredResponse(String key) {
        return responseContainer.get(key);
    }

    public void clear() {
        valueContainer.clear();
        mapsContainer.clear();
        listContainer.clear();
        userList.clear();
        alertCheckEntryList.clear();
        listOfMaps.clear();
        mapOfMaps.clear();
        map.clear();
        testFinalMessage.setLength(0);
        responseContainer.clear();
    }
}