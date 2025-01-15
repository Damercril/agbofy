package com.neiba.tech.core.noSql;

import com.rethinkdb.RethinkDB;
import com.rethinkdb.net.Connection;


public class RethinkDBConnectionFactory {
    private String host;
    private int port;
    private String user;
    private String password;

    public RethinkDBConnectionFactory(String host, int port, String user, String password) {
        this.host = host;
        this.password = password;
        this.user = user;
        this.port = port;
        System.out.println("-----------------------------------------");
        System.out.println("----    RethinkDBConnectionFactory    ---");
        System.out.println("----                                  ---");
        System.out.println("----       host = " + host);
        System.out.println("----       port = " + port);
        System.out.println("----       user = " + user);
        System.out.println("----       password = " + password);
        System.out.println("----                                  ---");
        System.out.println("-----------------------------------------");
    }

    public Connection createConnection() {
        try {
            return RethinkDB.r.connection().hostname(host).port(port).user(user, password).connect();
        } catch (Exception ex) {
            System.out.println("-----------------------------------------");
            System.out.println("----                                    ---");
            System.out.println(ex.getMessage());
            System.out.println(ex.getLocalizedMessage());
            System.out.println("----                                    ---");
            System.out.println("-----------------------------------------");
            throw ex;
        }
    }
}
