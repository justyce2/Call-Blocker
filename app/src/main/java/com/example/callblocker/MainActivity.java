package com.example.callblocker;

import android.Manifest;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.os.Build;
import android.os.Bundle;
import android.provider.Settings;
import android.view.View;
import android.widget.Button;
import android.widget.TextView;
import android.widget.Toast;

import androidx.annotation.NonNull;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.app.ActivityCompat;
import androidx.core.content.ContextCompat;

import android.telecom.TelecomManager;
import android.app.role.RoleManager;


public class MainActivity extends AppCompatActivity {

    private static final int PERMISSION_REQUEST_CODE = 100;
    private static final int CALL_SCREENING_REQUEST_CODE = 101;

    private TextView statusText;
    private Button enableButton;
    private TextView instructionsText;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        statusText = findViewById(R.id.statusText);
        enableButton = findViewById(R.id.enableButton);
        instructionsText = findViewById(R.id.instructionsText);

        enableButton.setOnClickListener(v -> requestPermissions());

        updateStatus();
    }

    @Override
    protected void onResume() {
        super.onResume();
        updateStatus();
    }

    private void updateStatus() {
        boolean hasPermissions = arePermissionsGranted();
        boolean isDefaultCallerId = false;

       if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
    RoleManager roleManager = getSystemService(RoleManager.class);
    if (roleManager != null) {
        isDefaultCallerId = roleManager.isRoleHeld(RoleManager.ROLE_CALL_SCREENING);
    }
	}


        if (hasPermissions && isDefaultCallerId) {
            statusText.setText("✓ Call Blocker is ACTIVE\n\nAll calls starting with:\n0700, 0201, 070806, 0209, 0723\nwill be blocked automatically.");
            statusText.setTextColor(getResources().getColor(android.R.color.holo_green_dark));
            enableButton.setVisibility(View.GONE);
            instructionsText.setVisibility(View.GONE);
        } else {
            statusText.setText("⚠ Call Blocker is NOT active");
            statusText.setTextColor(getResources().getColor(android.R.color.holo_red_dark));
            enableButton.setVisibility(View.VISIBLE);
            instructionsText.setVisibility(View.VISIBLE);

            instructionsText.setText("To activate call blocking:\n\n1. Grant phone permissions\n2. Set this app as default 'Caller ID & spam' app\n\nTap the button below to begin.");
        }
    }

    private boolean arePermissionsGranted() {
        String[] permissions = {
                Manifest.permission.READ_PHONE_STATE,
                Manifest.permission.READ_CALL_LOG,
                Manifest.permission.ANSWER_PHONE_CALLS,
                Manifest.permission.READ_PHONE_NUMBERS,
                Manifest.permission.CALL_PHONE
        };

        for (String permission : permissions) {
            if (ContextCompat.checkSelfPermission(this, permission) != PackageManager.PERMISSION_GRANTED) {
                return false;
            }
        }
        return true;
    }

    private void requestPermissions() {
        String[] permissions = {
                Manifest.permission.READ_PHONE_STATE,
                Manifest.permission.READ_CALL_LOG,
                Manifest.permission.ANSWER_PHONE_CALLS,
                Manifest.permission.READ_PHONE_NUMBERS,
                Manifest.permission.CALL_PHONE
        };
        ActivityCompat.requestPermissions(this, permissions, PERMISSION_REQUEST_CODE);
    }

    @Override
    public void onRequestPermissionsResult(int requestCode, @NonNull String[] permissions,
                                           @NonNull int[] grantResults) {
        super.onRequestPermissionsResult(requestCode, permissions, grantResults);

        if (requestCode == PERMISSION_REQUEST_CODE) {
            boolean allGranted = true;
            for (int result : grantResults) {
                if (result != PackageManager.PERMISSION_GRANTED) {
                    allGranted = false;
                    break;
                }
            }

            if (allGranted) {
                Toast.makeText(this, "Permissions granted!", Toast.LENGTH_SHORT).show();
                requestCallScreeningRole();
            } else {
                Toast.makeText(this, "All permissions are required for call blocking", Toast.LENGTH_LONG).show();
                updateStatus();
            }
        }
    }

    private void requestCallScreeningRole() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            Intent intent = new Intent(Settings.ACTION_MANAGE_DEFAULT_APPS_SETTINGS);
            startActivityForResult(intent, CALL_SCREENING_REQUEST_CODE);
            Toast.makeText(this, "Please set this app as your default 'Caller ID & spam' app", Toast.LENGTH_LONG).show();
        }
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == CALL_SCREENING_REQUEST_CODE) {
            updateStatus();
        }
    }
}
