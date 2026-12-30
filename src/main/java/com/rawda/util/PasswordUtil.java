package com.rawda.util;

import org.mindrot.jbcrypt.BCrypt;

public class PasswordUtil {

    public static String hashPassword(String plainPassword) {
        return BCrypt.hashpw(plainPassword, BCrypt.gensalt(10));
    }

    public static boolean verifyPassword(String plainPassword, String hashedPassword) {
        if (plainPassword == null || hashedPassword == null) {
            return false;
        }
        return BCrypt.checkpw(plainPassword, hashedPassword);
    }

    // Run once to generate valid BCrypt seed SQL for user_account
    public static void main(String[] args) {
        String userHash = hashPassword("User123!");
        String modHash = hashPassword("Mod123!");
        System.out.println("INSERT INTO user_account (full_name, email, password_hash, role, moderator_level) VALUES");
        System.out.println("('Ahmad User', 'user@rawda.my', '" + userHash + "', 'PLATFORM_USER', NULL),");
        System.out.println("('Ustaz Moderator', 'mod@rawda.my', '" + modHash + "', 'CONTENT_MODERATOR', 'STANDARD');");
    }
}
