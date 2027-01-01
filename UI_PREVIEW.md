# Arraudhoh SantriPay — UI Preview

This branch is an Android interface preview, not a production financial service. The original main branch is unchanged.

- Emerald/gold glass design; official pondok logo is retained and presented in a circular frame.
- Santri, wali santri, and admin role preview flows.
- Admin can simulate adding a student and recording a received bank transfer; records are in-memory only and are reset on logout.
- No actual money movement, real QR payment, authentication, cloud persistence, or push notifications.
- No real bank account or personal data is needed for testing.

## Build a test APK

Install Flutter stable and Android SDK, then from the repository root:

```sh
flutter pub get
flutter test
flutter build apk --debug
```

APK: `build/app/outputs/flutter-apk/app-debug.apk`.

A public Play Store release must wait until production login, data access, privacy disclosures, financial features and security, unique application ID, and release signing are ready. Do not use a debug-signed bundle for public distribution. Do not enter real credentials or bank data in the preview.
