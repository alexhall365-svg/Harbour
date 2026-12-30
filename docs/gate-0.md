# Gate 0: get the empty app onto your iPhone

You need a Mac with Xcode, your iPhone and a cable, and a paid Apple Developer membership where you are the Account Holder or an Admin.

## 1. Choose the bundle ID

The project uses `com.alexhall.social`. It is only a suggestion. Users don't normally see it, but it can't be changed once a build has been uploaded to App Store Connect. To use another, change `APP_BUNDLE_ID` in `Config/App.xcconfig` before you go on.

## 2. Register it with Apple

1. Open [Certificates, Identifiers & Profiles](https://developer.apple.com/account/resources) and sign in.
2. Click **Identifiers** in the sidebar, then the **+** button at the top left.
3. Select **App IDs** and click **Continue**.
4. Check that the type **App** is selected and click **Continue**.
5. In **Description**, type `Social app` (a private label).
6. Select **Explicit** and enter `com.alexhall.social` in **Bundle ID**.
7. Leave every box under **Capabilities** as it is. The app needs none, and Family Controls must stay off.
8. Click **Continue**, check the details, then click **Register**.

If Apple says the ID is not available, choose another, such as `com.alexhall.social2`, and update `Config/App.xcconfig` to match.

You don't need to register your iPhone or make certificates. Xcode does both in step 4.

## 3. Set up the project on your Mac

1. Find your Team ID: at [developer.apple.com/account](https://developer.apple.com/account), look under **Membership details**. It is 10 letters and numbers.
2. Clone this repository to your Mac. In Terminal, go to its folder and run:

   ```sh
   brew install xcodegen
   cp Config/Local.xcconfig.example Config/Local.xcconfig
   open -e Config/Local.xcconfig     # put your Team ID in, then save
   scripts/test.sh                   # should end with "All tests passed."
   open MainApp.xcodeproj
   ```

## 4. Run it on your iPhone

1. Connect the iPhone by cable, unlock it, and tap **Trust** if it asks.
2. In Xcode, open **Settings > Accounts** and check that your Apple Account is there.
3. Choose your iPhone from the device menu at the top of the Xcode window.
4. If Xcode says Developer Mode is off: on the iPhone, open **Settings > Privacy & Security > Developer Mode**, turn it on, restart, and confirm.
5. Press **Run** (Cmd+R).

**Gate 0 is passed** when the iPhone shows "Untitled" and "It runs. Nothing here yet."

## 5. Note your "before" numbers

On the iPhone, open **Settings > Screen Time > See All App & Website Activity** and choose **Week**. Write down the daily average for Instagram and for Snapchat. Do this before deleting either app.
