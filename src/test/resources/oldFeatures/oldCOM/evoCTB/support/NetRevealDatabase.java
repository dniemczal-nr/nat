package com.evoCTB.support;

import com.evoCTB.pages.CommonEvoCTBPage;
import com.util.Config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;

public class NetRevealDatabase extends CommonEvoCTBPage<EvoCTBDatabase> {
    public static EvoCTBDatabase initNetRevealDatabase() {
        return new EvoCTBDatabase().get();
    }

    public void loadDbDriver() {
        try {
            Class.forName(Config.getDBDriverName());
        } catch (Exception e) {
            System.out.println("Error loadDbDriver");
            ErrHandler.handleErr(e);
        }
    }

    public void executeSql(String[] a) {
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
}