# Security Policy

## Supported versions

Only the latest commit on `main` is supported. Please update before reporting an issue.

## Reporting a vulnerability

Email **support@valgravia.com** with:

- A description of the issue and its impact
- Steps to reproduce (or a proof of concept)
- The affected version/commit

You will receive an acknowledgment within **7 days**. We do not run a bug bounty program, but we will credit reporters in release notes if desired.

## Scope notes

RentKhata is a client-side, offline-first app:

- Ledger data is stored locally in an SQLite database on the device; there are no accounts and no servers holding user data.
- The only network services used are Firebase Analytics and Crashlytics (anonymous usage/crash data, opt-out in Settings → Privacy).
- Backups are plain zip archives the user exports themselves — treat any RentKhata backup file as sensitive.
