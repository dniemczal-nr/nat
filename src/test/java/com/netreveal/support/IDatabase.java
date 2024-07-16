package com.netreveal.support;

import java.sql.SQLException;
import java.util.ArrayList;

public interface IDatabase {
    public void setConnection() throws SQLException;

    public void loadQueryResultSet(String query);

    public ArrayList<String> getSingleColumnValuesFromResultSet(String columnName);
}
