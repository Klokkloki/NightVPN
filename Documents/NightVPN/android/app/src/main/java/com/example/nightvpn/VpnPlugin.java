package com.example.nightvpn;

import android.content.Intent;
import android.content.Context;
import android.util.Log;
import androidx.annotation.NonNull;
import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.MethodCallHandler;
import io.flutter.plugin.common.MethodChannel.Result;

public class VpnPlugin implements FlutterPlugin, MethodCallHandler {
    private static final String CHANNEL_NAME = "nightvpn/vpn";
    private static final String TAG = "VpnPlugin";
    
    private MethodChannel channel;
    private Context context;
    
    @Override
    public void onAttachedToEngine(@NonNull FlutterPluginBinding flutterPluginBinding) {
        channel = new MethodChannel(flutterPluginBinding.getBinaryMessenger(), CHANNEL_NAME);
        channel.setMethodCallHandler(this);
        context = flutterPluginBinding.getApplicationContext();
        Log.d(TAG, "VPN Plugin attached to engine");
    }
    
    @Override
    public void onMethodCall(@NonNull MethodCall call, @NonNull Result result) {
        switch (call.method) {
            case "startVpn":
                startVpn(call, result);
                break;
            case "stopVpn":
                stopVpn(result);
                break;
            case "getVpnStatus":
                getVpnStatus(result);
                break;
            case "requestVpnPermission":
                requestVpnPermission(result);
                break;
            case "openVpnSettings":
                openVpnSettings(result);
                break;
            default:
                result.notImplemented();
                break;
        }
    }
    
    private void startVpn(MethodCall call, Result result) {
        try {
            String serverAddress = call.argument("serverAddress");
            int serverPort = call.argument("serverPort");
            String protocol = call.argument("protocol");
            String username = call.argument("username");
            String password = call.argument("password");
            
            Intent intent = new Intent(context, NightVpnService.class);
            intent.setAction("START_VPN");
            intent.putExtra("server_address", serverAddress);
            intent.putExtra("server_port", serverPort);
            intent.putExtra("protocol", protocol);
            intent.putExtra("username", username);
            intent.putExtra("password", password);
            
            context.startService(intent);
            
            Log.d(TAG, "VPN start requested: " + serverAddress + ":" + serverPort);
            result.success(true);
        } catch (Exception e) {
            Log.e(TAG, "Error starting VPN: " + e.getMessage());
            result.error("VPN_ERROR", "Failed to start VPN: " + e.getMessage(), null);
        }
    }
    
    private void stopVpn(Result result) {
        try {
            Intent intent = new Intent(context, NightVpnService.class);
            intent.setAction("STOP_VPN");
            context.startService(intent);
            
            Log.d(TAG, "VPN stop requested");
            result.success(true);
        } catch (Exception e) {
            Log.e(TAG, "Error stopping VPN: " + e.getMessage());
            result.error("VPN_ERROR", "Failed to stop VPN: " + e.getMessage(), null);
        }
    }
    
    private void getVpnStatus(Result result) {
        try {
            // Check if VPN service is running
            boolean isRunning = NightVpnService.isVpnRunning();
            result.success(isRunning);
        } catch (Exception e) {
            Log.e(TAG, "Error getting VPN status: " + e.getMessage());
            result.error("VPN_ERROR", "Failed to get VPN status: " + e.getMessage(), null);
        }
    }
    
    private void requestVpnPermission(Result result) {
        try {
            // Check if VPN permission is already granted
            Intent intent = android.net.VpnService.prepare(context);
            if (intent != null) {
                // VPN permission not granted, need to request it
                Log.d(TAG, "VPN permission not granted, need to request");
                result.success(false);
            } else {
                // VPN permission already granted
                Log.d(TAG, "VPN permission already granted");
                result.success(true);
            }
        } catch (Exception e) {
            Log.e(TAG, "Error requesting VPN permission: " + e.getMessage());
            result.error("VPN_ERROR", "Failed to request VPN permission: " + e.getMessage(), null);
        }
    }
    
    private void openVpnSettings(Result result) {
        try {
            // Open VPN settings to grant permission
            Intent intent = android.net.VpnService.prepare(context);
            if (intent != null) {
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                context.startActivity(intent);
                Log.d(TAG, "Opened VPN settings");
            }
            result.success(true);
        } catch (Exception e) {
            Log.e(TAG, "Error opening VPN settings: " + e.getMessage());
            result.error("VPN_ERROR", "Failed to open VPN settings: " + e.getMessage(), null);
        }
    }
    
    @Override
    public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
        channel.setMethodCallHandler(null);
        Log.d(TAG, "VPN Plugin detached from engine");
    }
}
