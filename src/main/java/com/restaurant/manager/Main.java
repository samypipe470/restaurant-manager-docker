package com.restaurant.manager;

import java.sql.SQLException;

public class Main {
    public static void main(String[] args) {
        System.out.println("=== Restaurant Manager ===");
        System.out.println("Versión: 1.0.1");
        System.out.println();

        // Test database connection
        try {
            DatabaseConnection.testConnection();
        } catch (SQLException e) {

            System.err.println("X Falla crítica al conectar a la base de datos:");
            System.err.println(e.getMessage());
            System.exit(1);
        }

        System.out.println();


        Restaurant restaurant = new Restaurant("La Pizzeria");
        restaurant.addMenuItem("Pizza Margherita", 12.99);
        restaurant.addMenuItem("Pasta Carbonara", 10.50);
        System.out.println(restaurant.getStatistics());
    }
}