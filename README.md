# Offline-First Notes App

A Flutter application demonstrating real-world offline-first architecture with retry, idempotency, and durable queue.

## Tech Stack

- Firebase (Cloud Firestore)
- Riverpod
- SharedPreferences
- Custom SyncEngine

---

# Objective

Demonstrate:

- Offline writes
- Durable queue
- Retry handling
- Idempotent sync
- Observability via logs

---

# Architecture

UI  
↓  
NotesNotifier (Riverpod)  
↓  
Repository  
├── LocalDb (SharedPreferences)  
└── RemoteService (Firestore)  
↓  
SyncEngine

---

# Offline Scenario 1 – Add Note

Steps:
1. Disable internet
2. Add note
3. Restart app
4. Re-enable internet
5. Sync automatically

Expected:
- Queue increases
- After sync → queue becomes 0
- Firestore contains the note

---

# Offline Scenario 2 – Like Toggle

Steps:
1. Disable internet
2. Like a note
3. Restart app
4. Re-enable internet
5. Auto-sync

Expected:
- Like state preserved locally
- Firestore updated after sync

---

# Retry Scenario

Simulated transient failure in RemoteService using random error.

Expected logs:

Attempt 1 failed  
Attempt 2 failed  
Attempt 3 success

Firestore shows only one document (idempotent behavior).




# Run Instructions

1. Add google-services.json
2. Enable Firestore
3. flutter pub get
4. flutter run# ailoitte_assiggnment
