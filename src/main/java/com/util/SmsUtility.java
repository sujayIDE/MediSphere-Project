package com.util;

import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

public class SmsUtility {

    // 🔁 Replace this with your actual Fast2SMS API key
    private static final String API_KEY = "qyTZw3XpJOQH4a9FkzxiLo8VubremKlsPh5gWjvIDcEBYUAt26yAsF2TLeGzraBtl4o6kDJSPv8MCKE9";

    public static void sendSMS(String phoneNumber, String message) {
        try {
            String encodedMessage = URLEncoder.encode(message, StandardCharsets.UTF_8.toString());

            String postData = "authorization=" + API_KEY
                    + "&sender_id=FSTSMS"
                    + "&message=" + encodedMessage
                    + "&language=english&route=p"
                    + "&numbers=" + phoneNumber;

            URL url = new URL("https://www.fast2sms.com/dev/bulkV2");
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();

            conn.setDoOutput(true);
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");

            try (OutputStream os = conn.getOutputStream()) {
                os.write(postData.getBytes(StandardCharsets.UTF_8));
                os.flush();
            }

            int responseCode = conn.getResponseCode();
            if (responseCode == 200) {
                System.out.println("✅ SMS sent to " + phoneNumber);
            } else {
                System.out.println("❌ Failed to send SMS. Code: " + responseCode);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
