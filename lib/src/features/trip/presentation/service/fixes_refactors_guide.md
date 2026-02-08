# SignalR Refactoring & Stability Fixes

## Executive Summary

The SignalRService and TripBloc have been refactored to address critical instability issues including UI freezing ("Dead Streams"), connection drops during background navigation, and battery-draining race conditions. The architecture has moved from a fragile, manual connection management style to a robust, persistent state model.

---

## 1. Critical Fixes

### A. The "Dead Stream" Bug (UI Freezing)

**Issue:** The service was disposing and re-instantiating StreamControllers during cleanup/reset. Existing UI listeners (BLoCs) remained attached to the old, closed instances, causing the UI to stop updating after the first trip.

**Fix:** All StreamControllers are now final and persistent. They are initialized once and never closed during the app's lifecycle.

**Impact:** Listeners never lose the connection to the data source.

**Code Change:**

```dart
// OLD (Bad)
StreamController _statusController = StreamController();
void dispose() { _statusController.close(); } // Kills listener

// NEW (Good)
final _statusController = StreamController.broadcast(); // Persistent
// dispose() is only called on app termination
```

### B. Background Connection Death (Navigation Fix)

**Issue:** The `WidgetsBindingObserver` was calling `_hubConnection.stop()` immediately when the app entered the paused state.

**Consequence:** Drivers using Google Maps/Waze were effectively "offline," missing new requests and failing to send location updates.

**Fix:** Removed the paused lifecycle check. The SignalR socket now remains open in the background (OS permitting).

### C. The "Hammer Effect" (Location DDoS)

**Issue:** The location stream fires every ~1 second. Previously, if the connection dropped, every location update triggered a `startConnection()` attempt.

**Consequence:** 60+ reconnection attempts per minute during bad coverage, leading to battery drain and potential server-side rate limiting.

**Fix:** Implemented a "Silent Fail" check. If `!isConnected`, the update is skipped. We rely strictly on SignalR's built-in `AutomaticReconnect` to restore the link.

---

## 2. Architectural Improvements

### A. Initialization Lock (Race Condition Prevention)

**Issue:** Concurrent calls to `initSignalR()` (e.g., from App Start and Go Online button) caused "Stopped during negotiation" errors.

**Fix:** Added a `Future<void>? _initializingFuture` mutex. If an initialization is in progress, subsequent calls return the existing Future instead of starting a new one.

### B. Smart Group Restoration

**Issue:** SignalR servers do not persist Group membership (e.g., `TripID_123`) across reconnections.

**Fix:** Added logic in the `onreconnected` hook to automatically re-invoke `JoinTripTracking(_currentTripId)` if a trip is active.

---

## 3. Implementation Details

### Refactored SignalRService

- **Finalized Streams:** `_newRequestController`, `_tripStatusController`, etc. are now final.
- **Safe Parsing:** All event handlers are wrapped in try/catch blocks to prevent malformed payloads from crashing the listener.
- **Timeout Config:** Increased `serverTimeout` to 120s to tolerate spotty 4G driver networks.

### Refactored TripBloc

- **Simplified Reset:** `_onResetToOnline` no longer toggles listeners. It simply clears the `_lastTripId`.
- **Driver Sync:** `_onSyncDriverStatus` now correctly manages the connection state without redundant re-initialization.
