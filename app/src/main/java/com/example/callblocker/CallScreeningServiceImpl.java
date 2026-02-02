package com.example.callblocker;

import android.os.Build;
import android.telecom.Call;
import android.telecom.CallScreeningService;
import android.util.Log;

import androidx.annotation.NonNull;
import androidx.annotation.RequiresApi;

@RequiresApi(api = Build.VERSION_CODES.Q)
public class CallScreeningServiceImpl extends CallScreeningService {

    private static final String TAG = "CallScreeningService";

    @Override
    public void onScreenCall(@NonNull Call.Details callDetails) {
        if (callDetails == null || callDetails.getHandle() == null) return;

        String phoneNumber = callDetails.getHandle().getSchemeSpecificPart();
        Log.d(TAG, "Screening call from: " + phoneNumber);

        CallResponse.Builder responseBuilder = new CallResponse.Builder();

        if (phoneNumber != null && shouldBlockNumber(phoneNumber)) {
            responseBuilder.setDisallowCall(true);
            responseBuilder.setRejectCall(true);
            responseBuilder.setSkipCallLog(false);
            responseBuilder.setSkipNotification(false);
            Log.d(TAG, "Blocking call from: " + phoneNumber);
        } else {
            responseBuilder.setDisallowCall(false);
            responseBuilder.setRejectCall(false);
            responseBuilder.setSkipCallLog(false);
            responseBuilder.setSkipNotification(false);
        }

        respondToCall(callDetails, responseBuilder.build());
    }

    private boolean shouldBlockNumber(String phoneNumber) {
        if (phoneNumber == null || phoneNumber.isEmpty()) return false;

        String cleanNumber = phoneNumber.replaceAll("[^0-9+]", "");
        String[] blockedPrefixes = {"0700", "0201", "070806", "0209", "0723"};

        for (String prefix : blockedPrefixes) {
            if (cleanNumber.startsWith(prefix)) return true;
            if (cleanNumber.startsWith("+234") && cleanNumber.substring(4).startsWith(prefix.substring(1))) return true;
	if (cleanNumber.startsWith("234") && cleanNumber.substring(3).startsWith(prefix.substring(1))) return true;
     
        }

        return false;
    }
}
