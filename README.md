# Headshot Trainer — iOS project

A standalone SwiftUI aim-practice app: tap moving targets, track hits/attempts/accuracy, and adjust manual sensitivity/fire-button reference sliders.

It does not connect to Free Fire, alter game memory, inject into the game, change in-game recoil, or provide anti-ban functionality.

## Build an unsigned IPA from Windows using GitHub Actions

1. Extract this ZIP.
2. Create a GitHub repository and upload the contents of this folder.
3. In the repository, open **Actions**.
4. Select **Build unsigned iOS IPA** and click **Run workflow**.
5. When the workflow finishes, open the run and download the `HeadshotTrainer-unsigned-ipa` artifact.
6. On Windows, install the latest Sideloadly from its official site, connect the iPhone by USB, select the IPA, enter your Apple ID in Sideloadly, and start signing/installing.
7. Trust the developer profile on iPhone if iOS asks: Settings → General → VPN & Device Management.

Notes:
- The GitHub Actions workflow compiles the app on a hosted macOS runner and packages an unsigned IPA. It has not been run or verified yet.
- Sideloadly signs the IPA for the connected iPhone using the Apple account. A free Apple ID typically requires re-signing/reinstalling periodically (commonly every 7 days); paid Apple Developer membership has different provisioning limits.
- Never give your Apple ID password to anyone in chat. Enter credentials only in the official local signing app.
- Change `com.example.HeadshotTrainer` to a unique bundle identifier if you fork the project.
- This is an unsigned build pipeline; it is not a ready-signed IPA at download time.
