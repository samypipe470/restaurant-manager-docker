package com.restaurant.manager;

/**
 * Simple health check para Docker HEALTHCHECK
 */
public class HealthCheck {
    public static void main(String[] args) {
        System.out.println("Health check: OK");
        System.exit(0);
    }
}
