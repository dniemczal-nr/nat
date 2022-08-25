package com.netreveal.support;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.Config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;

public class NetRevealDatabase extends CommonNetRevealPage<NetRevealDatabase> {
    public static NetRevealDatabase initNetRevealDatabase() {
        return new NetRevealDatabase().get();
    }

    public void loadDbDriver() {
        try {
            Class.forName(Config.getDBDriverName());
        } catch (Exception e) {
            System.out.println("Error loadDbDriver");
            ErrHandler.handleErr(e);
        }
    }

    public void executeSqlUpdateQuery(String[] a) {
        loadDbDriver();
        try {
            Connection connection = DriverManager.getConnection(Config.getDBConnectString(), Config.getDBUserName(),
                    Config.getDBPassword());
            Statement statement = connection.createStatement();
            for (int i = 0; i < a.length; i++) {
                statement.executeUpdate(a[i]);
            }
            connection.close();
        } catch (Exception e) {
            ErrHandler.handleErr(e);
        }
    }

    public ArrayList<String> getSingleColumnValuesExecutingSelectQuery(String query, String columnName) {
        loadDbDriver();
        ArrayList<String> resultList = new ArrayList<String>();
        try {
            Connection connection = DriverManager.getConnection(Config.getDBConnectString(), Config.getDBUserName(),
                    Config.getDBPassword());
            Statement statement = connection.createStatement();
            ResultSet result = statement.executeQuery(query);
            while (result.next()) {
                resultList.add(result.getString(columnName));
            }
            connection.close();
        } catch (Exception e) {
            ErrHandler.handleErr(e);
        }
        return resultList;
    }
}