package com.netreveal.support;

import java.util.ArrayList;

public interface IDatabase {
    public void setConnection();

    public void loadQueryResultSet(String query);

    public ArrayList<String> getSingleColumnValuesFromResultSet(String columnName);
}
