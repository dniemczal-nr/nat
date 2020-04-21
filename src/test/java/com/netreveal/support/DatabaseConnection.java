package com.netreveal.support;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.concurrent.TimeUnit;

import static com.util.Config.*;

public class DatabaseConnection {

    private static HikariConfig config = new HikariConfig();
    private static HikariDataSource dataSource;

    static {
        config.setConnectionTimeout(TimeUnit.MINUTES.toMillis(1));
        config.setJdbcUrl("jdbc:oracle:thin:@10.222.21.108:1521:ORCLCDB");
        config.setUsername("C##NORDEA_UPGR_04");
        config.setPassword("NORDEA_UPGR");
        config.setDriverClassName("oracle.jdbc.OracleDriver");
        dataSource = new HikariDataSource(config);
    }

    static Connection getConnection() throws SQLException {
        return dataSource.getConnection();
    }
}