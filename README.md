# Smart School Election Voting System

Smart School Election Voting System is a professional EVM-style voting product for school elections. The desktop app is built with Python, PyQt5, and SQLite. An Android-ready Kivy companion app is included in `android_app/`.

## Final Voting Workflow

1. Admin logs in.
2. Admin adds election categories and candidates.
3. Admin sets `Expected Students`, for example `1500`.
4. Admin clicks `Start Election`.
5. Each student only enters or scans their `Student ID`.
6. The EVM screen opens with one large `VOTE` button for each candidate.
7. Student presses one candidate in every category and submits.
8. The system shows an animated `VOTE RECORDED` confirmation and clears for the next student.
9. The same Student ID cannot vote again.
10. Admin clicks `End Election` and opens Results.

Students do not need to type name, class, section, or roll number during voting.

## Desktop Features

- Student-ID-only voting booth
- EVM-style candidate vote buttons
- Animated counters and vote-recorded overlay
- Duplicate vote blocking by Student ID
- Editable categories and candidates
- Admin login and admin account creation
- Start, pause, end, reset, backup, and restore controls
- Expected voter count for large schools
- Live turnout dashboard
- Final winner, second, third, full ranking, and vote percentage
- PDF export and print result support
- SQLite database for offline local election use

## Android App

The `android_app/` folder contains a Kivy Android version with:

- Admin login
- Candidate setup
- Start, pause, end, and reset voting
- Student-ID-only EVM voting
- Duplicate vote blocking
- Instant results

Buildozer is required to generate the APK. Use Linux or WSL:

```bash
cd android_app
python3 -m pip install buildozer cython
buildozer android debug
```

The APK will appear in:

```text
android_app/bin/
```

## Installation For Desktop

Create a virtual environment:

```powershell
python -m venv .venv
.\.venv\Scripts\activate
```

Install dependencies:

```powershell
pip install -r requirements.txt
```

Run the app:

```powershell
python main.py
```

Windows users can also double-click:

```powershell
launch_smart_school_election.bat
```

## Default Admin Login

- Username: `admin`
- Password: `admin123`

Create a new admin account or change this password before the real election.

## Folder Structure

```text
smart-school-election/
|-- main.py
|-- launch_smart_school_election.bat
|-- requirements.txt
|-- README.md
|-- schema.sql
|-- student_import_template.csv
|-- app/
|-- android_app/
|-- assets/
|-- backups/
|-- data/
```

## Important Deployment Note

The desktop app and Android app each use their own local SQLite database. For one official polling booth, use the desktop app. For multiple Android phones voting at the same time, upgrade to a central server or MySQL backend so every device writes to the same election database.

## Future Upgrade Ideas

- Barcode or QR scanner support for Student IDs
- RFID or fingerprint verification
- MySQL server mode for multiple voting booths
- Android APK signing and release build
- LAN result server
- Encrypted database backup archives
