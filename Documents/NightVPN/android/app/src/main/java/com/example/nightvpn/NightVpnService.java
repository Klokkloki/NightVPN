package com.example.nightvpn;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Intent;
import android.net.VpnService;
import android.os.Build;
import android.os.IBinder;
import android.os.ParcelFileDescriptor;
import android.util.Log;
import androidx.core.app.NotificationCompat;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.net.InetSocketAddress;
import java.nio.ByteBuffer;
import java.nio.channels.DatagramChannel;

public class NightVpnService extends android.net.VpnService {
    private static final String TAG = "NightVPN";
    private static final String CHANNEL_ID = "VPN_SERVICE_CHANNEL";
    private static final int NOTIFICATION_ID = 1;
    
    private ParcelFileDescriptor vpnInterface;
    private static boolean isRunning = false;
    private Thread vpnThread;
    
    // VPN Configuration
    private String serverAddress;
    private int serverPort;
    private String protocol;
    private String username;
    private String password;
    
    @Override
    public void onCreate() {
        super.onCreate();
        createNotificationChannel();
        Log.d(TAG, "VPN Service created");
    }
    
    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        if (intent != null) {
            String action = intent.getAction();
            
            if ("START_VPN".equals(action)) {
                // Get VPN configuration from intent
                serverAddress = intent.getStringExtra("server_address");
                serverPort = intent.getIntExtra("server_port", 1194);
                protocol = intent.getStringExtra("protocol");
                username = intent.getStringExtra("username");
                password = intent.getStringExtra("password");
                
                startVpn();
            } else if ("STOP_VPN".equals(action)) {
                stopVpn();
            }
        }
        
        return START_STICKY;
    }
    
    @Override
    public void onDestroy() {
        super.onDestroy();
        stopVpn();
        Log.d(TAG, "VPN Service destroyed");
    }
    
    @Override
    public IBinder onBind(Intent intent) {
        return null;
    }
    
    private void createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            NotificationChannel channel = new NotificationChannel(
                CHANNEL_ID,
                "VPN Service",
                NotificationManager.IMPORTANCE_LOW
            );
            channel.setDescription("NightVPN Service");
            
            NotificationManager manager = getSystemService(NotificationManager.class);
            manager.createNotificationChannel(channel);
        }
    }
    
    private void startVpn() {
        if (isRunning) {
            Log.w(TAG, "VPN is already running");
            return;
        }
        
        try {
            // Create VPN interface
            Builder builder = new Builder();
            vpnInterface = builder
                .setSession("NightVPN")
                .addAddress("10.0.0.2", 32)
                .addDnsServer("8.8.8.8")
                .addDnsServer("8.8.4.4")
                .addRoute("0.0.0.0", 0)
                .establish();
            
            if (vpnInterface != null) {
                isRunning = true;
                startForeground(NOTIFICATION_ID, createNotification());
                
                // Start VPN thread
                vpnThread = new Thread(this::runVpn);
                vpnThread.start();
                
                Log.d(TAG, "VPN started successfully");
            } else {
                Log.e(TAG, "Failed to establish VPN interface");
            }
        } catch (Exception e) {
            Log.e(TAG, "Error starting VPN: " + e.getMessage());
        }
    }
    
    private void stopVpn() {
        if (!isRunning) {
            return;
        }
        
        isRunning = false;
        
        try {
            if (vpnInterface != null) {
                vpnInterface.close();
                vpnInterface = null;
            }
            
            if (vpnThread != null) {
                vpnThread.interrupt();
                vpnThread = null;
            }
            
            stopForeground(true);
            stopSelf();
            
            Log.d(TAG, "VPN stopped");
        } catch (Exception e) {
            Log.e(TAG, "Error stopping VPN: " + e.getMessage());
        }
    }
    
    // Static method to check if VPN is running
    public static boolean isVpnRunning() {
        return isRunning;
    }
    
    private void runVpn() {
        try {
            FileInputStream in = new FileInputStream(vpnInterface.getFileDescriptor());
            FileOutputStream out = new FileOutputStream(vpnInterface.getFileDescriptor());
            
            // Create UDP socket for VPN communication
            DatagramChannel tunnel = DatagramChannel.open();
            tunnel.connect(new InetSocketAddress(serverAddress, serverPort));
            tunnel.configureBlocking(false);
            
            ByteBuffer packet = ByteBuffer.allocate(32767);
            
            while (isRunning) {
                // Read from VPN interface
                int length = in.read(packet.array());
                if (length > 0) {
                    packet.limit(length);
                    tunnel.write(packet);
                    packet.clear();
                }
                
                // Read from tunnel
                length = tunnel.read(packet);
                if (length > 0) {
                    packet.limit(length);
                    out.write(packet.array(), 0, length);
                    packet.clear();
                }
                
                Thread.sleep(10); // Small delay to prevent busy waiting
            }
            
            tunnel.close();
        } catch (Exception e) {
            Log.e(TAG, "Error in VPN thread: " + e.getMessage());
        }
    }
    
    private Notification createNotification() {
        Intent notificationIntent = new Intent(this, MainActivity.class);
        PendingIntent pendingIntent = PendingIntent.getActivity(
            this, 0, notificationIntent, PendingIntent.FLAG_IMMUTABLE
        );
        
        return new NotificationCompat.Builder(this, CHANNEL_ID)
            .setContentTitle("NightVPN")
            .setContentText("VPN is connected")
            .setSmallIcon(android.R.drawable.ic_dialog_info)
            .setContentIntent(pendingIntent)
            .setOngoing(true)
            .build();
    }
}
