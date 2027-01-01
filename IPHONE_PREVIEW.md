# SantriPay iPhone preview

The same Flutter interface is available as a Safari web app preview, with the pondok mark as the Home Screen icon. This remains a demo: accounts, balances, and transactions are not real. No production Firebase authentication, database, or push notifications are enabled.

## Use on iPhone
Open the successfully deployed GitHub Pages URL in Safari, tap Share, then Add to Home Screen. Open SantriPay from the Home Screen and use Lihat demo tanpa akun. The first load requires an internet connection; offline caching is not guaranteed.

## Build
`flutter pub get`
`flutter test`
`flutter build web --release --base-href /santripay-mobile/`

The Pages workflow uploads build/web. GitHub Pages must be configured for GitHub Actions deployment and the branch must be allowed by its deployment environment. If deployment is unavailable, the workflow still produces a web archive.

## Native iOS
The iOS Runner configuration is retained and its Info.plist corrected. Building a native IPA requires macOS/Xcode, Apple signing and provisioning for the intended device or distribution method. A web app is not a signed IPA. Do not enter real credentials or financial data in this preview.
